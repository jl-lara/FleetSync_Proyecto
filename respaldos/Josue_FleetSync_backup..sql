-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: DBGESTIONVIAJES
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `conductor`
--

DROP TABLE IF EXISTS `conductor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conductor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `licencia` varchar(50) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `vehiculo_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `licencia` (`licencia`),
  KEY `vehiculo_id` (`vehiculo_id`),
  CONSTRAINT `conductor_ibfk_1` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculo` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conductor`
--

LOCK TABLES `conductor` WRITE;
/*!40000 ALTER TABLE `conductor` DISABLE KEYS */;
INSERT INTO `conductor` VALUES (1,'Melania Castejón','LIC-61373153','+34958 346 476',5),(2,'Miriam Cerdá-Benitez','LIC-66642041','+34 800447730',NULL),(3,'Lope Aurelio Montalbán Ariño','LIC-28190359','+34 886 058 301',10),(4,'Tristán Alcalá Alcalde','LIC-68064071','+34 800567202',NULL),(5,'Andrés Felipe de Fiol','LIC-17866675','+34 887187353',9),(6,'Evita Alcalá Rebollo','LIC-65901309','+34 682 47 37 30',9),(7,'Mirta Palomar-Araujo','LIC-34733142','+34 846 37 75 17',5),(8,'Curro Pellicer Toro','LIC-02973909','+34 980273699',1),(9,'Eutropio Hector Andrade Maldonado','LIC-23965587','+34727 619 522',10),(10,'Donato Toledo-Lucena','LIC-56561739','+34871 91 44 29',NULL),(11,'Chita de Pedro','LIC-22656619','+34810 58 74 15',3),(12,'Gloria García','LIC-42894569','+34 978948859',3),(13,'Ramona de Aranda','LIC-00154126','+34841 712 799',7),(14,'Clarisa Pombo Escolano','LIC-47424969','+34922 89 12 84',7),(15,'Anselma Suarez Estevez','LIC-16083337','+34 874 52 24 65',5);
/*!40000 ALTER TABLE `conductor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rutas`
--

DROP TABLE IF EXISTS `rutas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rutas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `origen_lat` decimal(10,7) NOT NULL,
  `origen_lon` decimal(10,7) NOT NULL,
  `destino_lat` decimal(10,7) NOT NULL,
  `destino_lon` decimal(10,7) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rutas`
--

LOCK TABLES `rutas` WRITE;
/*!40000 ALTER TABLE `rutas` DISABLE KEYS */;
INSERT INTO `rutas` VALUES (1,'Ruta Sevilla → Guadalajara',37.3886303,-5.9953403,20.6720375,-103.3383960),(2,'Ruta Santiago → Guadalajara',-33.4376995,-70.6510671,20.6720375,-103.3383960),(3,'Ruta Santiago → Valencia',-33.4376995,-70.6510671,39.4697065,-0.3763353),(4,'Ruta Ciudad de México → Valencia',19.3207722,-99.1514678,39.4697065,-0.3763353),(5,'Ruta Santiago → Guadalajara',-33.4376995,-70.6510671,20.6720375,-103.3383960),(6,'Ruta Lima → Bogotá',-12.0459808,-77.0305912,4.6533817,-74.0836331),(7,'Ruta Valencia → Ciudad de México',39.4697065,-0.3763353,19.3207722,-99.1514678),(8,'Ruta Sevilla → Buenos Aires',37.3886303,-5.9953403,-34.6095579,-58.3887904),(9,'Ruta Guadalajara → Lima',20.6720375,-103.3383960,-12.0459808,-77.0305912),(10,'Ruta Buenos Aires → Valencia',-34.6095579,-58.3887904,39.4697065,-0.3763353),(11,'Ruta Valencia → Ciudad de México',39.4697065,-0.3763353,19.3207722,-99.1514678),(12,'Ruta Madrid → Buenos Aires',40.4167820,-3.7035070,-34.6095579,-58.3887904),(13,'Ruta Lima → Sevilla',-12.0459808,-77.0305912,37.3886303,-5.9953403),(14,'Ruta Ciudad de México → Buenos Aires',19.3207722,-99.1514678,-34.6095579,-58.3887904),(15,'Ruta Barcelona → Santiago',41.3825802,2.1770730,-33.4376995,-70.6510671),(16,'Ruta Bogotá → Valencia',4.6533817,-74.0836331,39.4697065,-0.3763353),(17,'Ruta Guadalajara → Bogotá',20.6720375,-103.3383960,4.6533817,-74.0836331),(18,'Ruta Buenos Aires → Santiago',-34.6095579,-58.3887904,-33.4376995,-70.6510671),(19,'Ruta Barcelona → Guadalajara',41.3825802,2.1770730,20.6720375,-103.3383960),(20,'Ruta Bogotá → Barcelona',4.6533817,-74.0836331,41.3825802,2.1770730),(21,'Ruta Santiago → Barcelona',-33.4376995,-70.6510671,41.3825802,2.1770730),(22,'Ruta Bogotá → Sevilla',4.6533817,-74.0836331,37.3886303,-5.9953403),(23,'Ruta Buenos Aires → Sevilla',-34.6095579,-58.3887904,37.3886303,-5.9953403),(24,'Ruta Buenos Aires → Valencia',-34.6095579,-58.3887904,39.4697065,-0.3763353),(25,'Ruta Buenos Aires → Valencia',-34.6095579,-58.3887904,39.4697065,-0.3763353),(26,'Ruta Lima → Madrid',-12.0459808,-77.0305912,40.4167820,-3.7035070),(27,'Ruta Lima → Buenos Aires',-12.0459808,-77.0305912,-34.6095579,-58.3887904),(28,'Ruta Valencia → Madrid',39.4697065,-0.3763353,40.4167820,-3.7035070),(29,'Ruta Buenos Aires → Valencia',-34.6095579,-58.3887904,39.4697065,-0.3763353),(30,'Ruta Valencia → Lima',39.4697065,-0.3763353,-12.0459808,-77.0305912),(31,'Ruta Bogotá → Sevilla',4.6533817,-74.0836331,37.3886303,-5.9953403),(32,'Ruta Madrid → Sevilla',40.4167820,-3.7035070,37.3886303,-5.9953403),(33,'Ruta Barcelona → Buenos Aires',41.3825802,2.1770730,-34.6095579,-58.3887904),(34,'Ruta Barcelona → Lima',41.3825802,2.1770730,-12.0459808,-77.0305912),(35,'Ruta Santiago → Guadalajara',-33.4376995,-70.6510671,20.6720375,-103.3383960),(36,'Ruta Ciudad de México → Barcelona',19.3207722,-99.1514678,41.3825802,2.1770730),(37,'Ruta Ciudad de México → Santiago',19.3207722,-99.1514678,-33.4376995,-70.6510671),(38,'Ruta Lima → Valencia',-12.0459808,-77.0305912,39.4697065,-0.3763353),(39,'Ruta Guadalajara → Buenos Aires',20.6720375,-103.3383960,-34.6095579,-58.3887904),(40,'Ruta Guadalajara → Bogotá',20.6720375,-103.3383960,4.6533817,-74.0836331),(41,'Ruta Ciudad de México → Guadalajara',19.3207722,-99.1514678,20.6720375,-103.3383960),(42,'Ruta Barcelona → Madrid',41.3825802,2.1770730,40.4167820,-3.7035070),(43,'Ruta Barcelona → Madrid',41.3825802,2.1770730,40.4167820,-3.7035070),(44,'Ruta Valencia → Sevilla',39.4697065,-0.3763353,37.3886303,-5.9953403),(45,'Ruta Barcelona → Ciudad de México',41.3825802,2.1770730,19.3207722,-99.1514678),(46,'Ruta Santiago → Sevilla',-33.4376995,-70.6510671,37.3886303,-5.9953403),(47,'Ruta Barcelona → Lima',41.3825802,2.1770730,-12.0459808,-77.0305912),(48,'Ruta Santiago → Valencia',-33.4376995,-70.6510671,39.4697065,-0.3763353),(49,'Ruta Guadalajara → Sevilla',20.6720375,-103.3383960,37.3886303,-5.9953403),(50,'Ruta Valencia → Santiago',39.4697065,-0.3763353,-33.4376995,-70.6510671);
/*!40000 ALTER TABLE `rutas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Guillermo Alberdi Solé','fidelduran@example.com','+34 981 966 596'),(2,'Maximino Company-Benavent','mrodenas@example.net','+34921 993 604'),(3,'Seve Fabián Suarez Zamorano','nlarrea@example.com','+34946550454'),(4,'Salvador Cerdá','nllano@example.net','+34821110281'),(5,'Laura Pardo-Valentín','fmaza@example.net','+34875 429 786'),(6,'Hortensia del Alcalde','vjaen@example.org','+34 973 44 00 17'),(7,'Rocío León-Llabrés','candido33@example.com','+34 883 964 758'),(8,'Leonardo de Figueras','eusebiagilabert@example.org','+34 982763712'),(9,'Gonzalo Aureliano Iglesias Oliver','mariano07@example.org','+34 980 31 02 43'),(10,'Azucena Cabrera Benet','virginiaiglesias@example.net','+34848 075 468'),(11,'Fortunato Huerta Melero','encarnitaatienza@example.net','+34 902417418'),(12,'Camilo Ariño Díaz','pelaezmaristela@example.com','+34985 23 09 59'),(13,'Natanael Rey Mercader','jmatas@example.net','+34 972 55 16 63'),(14,'Dorita Muro Guijarro','baqueroolivia@example.com','+34608 06 83 33'),(15,'Jose Antonio Bilbao','yjover@example.com','+34986 58 55 65'),(16,'Manuelita Sanz Valenzuela','hrovira@example.com','+34 845 49 35 88'),(17,'Ale Nuñez Castejón','wmancebo@example.org','+34974 048 993'),(18,'Yago Chacón Matas','lucio82@example.net','+34706 558 253'),(19,'Rufino Borrell Franch','francisco-jose94@example.org','+34 731378352'),(20,'Natalio Alonso Sierra','ftaboada@example.com','+34837955498'),(21,'Daniel Noriega Oliver','angelitasaura@example.org','+34 848 25 02 59'),(22,'Juan Pablo Ochoa Vallejo','hortensia61@example.org','+34 847 119 259'),(23,'Ramón del Falcón','domitila69@example.org','+34 817 975 667'),(24,'Fabiana Rocío Bastida Sanabria','gfabregas@example.net','+34 883 62 65 77'),(25,'Fidel Arce Español','gertrudisbarreda@example.com','+34 885830712'),(26,'Georgina Pacheco Morales','rodriguezjose-mari@example.com','+34 826 21 88 39'),(27,'Fortunata Tomas Montaña','vazquezleonel@example.org','+34 941293771'),(28,'Urbano Torralba','yaizaaroca@example.org','+34975175274'),(29,'José María Madrid Ibarra','adoracioncasares@example.com','+34 873 53 11 70'),(30,'Silvio Almansa-Hernandez','ciriaco57@example.net','+34 873 362 266'),(31,'Socorro Cortés Pavón','caparrosrosario@example.org','+34 971 16 51 74'),(32,'Almudena Miró-Cerdá','mariselaamores@example.com','+34 871 006 840'),(33,'Elisabet Cruz Valdés','fabricio55@example.com','+34918385500'),(34,'Adelina Gámez-Marin','carlafuertes@example.org','+34876 68 07 34'),(35,'Luna Coronado Aparicio','aureaborrell@example.net','+34826161279'),(36,'Obdulia Rosalía Bernat Rivas','arocanatalio@example.com','+34 947414239'),(37,'Julie Rosalinda Valverde Vicens','sanchoeleuterio@example.com','+34 982 96 48 17'),(38,'Édgar Amat Belmonte','wnoguera@example.org','+34 823015096'),(39,'Luna Barco Izquierdo','estradadario@example.org','+34 974 505 766'),(40,'Régulo Marín Nadal','ferreroalfonso@example.com','+34 978 448 293'),(41,'Rolando Martinez-Tomé','macariaarrieta@example.org','+34 920472809'),(42,'Amarilis Mate Ponce','castellanosberta@example.org','+34981 34 91 18'),(43,'Águeda Iriarte Tamarit','marisol02@example.net','+34924638667'),(44,'Candelario Arenas Gimeno','acunajudith@example.com','+34926 45 85 88'),(45,'Zaida Plana Pera','silvasabas@example.org','+34946 105 408'),(46,'Candelaria de Arranz','nicolasa33@example.org','+34875 53 92 31'),(47,'Palmira Beltrán Conesa','demetrio70@example.org','+34 910 63 40 21'),(48,'Inmaculada Tena Ibarra','juan-carlosvelez@example.org','+34871 423 846'),(49,'Vilma Silvia Romero Corominas','ricarda87@example.com','+34828 754 769'),(50,'Domingo Robles Mancebo','erasmomiro@example.com','+34976 39 97 21');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehiculo`
--

DROP TABLE IF EXISTS `vehiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehiculo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `placa` varchar(20) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `capacidad_kg` decimal(8,2) NOT NULL,
  `estado` enum('activo','mantenimiento','baja') DEFAULT 'activo',
  PRIMARY KEY (`id`),
  UNIQUE KEY `placa` (`placa`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehiculo`
--

LOCK TABLES `vehiculo` WRITE;
/*!40000 ALTER TABLE `vehiculo` DISABLE KEYS */;
INSERT INTO `vehiculo` VALUES (1,'AYH-8893','Volkswagen','2003',1647.80,'mantenimiento'),(2,'GDO-4711','Scania','2025',4136.96,'mantenimiento'),(3,'HEP-4771','Mercedes-Benz','2025',1344.20,'activo'),(4,'SNS-7140','Mercedes-Benz','1987',3840.63,'activo'),(5,'DRM-5132','Volvo','2001',1183.09,'mantenimiento'),(6,'ROD-0347','Volvo','2012',4356.43,'activo'),(7,'SPD-7429','Ford','1994',1214.80,'activo'),(8,'ETO-0359','Mercedes-Benz','2003',3153.50,'mantenimiento'),(9,'IVW-5560','Volvo','1999',3629.14,'activo'),(10,'YIF-9487','Volvo','2013',4372.57,'activo');
/*!40000 ALTER TABLE `vehiculo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `viaje`
--

DROP TABLE IF EXISTS `viaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `viaje` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `ruta_id` int NOT NULL,
  `conductor_id` int NOT NULL,
  `fecha_salida` datetime NOT NULL,
  `fecha_llegada` datetime DEFAULT NULL,
  `estado` enum('pendiente','en_curso','completado') DEFAULT 'pendiente',
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `ruta_id` (`ruta_id`),
  KEY `conductor_id` (`conductor_id`),
  CONSTRAINT `viaje_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_2` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `viaje_ibfk_3` FOREIGN KEY (`conductor_id`) REFERENCES `conductor` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `viaje`
--

LOCK TABLES `viaje` WRITE;
/*!40000 ALTER TABLE `viaje` DISABLE KEYS */;
INSERT INTO `viaje` VALUES (1,1,1,2,'2026-06-09 20:34:50','2026-06-10 20:34:50','en_curso'),(2,2,2,8,'2026-06-09 20:40:03','2026-06-16 20:40:03','completado'),(3,3,3,2,'2026-06-09 20:40:10','2026-06-11 20:40:10','pendiente'),(4,4,4,14,'2026-06-09 20:36:02','2026-06-10 20:36:02','pendiente'),(5,5,5,2,'2026-06-09 20:35:19','2026-06-11 20:35:19','pendiente'),(6,6,6,11,'2026-06-09 20:36:11','2026-06-13 20:36:11','completado'),(7,7,7,14,'2026-06-09 20:39:13','2026-06-11 20:39:13','en_curso'),(8,8,8,5,'2026-06-09 20:35:51','2026-06-12 20:35:51','completado'),(9,9,9,9,'2026-06-09 20:40:26','2026-06-14 20:40:26','pendiente'),(10,10,10,6,'2026-06-09 20:38:55','2026-06-11 20:38:55','completado'),(11,11,11,1,'2026-06-09 20:39:10','2026-06-13 20:39:10','en_curso'),(12,12,12,2,'2026-06-09 20:38:57','2026-06-12 20:38:57','completado'),(13,13,13,13,'2026-06-09 20:38:30','2026-06-10 20:38:30','completado'),(14,14,14,4,'2026-06-09 20:40:16','2026-06-11 20:40:16','completado'),(15,15,15,7,'2026-06-09 20:40:00','2026-06-15 20:40:00','en_curso'),(16,16,16,7,'2026-06-09 20:38:27','2026-06-15 20:38:27','completado'),(17,17,17,3,'2026-06-09 20:38:36','2026-06-10 20:38:36','completado'),(18,18,18,15,'2026-06-09 20:37:38','2026-06-15 20:37:38','pendiente'),(19,19,19,11,'2026-06-09 20:40:42','2026-06-10 20:40:42','en_curso'),(20,20,20,15,'2026-06-09 20:40:26','2026-06-15 20:40:26','pendiente'),(21,21,21,4,'2026-06-09 20:36:42','2026-06-12 20:36:42','pendiente'),(22,22,22,5,'2026-06-09 20:39:36','2026-06-10 20:39:36','completado'),(23,23,23,11,'2026-06-09 20:37:00','2026-06-14 20:37:00','pendiente'),(24,24,24,15,'2026-06-09 20:37:57','2026-06-11 20:37:57','pendiente'),(25,25,25,10,'2026-06-09 20:35:29','2026-06-11 20:35:29','pendiente'),(26,26,26,13,'2026-06-09 20:37:03','2026-06-16 20:37:03','en_curso'),(27,27,27,8,'2026-06-09 20:40:42','2026-06-10 20:40:42','pendiente'),(28,28,28,12,'2026-06-09 20:40:26','2026-06-16 20:40:26','completado'),(29,29,29,2,'2026-06-09 20:37:56','2026-06-16 20:37:56','pendiente'),(30,30,30,10,'2026-06-09 20:35:31','2026-06-13 20:35:31','completado'),(31,31,31,9,'2026-06-09 20:38:03','2026-06-11 20:38:03','completado'),(32,32,32,10,'2026-06-09 20:40:27','2026-06-11 20:40:27','en_curso'),(33,33,33,7,'2026-06-09 20:36:41','2026-06-14 20:36:41','en_curso'),(34,34,34,14,'2026-06-09 20:38:39','2026-06-14 20:38:39','completado'),(35,35,35,1,'2026-06-09 20:37:41','2026-06-14 20:37:41','pendiente'),(36,36,36,13,'2026-06-09 20:35:43','2026-06-10 20:35:43','completado'),(37,37,37,7,'2026-06-09 20:36:08','2026-06-10 20:36:08','pendiente'),(38,38,38,6,'2026-06-09 20:35:43','2026-06-15 20:35:43','en_curso'),(39,39,39,15,'2026-06-09 20:38:31','2026-06-14 20:38:31','en_curso'),(40,40,40,9,'2026-06-09 20:35:57','2026-06-13 20:35:57','en_curso'),(41,41,41,10,'2026-06-09 20:39:02','2026-06-16 20:39:02','pendiente'),(42,42,42,6,'2026-06-09 20:38:39','2026-06-14 20:38:39','en_curso'),(43,43,43,15,'2026-06-09 20:35:14','2026-06-12 20:35:14','en_curso'),(44,44,44,6,'2026-06-09 20:35:27','2026-06-15 20:35:27','en_curso'),(45,45,45,2,'2026-06-09 20:36:20','2026-06-14 20:36:20','en_curso'),(46,46,46,2,'2026-06-09 20:37:39','2026-06-15 20:37:39','pendiente'),(47,47,47,12,'2026-06-09 20:37:22','2026-06-15 20:37:22','completado'),(48,48,48,11,'2026-06-09 20:36:32','2026-06-11 20:36:32','completado'),(49,49,49,7,'2026-06-09 20:35:38','2026-06-14 20:35:38','completado'),(50,50,50,13,'2026-06-09 20:36:10','2026-06-11 20:36:10','pendiente');
/*!40000 ALTER TABLE `viaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'DBGESTIONVIAJES'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-10  3:43:18
