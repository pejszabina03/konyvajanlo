import os
from pathlib import Path

from flask import (
    Flask, render_template, request,
    redirect, url_for, session, flash, abort
)
import mysql.connector
from werkzeug.security import generate_password_hash, check_password_hash
from dotenv import load_dotenv
from flask_wtf.csrf import CSRFProtect, CSRFError


import smtplib
import ssl
from email.message import EmailMessage

load_dotenv(Path(__file__).resolve().parent / ".env")

app = Flask(__name__)

titkos_kulcs = os.environ.get("FLASK_SECRET_KEY")
if not titkos_kulcs:
    raise RuntimeError("Hiányzik a FLASK_SECRET_KEY beállítás.")

app.secret_key = titkos_kulcs
app.config.update(
    SESSION_COOKIE_HTTPONLY=True,
    SESSION_COOKIE_SAMESITE="Lax"
)
csrf = CSRFProtect(app)
@app.errorhandler(CSRFError)
def csrf_hiba(error):
    return (
        "Az űrlap biztonsági ellenőrzése sikertelen. "
        "Az adatok nem kerültek feldolgozásra. "
        "Lépj vissza, frissítsd az oldalt, majd próbáld újra.",
        400
    )



def get_connection():
    """Létrehozza a kapcsolatot a helyi MySQL adatbázissal."""
    return mysql.connector.connect(
        host=os.environ["DB_HOST"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database=os.environ["DB_NAME"]
    )

def get_current_user_id():
    """Visszaadja a bejelentkezett felhasználó azonosítóját a sessionből."""
    return session.get("user_id")
def regisztracios_email_kuldese(cimzett, nev):
    """Üdvözlő e-mail küldése sikeres regisztráció után."""
    kuldo = os.environ.get("MAIL_USERNAME")
    alkalmazasjelszo = os.environ.get("MAIL_PASSWORD")

    if not kuldo or not alkalmazasjelszo:
        app.logger.error("Hiányoznak az e-mail-küldés beállításai.")
        return False

    try:
        uzenet = EmailMessage()
        uzenet["Subject"] = "Sikeres regisztráció – Könyvajánló Rendszer"
        uzenet["From"] = kuldo
        uzenet["To"] = cimzett
        uzenet.set_content(
            f"Kedves {nev}!\n\n"
            "Sikeresen regisztráltál a Könyvajánló Rendszerbe.\n"
            "Most már bejelentkezhetsz, értékelheted az olvasott "
            "könyveidet, és személyre szabott ajánlásokat kérhetsz.\n\n"
            "Jó olvasást!\n"
            "Könyvajánló Rendszer\n\n"
            "Ez egy automatikus értesítés. "
            "Ha nem te regisztráltál, figyelmen kívül hagyhatod."
        )

        with smtplib.SMTP_SSL(
            "smtp.gmail.com",
            465,
            context=ssl.create_default_context(),
            timeout=10
        ) as szerver:
            szerver.login(kuldo, alkalmazasjelszo)
            szerver.send_message(uzenet)

        return True

    except (smtplib.SMTPException, OSError, ValueError):
        app.logger.exception("A regisztrációs e-mail küldése sikertelen.")
        return False



@app.route("/")
def index():
    user_id = get_current_user_id()
    if not user_id:
        return redirect(url_for("login"))

    kereses = request.args.get("kereses", "").strip()

    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        if kereses:
            cursor.execute("""
                SELECT
                    k.konyv_id,
                    k.cim,
                    k.szerzo,
                    k.mufaj,
                    k.borito_kep_url,
                    k.leiras,
                    e.ertekeles AS sajat_ertekeles
                FROM konyvek k
                LEFT JOIN ertekelesek e
                    ON e.konyv_id = k.konyv_id
                    AND e.felhasznalo_id = %s
                WHERE k.cim LIKE %s
                   OR k.szerzo LIKE %s
                ORDER BY k.cim ASC, k.konyv_id ASC
                LIMIT 50
            """, (user_id, f"%{kereses}%", f"%{kereses}%"))
        else:
            cursor.execute("""
                SELECT
                    k.konyv_id,
                    k.cim,
                    k.szerzo,
                    k.mufaj,
                    k.borito_kep_url,
                    k.leiras,
                    e.ertekeles AS sajat_ertekeles
                FROM konyvek k
                LEFT JOIN ertekelesek e
                    ON e.konyv_id = k.konyv_id
                    AND e.felhasznalo_id = %s
                ORDER BY RAND()
                LIMIT 5
            """, (user_id,))

        books = cursor.fetchall()

    except mysql.connector.Error:
        app.logger.exception(
            "Adatbázishiba a főoldal könyveinek lekérésekor."
        )
        return (
            "A könyvlista átmeneti adatbázishiba miatt "
            "nem tölthető be. Kérjük, próbáld meg később "
            "frissíteni az oldalt.",
            503
        )

    finally:
        for eroforras in (cursor, conn):
            if eroforras is not None:
                try:
                    eroforras.close()
                except mysql.connector.Error:
                    app.logger.exception(
                        "Hiba az adatbázis-erőforrás lezárásakor."
                    )

    return render_template(
        "index.html",
        books=books,
        kereses=kereses
    )

@app.route("/konyv/<int:konyv_id>", methods=["GET", "POST"])
def konyv_adatlap(konyv_id):
    user_id = get_current_user_id()
    if not user_id:
        return redirect(url_for("login"))

    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("""
            SELECT
                k.*,
                e.ertekeles AS sajat_ertekeles
            FROM konyvek k
            LEFT JOIN ertekelesek e
                ON e.konyv_id = k.konyv_id
                AND e.felhasznalo_id = %s
            WHERE k.konyv_id = %s
        """, (user_id, konyv_id))
        book = cursor.fetchone()

        if book is None:
            abort(404, description="A keresett könyv nem található.")

        if request.method == "POST":
            try:
                ertekeles = int(request.form.get("ertekeles", ""))
            except ValueError:
                flash("Válassz egy pontszámot 1 és 5 között!", "warning")
                return redirect(
                    url_for("konyv_adatlap", konyv_id=konyv_id)
                )

            if not 1 <= ertekeles <= 5:
                flash("Az értékelés 1 és 5 közötti lehet!", "warning")
                return redirect(
                    url_for("konyv_adatlap", konyv_id=konyv_id)
                )

            cursor.execute("""
                INSERT INTO ertekelesek (
                    felhasznalo_id,
                    konyv_id,
                    ertekeles
                )
                VALUES (%s, %s, %s)
                ON DUPLICATE KEY UPDATE ertekeles = %s
            """, (user_id, konyv_id, ertekeles, ertekeles))

            conn.commit()

            flash("Az értékelésedet elmentettük.", "success")
            return redirect(
                url_for("konyv_adatlap", konyv_id=konyv_id)
            )

    except mysql.connector.Error:
        app.logger.exception(
            "Adatbázishiba a könyvadatlap betöltése vagy "
            "az értékelés mentése során."
        )

        if conn is not None:
            try:
                conn.rollback()
            except mysql.connector.Error:
                app.logger.exception(
                    "Az értékelés visszavonása sikertelen."
                )

        return (
            "Adatbázishiba miatt a művelet nem fejezhető be. "
            "Ha értékelést küldtél, a mentés sikerességét "
            "nem tudjuk megerősíteni. Kérjük, próbáld meg később, "
            "és ellenőrizd a pontszámot.",
            503
        )

    finally:
        for eroforras in (cursor, conn):
            if eroforras is not None:
                try:
                    eroforras.close()
                except mysql.connector.Error:
                    app.logger.exception(
                        "Hiba az adatbázis-erőforrás lezárásakor."
                    )

    return render_template("konyv.html", book=book)

@app.route("/konyv/<int:konyv_id>/ertekeles-torles", methods=["POST"])
def ertekeles_torles(konyv_id):
    user_id = get_current_user_id()
    if not user_id:
        return redirect(url_for("login"))

    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("""
            SELECT konyv_id
            FROM konyvek
            WHERE konyv_id = %s
        """, (konyv_id,))

        if cursor.fetchone() is None:
            abort(404, description="A keresett könyv nem található.")

        cursor.execute("""
            DELETE FROM ertekelesek
            WHERE felhasznalo_id = %s
              AND konyv_id = %s
        """, (user_id, konyv_id))
        torolt_db = cursor.rowcount

        conn.commit()

        if torolt_db:
            flash("Az értékelésedet töröltük.", "success")
        else:
            flash("Ehhez a könyvhöz nincs saját értékelésed.", "info")

        return redirect(
            url_for("konyv_adatlap", konyv_id=konyv_id)
        )

    except mysql.connector.Error:
        app.logger.exception("Adatbázishiba az értékelés törlésekor.")

        if conn is not None:
            try:
                conn.rollback()
            except mysql.connector.Error:
                app.logger.exception(
                    "A törlés visszavonása sikertelen."
                )

        return (
            "Adatbázishiba miatt a törlés nem fejezhető be. "
            "Kérjük, ellenőrizd később az értékelésedet.",
            503
        )

    finally:
        for eroforras in (cursor, conn):
            if eroforras is not None:
                try:
                    eroforras.close()
                except mysql.connector.Error:
                    app.logger.exception(
                        "Hiba az adatbázis-erőforrás lezárásakor."
                    )

@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        nev = request.form.get("felhasznalo_nev", "").strip()
        email = request.form.get("email", "").strip().lower()
        jelszo = request.form.get("jelszo_hash", "")

        if not nev or not email or not jelszo:
            flash("Kérjük, minden mezőt tölts ki!", "warning")
            return redirect(url_for("register"))

        if len(jelszo) < 8:
            flash(
                "A jelszónak legalább 8 karakterből kell állnia.",
                "warning"
            )
            return redirect(url_for("register"))

        jelszo_hash = generate_password_hash(jelszo)
        conn = None
        cursor = None

        try:
            conn = get_connection()
            cursor = conn.cursor(dictionary=True)

            cursor.execute("""
                SELECT felhasznalo_id
                FROM felhasznalok
                WHERE email = %s
            """, (email,))

            if cursor.fetchone():
                flash(
                    "Ezzel az e-mail címmel már regisztráltak fiókot!",
                    "danger"
                )
                return redirect(url_for("register"))

            cursor.execute("""
                INSERT INTO felhasznalok (
                    felhasznalo_nev,
                    email,
                    jelszo_hash
                )
                VALUES (%s, %s, %s)
            """, (nev, email, jelszo_hash))

            conn.commit()

        except mysql.connector.Error:
            app.logger.exception("Adatbázishiba a regisztráció során.")

            if conn is not None:
                try:
                    conn.rollback()
                except mysql.connector.Error:
                    app.logger.exception(
                        "A regisztráció visszavonása sikertelen."
                    )

            flash(
                "A regisztráció adatbázishiba miatt nem fejezhető be. "
                "Ha nem tudsz bejelentkezni, próbáld meg később.",
                "danger"
            )
            return render_template("register.html"), 503

        finally:
            for eroforras in (cursor, conn):
                if eroforras is not None:
                    try:
                        eroforras.close()
                    except mysql.connector.Error:
                        app.logger.exception(
                            "Hiba az adatbázis-erőforrás lezárásakor."
                        )

        email_sikeres = regisztracios_email_kuldese(email, nev)

        flash(
            "Sikeres regisztráció! Most már bejelentkezhetsz.",
            "success"
        )

        if not email_sikeres:
            flash(
                "Az értesítő e-mailt nem sikerült elküldeni, "
                "de a fiókod használható.",
                "warning"
            )

        return redirect(url_for("login"))

    return render_template("register.html")

@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        email = request.form.get("email", "").strip().lower()
        jelszo = request.form.get("jelszo_hash", "")

        conn = None
        cursor = None

        try:
            conn = get_connection()
            cursor = conn.cursor(dictionary=True)

            cursor.execute("""
                SELECT
                    felhasznalo_id,
                    felhasznalo_nev,
                    email,
                    jelszo_hash
                FROM felhasznalok
                WHERE email = %s
            """, (email,))
            user = cursor.fetchone()

        except mysql.connector.Error:
            app.logger.exception(
                "Adatbázishiba a bejelentkezés során."
            )
            flash(
                "A bejelentkezés átmeneti adatbázishiba miatt "
                "nem sikerült. Kérjük, próbáld meg később.",
                "danger"
            )
            return render_template("login.html"), 503

        finally:
            for eroforras in (cursor, conn):
                if eroforras is not None:
                    try:
                        eroforras.close()
                    except mysql.connector.Error:
                        app.logger.exception(
                            "Hiba az adatbázis-erőforrás lezárásakor."
                        )

        if user and check_password_hash(user["jelszo_hash"], jelszo):
            session["user_id"] = user["felhasznalo_id"]
            session["user_nev"] = user["felhasznalo_nev"]
            flash(
                f"Üdvözlünk újra, {user['felhasznalo_nev']}!",
                "success"
            )
            return redirect(url_for("index"))

        flash(
            "Hibás e-mail cím vagy jelszó! Kérjük, próbáld újra.",
            "danger"
        )
        return redirect(url_for("login"))

    return render_template("login.html")
@app.route("/logout")
def logout():
    session.clear()
    flash("Sikeresen kijelentkeztél!", "info")
    return redirect(url_for("login"))


@app.route("/rate", methods=["POST"])
def rate():
    user_id = get_current_user_id()
    if not user_id:
        flash("Az értékeléshez be kell jelentkezned!", "warning")
        return redirect(url_for("login"))

    conn = None
    cursor = None

    try:
        conn = get_connection()
        conn.start_transaction()
        cursor = conn.cursor(dictionary=True)

        for key, value in request.form.items():
            if not key.startswith("rating_"):
                continue
            if not value or not str(value).strip():
                continue

            konyv_id_resz = key.replace("rating_", "", 1)
            if not konyv_id_resz.isdigit():
                continue

            konyv_id = int(konyv_id_resz)

            try:
                ertekeles = int(value)
            except ValueError:
                continue

            if not 1 <= ertekeles <= 5:
                continue

            cursor.execute("""
                INSERT INTO ertekelesek (
                    felhasznalo_id,
                    konyv_id,
                    ertekeles
                )
                VALUES (%s, %s, %s)
                ON DUPLICATE KEY UPDATE ertekeles = %s
            """, (user_id, konyv_id, ertekeles, ertekeles))

        kedvenc_mufaj = None
        recommendation = None
        tartalek_ajanlas = False

        cursor.execute("""
            SELECT COUNT(*) AS db
            FROM ertekelesek
            WHERE felhasznalo_id = %s
        """, (user_id,))
        osszes_ertekeles = cursor.fetchone()["db"]

        if osszes_ertekeles > 0:
            cursor.execute("""
                SELECT k.mufaj
                FROM ertekelesek e
                JOIN konyvek k ON e.konyv_id = k.konyv_id
                WHERE e.felhasznalo_id = %s
                GROUP BY k.mufaj
                ORDER BY (
                    (COUNT(e.ertekeles) / (COUNT(e.ertekeles) + 2.0))
                    * AVG(e.ertekeles)
                    + (2.0 / (COUNT(e.ertekeles) + 2.0)) * 3.0
                ) DESC, COUNT(e.ertekeles) DESC
                LIMIT 1
            """, (user_id,))

            legjobb_mufaj_sor = cursor.fetchone()

            if legjobb_mufaj_sor:
                kedvenc_mufaj = legjobb_mufaj_sor["mufaj"]

                cursor.execute("""
                    SELECT k.*
                    FROM konyvek k
                    WHERE k.mufaj = %s
                    AND NOT EXISTS (
                        SELECT 1
                        FROM ertekelesek e
                        WHERE e.konyv_id = k.konyv_id
                          AND e.felhasznalo_id = %s
                    )
                    ORDER BY RAND()
                    LIMIT 1
                """, (kedvenc_mufaj, user_id))
                recommendation = cursor.fetchone()

            if not recommendation:
                cursor.execute("""
                    SELECT k.*
                    FROM konyvek k
                    WHERE NOT EXISTS (
                        SELECT 1
                        FROM ertekelesek e
                        WHERE e.konyv_id = k.konyv_id
                          AND e.felhasznalo_id = %s
                    )
                    ORDER BY RAND()
                    LIMIT 1
                """, (user_id,))
                recommendation = cursor.fetchone()
                tartalek_ajanlas = recommendation is not None

        conn.commit()

    except mysql.connector.Error:
        app.logger.exception(
            "Adatbázishiba az értékelés vagy ajánlás feldolgozásakor."
        )

        if conn is not None:
            try:
                conn.rollback()
            except mysql.connector.Error:
                app.logger.exception(
                    "A tranzakció visszavonása sikertelen."
                )

        return (
            "Adatbázishiba miatt a művelet nem fejezhető be. "
            "A mentés sikerességét nem tudjuk megerősíteni. "
            "Próbáld meg később, és ellenőrizd a profilodon "
            "a könyvek pontszámait.",
            503
        )

    finally:
        for eroforras in (cursor, conn):
            if eroforras is not None:
                try:
                    eroforras.close()
                except mysql.connector.Error:
                    app.logger.exception(
                        "Hiba az adatbázis-erőforrás lezárásakor."
                    )

    return render_template(
        "result.html",
        recommendation=recommendation,
        kedvenc_mufaj=kedvenc_mufaj,
        nincs_ertekeles=(osszes_ertekeles == 0),
        tartalek_ajanlas=tartalek_ajanlas
    )

@app.route("/profil")
def profil():
    user_id = get_current_user_id()
    if not user_id:
        return redirect(url_for("login"))

    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("""
            SELECT
                COUNT(ertekeles_id) AS ertekelt_db,
                ROUND(AVG(ertekeles), 2) AS atlag_pont
            FROM ertekelesek
            WHERE felhasznalo_id = %s
        """, (user_id,))
        stats = cursor.fetchone()

        atlag = stats["atlag_pont"] or 0
        ertekelt_db = stats["ertekelt_db"] or 0

        cursor.execute("""
            SELECT k.mufaj, COUNT(e.ertekeles_id) AS db
            FROM ertekelesek e
            JOIN konyvek k ON e.konyv_id = k.konyv_id
            WHERE e.felhasznalo_id = %s
            GROUP BY k.mufaj
            ORDER BY db DESC, k.mufaj ASC
            LIMIT 1
        """, (user_id,))
        legjobb_mufaj = cursor.fetchone()

        kedvenc_mufaj = (
            legjobb_mufaj["mufaj"]
            if legjobb_mufaj
            else "Még nincs adat"
        )

        cursor.execute("""
            SELECT
                k.konyv_id,
                k.cim,
                k.szerzo,
                k.mufaj,
                e.ertekeles
            FROM ertekelesek e
            JOIN konyvek k ON e.konyv_id = k.konyv_id
            WHERE e.felhasznalo_id = %s
            ORDER BY k.cim ASC, k.konyv_id ASC
        """, (user_id,))
        ertekelt_konyvek = cursor.fetchall()

    except mysql.connector.Error:
        app.logger.exception(
            "Adatbázishiba a profil adatainak lekérésekor."
        )
        return (
            "A profil adatai átmeneti adatbázishiba miatt "
            "nem tölthetők be. Kérjük, próbáld meg később "
            "frissíteni az oldalt.",
            503
        )

    finally:
        for eroforras in (cursor, conn):
            if eroforras is not None:
                try:
                    eroforras.close()
                except mysql.connector.Error:
                    app.logger.exception(
                        "Hiba az adatbázis-erőforrás lezárásakor."
                    )

    return render_template(
        "profil.html",
        ertekelt_db=ertekelt_db,
        atlag=atlag,
        kedvenc_mufaj=kedvenc_mufaj,
        ertekelt_konyvek=ertekelt_konyvek
    )


if __name__ == "__main__":
   app.run(debug=False, port=5000)
