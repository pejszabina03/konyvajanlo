-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: konyvajanlo
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `ertekelesek`
--

DROP TABLE IF EXISTS `ertekelesek`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ertekelesek` (
  `ertekeles_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_id` int NOT NULL,
  `konyv_id` int NOT NULL,
  `ertekeles` int NOT NULL,
  PRIMARY KEY (`ertekeles_id`),
  UNIQUE KEY `uq_ertekeles_felhasznalo_konyv` (`felhasznalo_id`,`konyv_id`),
  KEY `konyv_id` (`konyv_id`),
  CONSTRAINT `ertekelesek_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `ertekelesek_ibfk_2` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`),
  CONSTRAINT `chk_ertekeles_tartomany` CHECK ((`ertekeles` between 1 and 5)),
  CONSTRAINT `ertekelesek_chk_1` CHECK ((`ertekeles` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=185 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ertekelesek`
--

LOCK TABLES `ertekelesek` WRITE;
/*!40000 ALTER TABLE `ertekelesek` DISABLE KEYS */;
INSERT INTO `ertekelesek` VALUES (58,6,59,5),(63,6,62,5),(66,6,58,5),(67,6,63,5),(68,7,54,5),(69,7,57,4),(70,7,4,3),(71,7,62,4),(72,6,57,4),(73,6,60,2),(74,6,61,4),(76,6,55,3),(77,6,517,3),(78,6,4,4),(80,6,531,5),(83,6,533,3),(84,6,3,5),(85,6,2,5),(89,6,1,3),(92,6,56,4),(93,6,523,3),(94,6,516,5),(97,6,54,4),(99,6,530,3),(100,6,528,3),(102,8,520,5),(103,8,63,3),(104,8,54,4),(105,8,479,2),(106,9,1,2),(107,9,59,1),(108,9,530,2),(109,9,55,3),(111,9,56,1),(113,9,475,3),(117,10,483,4),(118,10,479,2),(125,9,2,5),(133,11,485,3),(140,9,62,5),(142,9,482,5),(144,9,481,3),(145,9,550,4),(146,9,570,3),(148,9,518,5),(149,9,524,5),(150,9,553,5),(151,9,572,5),(154,9,484,3),(158,9,528,5),(159,9,587,5),(160,12,54,5),(161,12,56,4),(162,13,567,3),(163,13,588,3),(164,13,525,3),(165,13,578,3),(168,14,569,5),(169,14,527,5),(170,14,574,5),(171,14,576,4),(172,14,573,4),(173,14,575,5),(174,14,526,5),(175,15,56,5),(176,16,575,5),(177,17,518,4),(178,20,523,5),(179,19,571,5),(180,19,54,5),(181,19,560,5),(182,9,477,3),(183,9,580,3),(184,9,523,5);
/*!40000 ALTER TABLE `ertekelesek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `felhasznaloi_izles`
--

DROP TABLE IF EXISTS `felhasznaloi_izles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `felhasznaloi_izles` (
  `felhasznalo_id` int NOT NULL,
  `mufaj_id` int NOT NULL,
  `suly` int NOT NULL,
  PRIMARY KEY (`felhasznalo_id`,`mufaj_id`),
  KEY `mufaj_id` (`mufaj_id`),
  CONSTRAINT `felhasznaloi_izles_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `felhasznaloi_izles_ibfk_2` FOREIGN KEY (`mufaj_id`) REFERENCES `mufajok` (`mufaj_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `felhasznaloi_izles`
--

LOCK TABLES `felhasznaloi_izles` WRITE;
/*!40000 ALTER TABLE `felhasznaloi_izles` DISABLE KEYS */;
/*!40000 ALTER TABLE `felhasznaloi_izles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `felhasznalok`
--

DROP TABLE IF EXISTS `felhasznalok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `felhasznalok` (
  `felhasznalo_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_nev` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jelszo_hash` varchar(255) NOT NULL,
  PRIMARY KEY (`felhasznalo_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `felhasznalok`
--

LOCK TABLES `felhasznalok` WRITE;
/*!40000 ALTER TABLE `felhasznalok` DISABLE KEYS */;
INSERT INTO `felhasznalok` VALUES (1,'Szabina','admin@teszt.hu','scrypt:32768:8:1$uYk9x0vW$9f6b8b0e8b5e4d2e8b5e4d2e8b5e4d2e8b5e4d2e8b5e4d2e8b5e4d2e8b5e4d2e'),(4,'Szabina1','admin1@teszt.hu','scrypt:32768:8:1$6nTPWMTm7fJ8U6MO$2da7c4b6f088bac99f35dff9cbad2e3e477790332cd438233595992713afca2447a89afad266dcc14260bce5e29228da263fc5540f69df40de50167409651026'),(5,'Szabina12','admin2@teszt.hu','scrypt:32768:8:1$zEjMlj0QKMoBlAtR$ec24049392edac4aa3c465e4655c5f77845aca548c8a31f068c4ae3ef4dae0d6318b47eca2e9844d4c45565973343c8f0a03f712b9499cae69f8c1d9c74055b4'),(6,'Szabina123','admin@teszt12.hu','scrypt:32768:8:1$6CQflMeLxsIZar3V$d49f2fb319ec0bb33ee37e58c4e44b9a43f952a43eaa01c9938d79225976d223bc93ec3ebdf3ac0f8236728c6babcb39a2400ecb60e41325401d05a59e11f666'),(7,'Szabina P','admin@teszt13.hu','scrypt:32768:8:1$8Xb04PY5EfOYheBn$a8fac05a45529a95766077fa4f4491ce05708b34320bbf83c391968015d153950683920391c52fe2d8b0354d542619ca08174ca15b09de7c856be436c68617d5'),(8,'Szabina P','szabina123@teszt.hu','scrypt:32768:8:1$jFUGxts6AQXE6Gpp$28afb613b07d4d893ef350af0815bbb73a1fbb65b9e3a066ed6da4eeb55702325c151013448328cf0abb9d66cf060c804ef33b944aca25121c55c23ef674de10'),(9,'Szabina P','szabcsi03@gmail.com','scrypt:32768:8:1$fkkbqekuv2QfBjPh$2039afe3627c718399b2079c1570c27f6d82aa4da48ac7bc5ea9137eeb5327c1e019a2492a82815602a1f5fd7cb56aafc94891169e4c7de70c664c52290ee5f0'),(10,'Példa Anna','pelda@teszt.hu','scrypt:32768:8:1$Bzz0sIGRI41s745z$22bbf98ceb935bb2210731216272101a8bc33a4b9d900bca020e2ff8bdfbec798b3bbfdab536c213c611cc4a964c4e73653b245b93e904108e26d0a28d3875a1'),(11,'Kis Anna','szabcsicanon@gmail.com','scrypt:32768:8:1$ZvrMKRXmvnzZyTS6$2802261604a72f7a4b6959bda77883548cdcc68354da238fb729a7f4bf8d4496223b3b7fe5be9c098565f6295bf82d023df701b0e46f98b0d0044ff10edce586'),(12,'Példa Anna','pej.szabina03@gmail.com','scrypt:32768:8:1$EcFt2ejj3G4Xh1jZ$b6716a56272b497a567ca2ec769458a00bd211ed091a9066cb47739064c6d4f23986e8177ac8defc69635eedbb08daa9fed74470ca23f65d396cb5eea373cbe3'),(13,'Szabina P','mintauser@cukraszda.hu','scrypt:32768:8:1$o1Oh74y5sTdhqz9y$01b2ce73af64b4c75ccd665669576999e0ec2e428f7fa32d1c80b6a8fe4aaf3d3bbac2cdd228dfac6f056cb878d74f16ada600557e6d9804d8b922bfe53e198b'),(14,'Szabina P','pelda1@teszt.hu','scrypt:32768:8:1$tNkGcKdhn9WnKRnn$689e3e73b22ad037d59732673ed3e6d9106a3c83457fc47485157b98d25ae8c2fd897383b8d67f8152c02b1dece3bc6623c9979c7491b89af3b873c2d45b4447'),(15,'Kíra','kirasarosac@gmail.com','scrypt:32768:8:1$WhWlOl9fgahIZAKR$b95269a6da5e35745e5a6343d1a88c74891dbc6c9ff87fcdf27c34dff2c08e2acfda037e75dd7c0b6447bbe9aec177b19c1112b2cbf1c15e657186f5ac9b8903'),(16,'Minta felhasznalo','minta@minta.hu','scrypt:32768:8:1$2MlFNuIckq6hVp0d$4ceb247fbcc371044c02a0c57a817e451f0e8af4b4cb78e8658df6c5050bbe410550cb66f70605ef7cd5a670c2e975b03633a4b6af192a7b3dbfd2818fb3de75'),(17,'Minta Béla','mintabela@gmail.com','scrypt:32768:8:1$EC0a3iV38C7I8GCY$298dbff0bb3c4a52b4f6e6d6ac71cb8a2d10ef1a60cf6ffbba2d795d832b012be25a291e8c747f11d5097f6137f5dd5ef78e7a09ae823b3b5206be597aae67b7'),(18,'Pej Szabina','szabina@szabina.hu','scrypt:32768:8:1$y8YgFMV1JTnt2fhU$b766eaa9f6aee652835c11ce1a653b488b4f13037618d7938cdd6176a6bcd91fdd2db8175bfd4c8d77d66a87a8f46abdc714a72df2ed4dd820a7d12996d23adb'),(19,'Szep','pelda@email.hu','scrypt:32768:8:1$KSUyanDeq1VD3Rn9$cce5146fdb419b121d85ab13866d41c5432fbb003287d570f0d8f37591d118efbd1a71a3cbe2475a2b66be5bbc24af9888d084c81c26a6af3c8eb17e640a6248'),(20,'N','rnora78@gmail.com','scrypt:32768:8:1$EjXhv59NvBcX9OhS$86955a7ed091daec4e40c01f963820fd5fcec9e78741619584bfa991effafd985ad887e68021a3d6564910f99e67d0d2e3611b284f802a012212c75ef5750cca');
/*!40000 ALTER TABLE `felhasznalok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kapcsolo_konyv_mufaj`
--

DROP TABLE IF EXISTS `kapcsolo_konyv_mufaj`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kapcsolo_konyv_mufaj` (
  `konyv_id` int NOT NULL,
  `mufaj_id` int NOT NULL,
  PRIMARY KEY (`konyv_id`,`mufaj_id`),
  KEY `mufaj_id` (`mufaj_id`),
  CONSTRAINT `kapcsolo_konyv_mufaj_ibfk_1` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`),
  CONSTRAINT `kapcsolo_konyv_mufaj_ibfk_2` FOREIGN KEY (`mufaj_id`) REFERENCES `mufajok` (`mufaj_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kapcsolo_konyv_mufaj`
--

LOCK TABLES `kapcsolo_konyv_mufaj` WRITE;
/*!40000 ALTER TABLE `kapcsolo_konyv_mufaj` DISABLE KEYS */;
/*!40000 ALTER TABLE `kapcsolo_konyv_mufaj` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konyv_valasztas`
--

DROP TABLE IF EXISTS `konyv_valasztas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konyv_valasztas` (
  `valasztas_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_id` int NOT NULL,
  `konyv_id` int NOT NULL,
  `dontes` enum('like','dislike') NOT NULL,
  `datum` date NOT NULL,
  PRIMARY KEY (`valasztas_id`),
  KEY `felhasznalo_id` (`felhasznalo_id`),
  KEY `konyv_id` (`konyv_id`),
  CONSTRAINT `konyv_valasztas_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `konyv_valasztas_ibfk_2` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konyv_valasztas`
--

LOCK TABLES `konyv_valasztas` WRITE;
/*!40000 ALTER TABLE `konyv_valasztas` DISABLE KEYS */;
/*!40000 ALTER TABLE `konyv_valasztas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konyvek`
--

DROP TABLE IF EXISTS `konyvek`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konyvek` (
  `konyv_id` int NOT NULL AUTO_INCREMENT,
  `cim` varchar(255) NOT NULL,
  `szerzo` varchar(255) NOT NULL,
  `leiras` text NOT NULL,
  `megjelenes_eve` year NOT NULL,
  `borito_kep_url` varchar(255) DEFAULT NULL,
  `mufaj` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`konyv_id`)
) ENGINE=InnoDB AUTO_INCREMENT=589 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konyvek`
--

LOCK TABLES `konyvek` WRITE;
/*!40000 ALTER TABLE `konyvek` DISABLE KEYS */;
INSERT INTO `konyvek` VALUES (1,'Harry Potter és a bölcsek köve','J. K. Rowling','Varázslótanonc kalandjai.',1997,'/static/img/harrypotter.jpg','FANTASY'),(2,'1984','George Orwell','Disztópikus társadalomkritika.',1949,'/static/img/1984.jpg','SZATÍRA'),(3,'A Da Vinci-kód','Dan Brown','Krimi-thriller rejtélyekkel.',2003,'/static/img/davinci.jpg','THRILLER'),(4,'Dűne','Frank Herbert','Sci-fi eposz egy sivatagi bolygón.',1965,'/static/img/dune.jpg','SCI-FI'),(54,'It Ends with Us','Colleen Hoover','Érzelmes, fájdalmas és felemelő romantikus történet Lily és Ryle kapcsolatáról.',2016,'/static/img/itends.jpg','ROMANTIKUS'),(55,'It Starts with Us','Colleen Hoover','A nagy sikerű előzmény folytatása, amely Atlas és Lily újrakezdésére fókuszál.',2022,'/static/img/itstart.jpg','ROMANTIKUS'),(56,'Ugly Love','Colleen Hoover','Szenvedélyes, fájdalmas és mély romantikus történet Tate és Miles kapcsolatáról.',2014,'/static/img/uglylove.jpg','ROMANTIKUS'),(57,'November 9','Colleen Hoover','Két fiatal évente egyszer találkozik, és különleges kapcsolat alakul ki köztük.',2015,'/static/img/nov9.jpg','ROMANTIKUS'),(58,'Verity','Colleen Hoover','Sötét, pszichológiai thriller-románc egy írónő titokzatos kéziratáról.',2018,'/static/img/verity.jpg','THRILLER'),(59,'Reminders of Him','Colleen Hoover','Egy anya küzdelme a múlt hibáival és a szeretet új esélyével.',2022,'/static/img/reminders.jpg','ROMANTIKUS'),(60,'Maybe Someday','Colleen Hoover','Zenei és érzelmi kapcsolatok szövik át Sydney és Ridge történetét.',2014,'/static/img/maybesomeday.jpg','ROMANTIKUS'),(61,'Maybe Not','Colleen Hoover','Humoros, könnyed romantikus novella a Maybe Someday világából.',2014,'/static/img/maybenot.jpg','ROMANTIKUS'),(62,'Confess','Colleen Hoover','Auburn és Owen titkokkal teli, érzelmes szerelmi története.',2015,'/static/img/confess.jpg','ROMANTIKUS'),(63,'Hopeless','Colleen Hoover','Sky és Holder mély, traumákkal teli, mégis gyönyörű szerelmi története.',2012,'/static/img/hopeless.jpg','ROMANTIKUS'),(474,'A Pál utcai fiúk','Molnár Ferenc','A pesti grundok világának felejthetetlen ifjúsági története.',1907,'/static/img/palutcai.jpg','KLASSZIKUS'),(475,'Egri csillagok','Gárdonyi Géza','A magyar történelem egyik legdicsőségesebb korszakának és az egri várvédőknek a története.',1901,'/static/img/egri.jpg','TÖRTÉNELMI'),(476,'A lány a vonaton','Paula Hawkins','Feszültséggel teli pszichológiai thriller egy nőről, aki egy vonatablakból lesz szemtanúja valami rémisztőnek.',2015,'/static/img/lanyavonaton.jpg','THRILLER'),(477,'Száz év magány','Gabriel García Márquez','A Buendía család generációkon átívelő, mágikus realista története Macondóban.',1967,'/static/img/szazevmagany.jpg','KLASSZIKUS'),(478,'Sapiens - Az emberiség rövid története','Yuval Noah Harari','Hogyan hódította meg a Homo sapiens a Földet? Lenyűgöző utazás a múltban.',2011,'/static/img/sapiens.jpg','ISMERETTERJESZTŐ'),(479,'Én, a robot','Isaac Asimov','Novelláskötet, amely lefekteti a robotika három alaptörvényét.',1950,'/static/img/enarobot.jpg','SCI-FI'),(480,'Ragyogás','Stephen King','Egy elszigetelt hotel, egy író, és a lassan eluralkodó őrület.',1977,'/static/img/ragyogas.jpg','HORROR'),(481,'Az','Stephen King','Derry városát egy alakváltó entitás tartja rettegésben, amely a gyerekek félelmeiből táplálkozik.',1986,'/static/img/az.jpg','HORROR'),(482,'Harry Potter és a Titkok Kamrája','J. K. Rowling','A Roxfortban rejtélyes merényletek történnek, miközben feltárul a mardekárosok sötét titka.',1998,'/static/img/harrypottertitkok.jpg','FANTASY'),(483,'A szürke ötven árnyalata','E. L. James','Anastasia és Christian Grey szenvedélyes, tabukat döntögető viszonya.',2011,'/static/img/szürkeötven.jpg','ROMANTIKUS'),(484,'Hatalmas kis hazugságok','Liane Moriarty','Három nő, egy békés kisváros, és egy titkokkal teli este, ami tragédiába torkollik.',2014,'/static/img/hatalmas.jpg','THRILLER'),(485,'Angyali játszma','Carlos Ruiz Zafón','Rejtélyes könyv, Barcelona gótikus utcái és egy író sötét alkujának története.',2008,'/static/img/angyali.jpg','TÖRTÉNELMI'),(486,'Ne bántsátok a feketerigót!','Harper Lee','A rasszizmus és az előítéletek drámai bemutatása egy kislány szemén keresztül.',1960,'/static/img/nebants.jpg','KLASSZIKUS'),(487,'Néma tanú','Alex Michaelides','Egy híres festőnő látszólag ok nélkül lelövi a férjét, és soha többé nem szólal meg.',2019,'/static/img/nema.jpg','THRILLER'),(516,'A Gyűrűk Ura: A Gyűrű Szövetsége','J. R. R. Tolkien','Frodó és társai útnak indulnak, hogy elpusztítsák az Egy Gyűrűt.',1954,'/static/img/gyuruk1.jpg','FANTASY'),(517,'A Gyűrűk Ura: A két torony','J. R. R. Tolkien','A Szövetség felbomlik, a háború sötét árnyéka közeleg.',1954,'/static/img/gyuruk2.jpg','FANTASY'),(518,'A Gyűrűk Ura: A király visszatér','J. R. R. Tolkien','A végső csata Középfölde sorsáért.',1955,'/static/img/gyuruk3.jpg','FANTASY'),(519,'Trónok harca','George R. R. Martin','Nemes házak küzdelme Westeros trónjáért.',1996,'/static/img/tronok.jpg','FANTASY'),(520,'Vaják: Az utolsó kívánság','Andrzej Sapkowski','Geralt, a szörnyvadász kalandjainak kezdete.',1993,'/static/img/vajak.jpg','FANTASY'),(521,'Alapítvány','Isaac Asimov','A Galaktikus Birodalom bukása és egy új civilizáció hajnala.',1951,'/static/img/alapitvany.jpg','SCI-FI'),(522,'A marsi','Andy Weir','Egy asztronauta magára marad a Marson, és a túlélésért küzd.',2011,'/static/img/marsi.jpg','SCI-FI'),(523,'Az Éhezők Viadala','Suzanne Collins','Egy disztópikus világ, ahol fiatalok harcolnak életre-halálra.',2008,'/static/img/ehezok.jpg','SCI-FI'),(524,'Galaxis útikalauz stopposoknak','Douglas Adams','Abszurd űrbéli kalandok a Föld megsemmisülése után.',1979,'/static/img/galaxis.jpg','SCI-FI'),(525,'Holtodiglan','Gillian Flynn','Egy feleség eltűnése mögött sötét titkok lapulnak.',2012,'/static/img/holtodiglan.jpg','THRILLER'),(526,'A tetovált lány','Stieg Larsson','Egy újságíró és egy hacker egy évtizedes rejtély nyomában.',2005,'/static/img/tetovált.jpg','KRIMI'),(527,'Tíz kicsi néger','Agatha Christie','Tíz idegen egy szigeten, ahol sorra gyilkolják őket.',1939,'/static/img/tíz.jpg','KRIMI'),(528,'Gyilkosság az Orient expresszen','Agatha Christie','Hercule Poirot egy hóban rekedt vonaton nyomoz egy rejtélyes gyilkosság ügyében.',1934,'/static/img/gyilkossag.jpg','KRIMI'),(530,'A szerelem képlete','Ali Hazelwood','Egy biológus doktorandusz és egy szigorú professzor álkapcsolata.',2021,'/static/img/szerelem.jpg','ROMANTIKUS'),(531,'A nagy Gatsby','F. Scott Fitzgerald','A jazzkorszak csillogása és egy tragikus szerelem története.',1925,'/static/img/gatsby.jpg','KLASSZIKUS'),(532,'Az alkimista','Paulo Coelho','Egy andalúziai pásztorfiú spirituális utazása az egyiptomi piramisokhoz.',1988,'/static/img/alkimista.jpg','SZÉPIRODALOM'),(533,'Az ember, akit Ovénak hívnak','Fredrik Backman','Egy mogorva öregúr élete megváltozik az új szomszédok hatására.',2012,'/static/img/ove.jpg','HUMOR'),(549,'Az ördög Pradát visel','Lauren Weisberger','Andrea egy divatmagazin rettegett főszerkesztőjének asszisztense lesz. A karrierlehetőség hamarosan próbára teszi a magánéletét és a türelmét.',2026,'/static/img/azordog.jpg','HUMOR'),(550,'Betty és a herceg','P. G. Wodehouse','Egy sziget uralkodója és egy üzletember házassági tervei félreértések sorozatához vezetnek. Betty szerelmének humoros bonyodalmak között kell bizonyítania.',2023,'/static/img/betty.jpg','HUMOR'),(551,'Megszelídítem a kerékpárt','Mark Twain','Humoreszkek és szatirikus írások gyűjteménye, amely hétköznapi helyzeteken, társadalmi szokásokon és politikai visszásságokon keresztül mutatja meg Twain humorát.',2013,'/static/img/megszelid.jpg','HUMOR'),(552,'A Mohó Gazember naplója','Eric Idle','A Monty Python tagjának humoros beszámolója amerikai kalandjairól, öniróniával és a társulat jellegzetes abszurd humorával.',2008,'/static/img/moho.jpg','HUMOR'),(553,'Fekete telefon','Joe Hill','Hátborzongató novellák gyűjteménye. A címadó történetben egy elrabolt fiúhoz egy működésképtelen telefonon keresztül szólnak fogvatartója korábbi áldozatai.',2025,'/static/img/fekete.jpg','HORROR'),(554,'NOS4A2','Joe Hill','Victoria különleges képességével elveszett dolgokat talál meg. Egy gyermekeket elrabló férfival vívott küzdelme évekkel később saját fia megmentéséért folytatódik.',2025,'/static/img/no.jpg','HORROR'),(555,'Teljes gázzal','Joe Hill','Tizenhárom sötét történetben hétköznapi emberek kerülnek természetfeletti veszélyek és nyugtalanító titkok közelébe. A kötet Stephen Kinggel közösen írt történeteket is tartalmaz.',2023,'/static/img/teljes.jpg','HORROR'),(556,'Szarvak','Joe Hill','A barátnője meggyilkolásával gyanúsított Ignatius egy reggel szarvakkal ébred. Új képességével mások titkait megismerve próbálja felkutatni az igazi gyilkost.',2024,'/static/img/szarvak.jpg','HORROR'),(557,'Miért alszunk?','Matthew Walker','Az alváskutató az alvás és az álmodás szerepét mutatja be, és áttekinti kapcsolatukat az emlékezettel, a tanulással és mindennapi működésünkkel.',2025,'/static/img/miert.jpg','ISMERETTERJESZTŐ'),(558,'Majdnem minden rövid története','Bill Bryson','Közérthető utazás a természettudományok világában, amely a világegyetem, a Föld és az élet megismerésének történetét a felfedezők szemszögéből meséli el.',2024,'/static/img/majdnem.jpg','ISMERETTERJESZTŐ'),(559,'Rövid válaszok a nagy kérdésekre','Stephen Hawking','Hawking a világegyetem eredetéről, a földön kívüli életről, a mesterséges intelligenciáról és az emberiség jövőjéről fejti ki gondolatait.',2025,'/static/img/rovid.jpg','ISMERETTERJESZTŐ'),(560,'Az idő rövid története','Stephen Hawking','Bevezetés a kozmológia alapvető kérdéseibe: az ősrobbanás, a fekete lyukak, a tér és az idő természetének közérthető bemutatása.',2023,'/static/img/ido.jpg','ISMERETTERJESZTŐ'),(561,'Édes Anna','Kosztolányi Dezső','Egy vidéki cselédlány a Vizy család szolgálatába áll Budapesten. Elfojtott érzései és kiszolgáltatottsága tragédiához vezetnek.',2026,'/static/img/édes.jpg','KLASSZIKUS'),(562,'Három nővér','Anton Pavlovics Csehov','Három nővér egy vidéki városból Moszkvába vágyik. A dráma a változás reményét, a tétlenséget és a boldogabb élet keresését vizsgálja.',2026,'/static/img/három.jpg','KLASSZIKUS'),(563,'Az ember tragédiája','Madách Imre','Ádám és Éva Lucifer vezetésével történelmi korszakokon és elképzelt jövőkön halad át, miközben az emberi küzdelem értelmét keresik.',2025,'/static/img/azember.jpg','KLASSZIKUS'),(564,'Tonio Kröger, Mario és a varázsló','Thomas Mann','Két kisregény egy kötetben: az egyik a művészi lét belső konfliktusait, a másik a közönség manipulálását és a hatalom természetét vizsgálja.',2025,'/static/img/tonio.jpg','KLASSZIKUS'),(565,'A hangrestaurátor','Moskát Anita','Egy világban, ahol a hangok megmaradnak keletkezésük helyén, Leonora egy titokzatos robbanás nyomába ered, és állami titkokkal szembesül.',2026,'/static/img/ahang.jpg','FANTASY'),(566,'Fonák dicsőség','Tahereh Mafi','A Felfeslő királyság harmadik kötetében Alizeh egy veszélyes házassági alku révén kerülhet trónra, miközben érzelmei megnehezítik küldetését.',2026,'/static/img/fonak.jpg','FANTASY'),(567,'A Fenevad Háza','Michelle Wong','Alma egy kegyetlen nemesi család tagjaként bosszút esküszik. Egy rettegett isten segítségével próbálja megszerezni a tőle megtagadott hatalmat.',2026,'/static/img/fenevad.jpg','FANTASY'),(568,'A nyári háború','Naomi Novik','Celia gyermekkori haragjában megátkozza bátyját. Később a varázslat megtörését keresve egy háború által megosztott világ titkait is megismeri.',2026,'/static/img/nyari.jpg','FANTASY'),(569,'Hozsánna néked, Leibowitz!','Walter M. Miller Jr.','Egy pusztító háború után szerzetesek őrzik az emberiség tudásának maradványait. Felfedezéseik a civilizáció újjáépítésének lehetőségeit és veszélyeit tárják fel.',2026,'/static/img/hozsanna.jpg','SCI-FI'),(570,'Veszett dicsőség','Emily Tesh','Kyrt az elpusztított Föld megbosszulására nevelték. Amikor elhagyja katonai otthonát, ráébred, hogy az univerzum egészen más, mint amit tanítottak neki.',2025,'/static/img/veszett.jpg','SCI-FI'),(571,'Randevú a Rámával','Arthur C. Clarke','Egy hatalmas idegen objektum érkezik a Naprendszerbe. Az emberi expedíció egy ismeretlen civilizáció különös, titkokkal teli világát kutatja.',2025,'/static/img/randi.jpg','SCI-FI'),(572,'Kavics az égben','Isaac Asimov','Joseph Schwartz egy váratlan esemény következtében a távoli jövő Földjére kerül, ahol idegen nyelvvel, fenyegetésekkel és a hazatérés kérdésével szembesül.',2025,'/static/img/kavics.jpg','SCI-FI'),(573,'Palackposta','Cserháti Éva','A Korfun egy vitorláson maradó Petra különös ügybe keveredik. Nyomozása egy magyarországi vitorlásblog adminisztrátorának történetével fonódik össze.',2026,'/static/img/palack.jpg','KRIMI'),(574,'A kék virágos napágyak esete','Patkó Ágnes','Hanna vintage boltjának megnyitására készül, amikor egy vásár raktárában holttestet találnak. A budafoki közösség tagjai számos titkot rejtegetnek.',2026,'/static/img/kek.jpg','KRIMI'),(575,'Arsène Lupin – Az arany háromszög','Maurice Leblanc','Arsène Lupin eltűnt arany és egy gyilkosság ügyében nyomoz. Furfangos tervvel próbálja megvédeni az ártatlanokat és kézre keríteni a tetteseket.',2026,'/static/img/arany.jpg','KRIMI'),(576,'Nefelejcs','M. J. Arlidge','Helen Grace egy eltűnt lány nyomába ered, miközben bandaháború sújtja a várost. Titkos nyomozása további eltűnésekhez vezeti.',2026,'/static/img/nefelejcs.jpg','KRIMI'),(577,'Az elveszett jelkép','Dan Brown','Robert Langdon Washingtonban ősi szimbólumok és szabadkőműves rejtélyek nyomába ered, hogy megmentse elrabolt mentorát.',2026,'/static/img/elveszett.jpg','THRILLER'),(578,'A megtévesztés foka','Dan Brown','Rachel Sexton egy sarkvidéki NASA-felfedezést vizsgál. A tudományos szenzáció mögött csalás és veszélyes politikai összeesküvés körvonalazódik.',2025,'/static/img/megtevesztes.jpg','THRILLER'),(579,'A Suttogó','Alex North','Tom kisfiával új városba költözik felesége halála után. Egy gyermek eltűnése azonban felidézi a település korábbi sorozatgyilkosságait.',2019,'/static/img/suttogo.jpg','THRILLER'),(580,'A harmadik iker','Ken Follett','Egy pszichológiai kutatás során különböző anyáktól született, mégis egypetéjűnek tűnő ikreket találnak. A magyarázat keresése veszélyes titkokhoz vezet.',2023,'/static/img/harmadik.jpg','THRILLER'),(581,'Nero','Conn Iggulden','Az ókori Róma hatalmi harcai között Agrippina fia jövőjét próbálja biztosítani. Intrikák és zsarnokok veszélyeztetik útjukat a felemelkedés felé.',2026,'/static/img/nero.jpg','TÖRTÉNELMI'),(582,'Szakadék','Robert Harris','Az első világháború előtt a brit miniszterelnök titkos szerelmi kapcsolata államtitkok kiszivárgásához vezet, és nemzetbiztonsági nyomozást indít el.',2025,'/static/img/szakadek.jpg','TÖRTÉNELMI'),(583,'Stonehenge – Az idő katedrálisa','Ken Follett','Az őskori Britannia egymással szemben álló közösségei között Joia és Seft egy monumentális kőszentély megépítésében keresi az összefogás lehetőségét.',2025,'/static/img/ston.jpg','TÖRTÉNELMI'),(584,'A katedrális','Ken Follett','A tizenkettedik századi Kingsbridge-ben egy perjel és egy építőmester katedrálist akar emelni, miközben polgárháború és hatalmi érdekek akadályozzák terveiket.',2024,'/static/img/kated.jpg','TÖRTÉNELMI'),(585,'Éjfél Könyvtár','Matt Haig','Nora egy különleges könyvtárban megtapasztalhatja, hogyan alakult volna az élete más döntések nyomán, és keresni kezdi a számára megfelelő életet.',2026,'/static/img/ejfel.jpg','SZÉPIRODALOM'),(586,'A halványuló fél','Brit Bennett','Két ikerlány elszakad egymástól, és eltérő identitással épít új életet. Évtizedekkel később lányaik sorsa is összekapcsolódik.',2021,'/static/img/halvany.jpg','SZÉPIRODALOM'),(587,'A hóleány','Eowyn Ivey','Egy gyermektelen házaspár az alaszkai télben hókislányt épít. Másnap egy titokzatos gyermek jelenik meg, aki megváltoztatja az életüket.',2013,'/static/img/holeany.jpg','SZÉPIRODALOM'),(588,'Átmeneti üresedés','J. K. Rowling','Egy angol kisváros önkormányzati képviselőjének halála felszínre hozza a lakók konfliktusait. A megüresedett helyért folyó küzdelem számos titkot feltár.',2012,'/static/img/atmeneti.jpg','SZÉPIRODALOM');
/*!40000 ALTER TABLE `konyvek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mufajok`
--

DROP TABLE IF EXISTS `mufajok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mufajok` (
  `mufaj_id` int NOT NULL AUTO_INCREMENT,
  `mufaj_nev` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`mufaj_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mufajok`
--

LOCK TABLES `mufajok` WRITE;
/*!40000 ALTER TABLE `mufajok` DISABLE KEYS */;
INSERT INTO `mufajok` VALUES (1,'fantasy'),(2,'krimi'),(3,'romantikus'),(4,'sci-fi'),(5,'önfejlesztő');
/*!40000 ALTER TABLE `mufajok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'konyvajanlo'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 14:36:58
