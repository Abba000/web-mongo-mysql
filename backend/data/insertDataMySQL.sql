CREATE DATABASE  IF NOT EXISTS `pokemon_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pokemon_db`;
-- MySQL dump 10.13  Distrib 8.0.33, for Win64 (x86_64)
--
-- Host: localhost    Database: pokemon_db
-- ------------------------------------------------------
-- Server version	8.0.33

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `pokemones`
--

DROP TABLE IF EXISTS `pokemones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pokemones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `region_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `region_id` (`region_id`),
  CONSTRAINT `pokemones_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `regiones` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=387 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pokemones`
--

LOCK TABLES `pokemones` WRITE;
/*!40000 ALTER TABLE `pokemones` DISABLE KEYS */;
INSERT INTO `pokemones` VALUES (1,1,'Bulbasaur',1),(2,2,'Ivysaur',1),(3,3,'Venusaur',1),(4,4,'Charmander',1),(5,5,'Charmeleon',1),(6,6,'Charizard',1),(7,7,'Squirtle',1),(8,8,'Wartortle',1),(9,9,'Blastoise',1),(10,10,'Caterpie',1),(11,11,'Metapod',1),(12,12,'Butterfree',1),(13,13,'Weedle',1),(14,14,'Kakuna',1),(15,15,'Beedrill',1),(16,16,'Pidgey',1),(17,17,'Pidgeotto',1),(18,18,'Pidgeot',1),(19,19,'Rattata',1),(20,20,'Raticate',1),(21,21,'Spearow',1),(22,22,'Fearow',1),(23,23,'Ekans',1),(24,24,'Arbok',1),(25,25,'Pikachu',1),(26,26,'Raichu',1),(27,27,'Sandshrew',1),(28,28,'Sandslash',1),(29,29,'Nidoran♀',1),(30,30,'Nidorina',1),(31,31,'Nidoqueen',1),(32,32,'Nidoran♂',1),(33,33,'Nidorino',1),(34,34,'Nidoking',1),(35,35,'Clefairy',1),(36,36,'Clefable',1),(37,37,'Vulpix',1),(38,38,'Ninetales',1),(39,39,'Jigglypuff',1),(40,40,'Wigglytuff',1),(41,41,'Zubat',1),(42,42,'Golbat',1),(43,43,'Oddish',1),(44,44,'Gloom',1),(45,45,'Vileplume',1),(46,46,'Paras',1),(47,47,'Parasect',1),(48,48,'Venonat',1),(49,49,'Venomoth',1),(50,50,'Diglett',1),(51,51,'Dugtrio',1),(52,52,'Meowth',1),(53,53,'Persian',1),(54,54,'Psyduck',1),(55,55,'Golduck',1),(56,56,'Mankey',1),(57,57,'Primeape',1),(58,58,'Growlithe',1),(59,59,'Arcanine',1),(60,60,'Poliwag',1),(61,61,'Poliwhirl',1),(62,62,'Poliwrath',1),(63,63,'Abra',1),(64,64,'Kadabra',1),(65,65,'Alakazam',1),(66,66,'Machop',1),(67,67,'Machoke',1),(68,68,'Machamp',1),(69,69,'Bellsprout',1),(70,70,'Weepinbell',1),(71,71,'Victreebel',1),(72,72,'Tentacool',1),(73,73,'Tentacruel',1),(74,74,'Geodude',1),(75,75,'Graveler',1),(76,76,'Golem',1),(77,77,'Ponyta',1),(78,78,'Rapidash',1),(79,79,'Slowpoke',1),(80,80,'Slowbro',1),(81,81,'Magnemite',1),(82,82,'Magneton',1),(83,83,'Farfetch’d',1),(84,84,'Doduo',1),(85,85,'Dodrio',1),(86,86,'Seel',1),(87,87,'Dewgong',1),(88,88,'Grimer',1),(89,89,'Muk',1),(90,90,'Shellder',1),(91,91,'Cloyster',1),(92,92,'Gastly',1),(93,93,'Haunter',1),(94,94,'Gengar',1),(95,95,'Onix',1),(96,96,'Drowzee',1),(97,97,'Hypno',1),(98,98,'Krabby',1),(99,99,'Kingler',1),(100,100,'Voltorb',1),(101,101,'Electrode',1),(102,102,'Exeggcute',1),(103,103,'Exeggutor',1),(104,104,'Cubone',1),(105,105,'Marowak',1),(106,106,'Hitmonlee',1),(107,107,'Hitmonchan',1),(108,108,'Lickitung',1),(109,109,'Koffing',1),(110,110,'Weezing',1),(111,111,'Rhyhorn',1),(112,112,'Rhydon',1),(113,113,'Chansey',1),(114,114,'Tangela',1),(115,115,'Kangaskhan',1),(116,116,'Horsea',1),(117,117,'Seadra',1),(118,118,'Goldeen',1),(119,119,'Seaking',1),(120,120,'Staryu',1),(121,121,'Starmie',1),(122,122,'Mr. Mime',1),(123,123,'Scyther',1),(124,124,'Jynx',1),(125,125,'Electabuzz',1),(126,126,'Magmar',1),(127,127,'Pinsir',1),(128,128,'Tauros',1),(129,129,'Magikarp',1),(130,130,'Gyarados',1),(131,131,'Lapras',1),(132,132,'Ditto',1),(133,133,'Eevee',1),(134,134,'Vaporeon',1),(135,135,'Jolteon',1),(136,136,'Flareon',1),(137,137,'Porygon',1),(138,138,'Omanyte',1),(139,139,'Omastar',1),(140,140,'Kabuto',1),(141,141,'Kabutops',1),(142,142,'Aerodactyl',1),(143,143,'Snorlax',1),(144,144,'Articuno',1),(145,145,'Zapdos',1),(146,146,'Moltres',1),(147,147,'Dratini',1),(148,148,'Dragonair',1),(149,149,'Dragonite',1),(150,150,'Mewtwo',1),(151,151,'Mew',1),(152,152,'Chikorita',2),(153,153,'Bayleef',2),(154,154,'Meganium',2),(155,155,'Cyndaquil',2),(156,156,'Quilava',2),(157,157,'Typhlosion',2),(158,158,'Totodile',2),(159,159,'Croconaw',2),(160,160,'Feraligatr',2),(161,161,'Sentret',2),(162,162,'Furret',2),(163,163,'Hoothoot',2),(164,164,'Noctowl',2),(165,165,'Ledyba',2),(166,166,'Ledian',2),(167,167,'Spinarak',2),(168,168,'Ariados',2),(169,169,'Crobat',2),(170,170,'Chinchou',2),(171,171,'Lanturn',2),(172,172,'Pichu',2),(173,173,'Cleffa',2),(174,174,'Igglybuff',2),(175,175,'Togepi',2),(176,176,'Togetic',2),(177,177,'Natu',2),(178,178,'Xatu',2),(179,179,'Mareep',2),(180,180,'Flaaffy',2),(181,181,'Ampharos',2),(182,182,'Bellossom',2),(183,183,'Marill',2),(184,184,'Azumarill',2),(185,185,'Sudowoodo',2),(186,186,'Politoed',2),(187,187,'Hoppip',2),(188,188,'Skiploom',2),(189,189,'Jumpluff',2),(190,190,'Aipom',2),(191,191,'Sunkern',2),(192,192,'Sunflora',2),(193,193,'Yanma',2),(194,194,'Wooper',2),(195,195,'Quagsire',2),(196,196,'Espeon',2),(197,197,'Umbreon',2),(198,198,'Murkrow',2),(199,199,'Slowking',2),(200,200,'Misdreavus',2),(201,201,'Unown',2),(202,202,'Wobbuffet',2),(203,203,'Girafarig',2),(204,204,'Pineco',2),(205,205,'Forretress',2),(206,206,'Dunsparce',2),(207,207,'Gligar',2),(208,208,'Steelix',2),(209,209,'Snubbull',2),(210,210,'Granbull',2),(211,211,'Qwilfish',2),(212,212,'Scizor',2),(213,213,'Shuckle',2),(214,214,'Heracross',2),(215,215,'Sneasel',2),(216,216,'Teddiursa',2),(217,217,'Ursaring',2),(218,218,'Slugma',2),(219,219,'Magcargo',2),(220,220,'Swinub',2),(221,221,'Piloswine',2),(222,222,'Corsola',2),(223,223,'Remoraid',2),(224,224,'Octillery',2),(225,225,'Delibird',2),(226,226,'Mantine',2),(227,227,'Skarmory',2),(228,228,'Houndour',2),(229,229,'Houndoom',2),(230,230,'Kingdra',2),(231,231,'Phanpy',2),(232,232,'Donphan',2),(233,233,'Porygon2',2),(234,234,'Stantler',2),(235,235,'Smeargle',2),(236,236,'Tyrogue',2),(237,237,'Hitmontop',2),(238,238,'Smoochum',2),(239,239,'Elekid',2),(240,240,'Magby',2),(241,241,'Miltank',2),(242,242,'Blissey',2),(243,243,'Raikou',2),(244,244,'Entei',2),(245,245,'Suicune',2),(246,246,'Larvitar',2),(247,247,'Pupitar',2),(248,248,'Tyranitar',2),(249,249,'Lugia',2),(250,250,'Ho-Oh',2),(251,251,'Celebi',2),(252,252,'Treecko',3),(253,253,'Grovyle',3),(254,254,'Sceptile',3),(255,255,'Torchic',3),(256,256,'Combusken',3),(257,257,'Blaziken',3),(258,258,'Mudkip',3),(259,259,'Marshtomp',3),(260,260,'Swampert',3),(261,261,'Poochyena',3),(262,262,'Mightyena',3),(263,263,'Zigzagoon',3),(264,264,'Linoone',3),(265,265,'Wurmple',3),(266,266,'Silcoon',3),(267,267,'Beautifly',3),(268,268,'Cascoon',3),(269,269,'Dustox',3),(270,270,'Lotad',3),(271,271,'Lombre',3),(272,272,'Ludicolo',3),(273,273,'Seedot',3),(274,274,'Nuzleaf',3),(275,275,'Shiftry',3),(276,276,'Taillow',3),(277,277,'Swellow',3),(278,278,'Wingull',3),(279,279,'Pelipper',3),(280,280,'Ralts',3),(281,281,'Kirlia',3),(282,282,'Gardevoir',3),(283,283,'Surskit',3),(284,284,'Masquerain',3),(285,285,'Shroomish',3),(286,286,'Breloom',3),(287,287,'Slakoth',3),(288,288,'Vigoroth',3),(289,289,'Slaking',3),(290,290,'Nincada',3),(291,291,'Ninjask',3),(292,292,'Shedinja',3),(293,293,'Whismur',3),(294,294,'Loudred',3),(295,295,'Exploud',3),(296,296,'Makuhita',3),(297,297,'Hariyama',3),(298,298,'Azurill',3),(299,299,'Nosepass',3),(300,300,'Skitty',3),(301,301,'Delcatty',3),(302,302,'Sableye',3),(303,303,'Mawile',3),(304,304,'Aron',3),(305,305,'Lairon',3),(306,306,'Aggron',3),(307,307,'Meditite',3),(308,308,'Medicham',3),(309,309,'Electrike',3),(310,310,'Manectric',3),(311,311,'Plusle',3),(312,312,'Minun',3),(313,313,'Volbeat',3),(314,314,'Illumise',3),(315,315,'Roselia',3),(316,316,'Gulpin',3),(317,317,'Swalot',3),(318,318,'Carvanha',3),(319,319,'Sharpedo',3),(320,320,'Wailmer',3),(321,321,'Wailord',3),(322,322,'Numel',3),(323,323,'Camerupt',3),(324,324,'Torkoal',3),(325,325,'Spoink',3),(326,326,'Grumpig',3),(327,327,'Spinda',3),(328,328,'Trapinch',3),(329,329,'Vibrava',3),(330,330,'Flygon',3),(331,331,'Cacnea',3),(332,332,'Cacturne',3),(333,333,'Swablu',3),(334,334,'Altaria',3),(335,335,'Zangoose',3),(336,336,'Seviper',3),(337,337,'Lunatone',3),(338,338,'Solrock',3),(339,339,'Barboach',3),(340,340,'Whiscash',3),(341,341,'Corphish',3),(342,342,'Crawdaunt',3),(343,343,'Baltoy',3),(344,344,'Claydol',3),(345,345,'Lileep',3),(346,346,'Cradily',3),(347,347,'Anorith',3),(348,348,'Armaldo',3),(349,349,'Feebas',3),(350,350,'Milotic',3),(351,351,'Castform',3),(352,352,'Kecleon',3),(353,353,'Shuppet',3),(354,354,'Banette',3),(355,355,'Duskull',3),(356,356,'Dusclops',3),(357,357,'Tropius',3),(358,358,'Chimecho',3),(359,359,'Absol',3),(360,360,'Wynaut',3),(361,361,'Snorunt',3),(362,362,'Glalie',3),(363,363,'Spheal',3),(364,364,'Sealeo',3),(365,365,'Walrein',3),(366,366,'Clamperl',3),(367,367,'Huntail',3),(368,368,'Gorebyss',3),(369,369,'Relicanth',3),(370,370,'Luvdisc',3),(371,371,'Bagon',3),(372,372,'Shelgon',3),(373,373,'Salamence',3),(374,374,'Beldum',3),(375,375,'Metang',3),(376,376,'Metagross',3),(377,377,'Regirock',3),(378,378,'Regice',3),(379,379,'Registeel',3),(380,380,'Latias',3),(381,381,'Latios',3),(382,382,'Kyogre',3),(383,383,'Groudon',3),(384,384,'Rayquaza',3),(385,385,'Jirachi',3),(386,386,'Deoxys',3);
/*!40000 ALTER TABLE `pokemones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regiones`
--

DROP TABLE IF EXISTS `regiones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regiones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regiones`
--

LOCK TABLES `regiones` WRITE;
/*!40000 ALTER TABLE `regiones` DISABLE KEYS */;
INSERT INTO `regiones` VALUES (1,'Kanto'),(2,'Johto'),(3,'Hoenn');
/*!40000 ALTER TABLE `regiones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'pokemon_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `GetPokemonByRegion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetPokemonByRegion`(
    IN p_region_id INT
)
BEGIN
    SELECT p.numero, p.nombre, r.nombre AS region
    FROM pokemones p
    INNER JOIN regiones r ON p.region_id = r.id
    WHERE p.region_id = p_region_id
    ORDER BY p.numero;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `nombre_procedimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `nombre_procedimiento`()
BEGIN
    -- Aquí van las sentencias SQL
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-18 16:09:25
