-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: pollo_fresco
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `pollo_fresco`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `pollo_fresco` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `pollo_fresco`;

--
-- Table structure for table `auditorias_seguridad`
--

DROP TABLE IF EXISTS `auditorias_seguridad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditorias_seguridad` (
  `auditoria_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `evento_uuid` char(36) NOT NULL,
  `usuario_id` bigint(20) unsigned DEFAULT NULL,
  `rol` varchar(30) DEFAULT NULL,
  `metodo` varchar(10) NOT NULL,
  `ruta` varchar(255) NOT NULL,
  `estado_http` smallint(5) unsigned NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `agente` varchar(500) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`auditoria_id`),
  UNIQUE KEY `auditorias_seguridad_evento_uuid_unique` (`evento_uuid`),
  KEY `auditorias_seguridad_usuario_id_index` (`usuario_id`),
  KEY `auditorias_seguridad_ruta_index` (`ruta`),
  KEY `auditorias_seguridad_estado_http_index` (`estado_http`),
  KEY `auditorias_seguridad_ip_index` (`ip`),
  KEY `auditorias_seguridad_creado_en_index` (`creado_en`)
) ENGINE=InnoDB AUTO_INCREMENT=268 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditorias_seguridad`
--

LOCK TABLES `auditorias_seguridad` WRITE;
/*!40000 ALTER TABLE `auditorias_seguridad` DISABLE KEYS */;
INSERT INTO `auditorias_seguridad` VALUES (3,'f673ae94-5778-4939-b957-c4392fe44206',1,'admin','POST','/api/mantenimiento/reiniciar',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:20:52'),(4,'b148d59c-f155-4d56-8115-d779e14a9982',1,'admin','POST','/api/mantenimiento/reiniciar',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:21:00'),(5,'ad56d254-1296-4fad-9cf8-194da1992a50',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:21:11'),(6,'4f64ed05-6be9-4515-a019-ce84689c237a',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:21:15'),(7,'1a50f8df-4085-47d5-833b-15a884d6ee1f',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:21:17'),(8,'348611ba-82bd-42cf-bf9a-2a0cee3930b7',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:30'),(9,'fcedd945-87be-46b1-b217-5cfa5cf33b98',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:34'),(10,'af646214-e112-4059-9d32-b54360bbddd6',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:38'),(11,'8d4d04f6-cb11-44b9-9218-7428014b2f4c',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:41'),(12,'c1e345b8-c527-4dae-91a7-a6e3c7849c5c',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:44'),(13,'81d08f25-95b8-41e2-9a02-472d5e8d2eab',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:29:46'),(17,'6576c19f-5bed-4831-b74e-7d7766a271eb',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:40'),(18,'73f4ca5b-1882-4b45-b742-835a5ab9ce2c',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:42'),(19,'ff38ad5e-24ba-4997-8803-47a67d747ffe',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:44'),(20,'ae84f615-584d-4ab5-9117-3dc1c5090522',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:45'),(21,'3043ccf2-f4e3-4a65-b35d-8cefdac97f62',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:47'),(22,'e1cebe4c-dea1-478e-bbdd-4cfe1547bd08',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:49'),(23,'3b6ea4e2-5163-45b3-b5ce-a92ce3a06fa9',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:51'),(24,'dce70468-20c4-4823-a28f-c867171cd117',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:35:58'),(25,'ae8d4656-ce96-48d1-9fed-c1ab4e548829',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:02'),(26,'2be6388f-725f-4bbb-82e8-24aae0509365',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:13'),(27,'5951878f-8255-4544-86a9-6cc80a7f7ce7',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:15'),(28,'60e9eb85-7336-4ba8-a282-5af5304471cf',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:17'),(29,'19d248b8-5e6a-4db2-b3f8-2d692065d8fc',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:18'),(30,'a88af627-f8c7-40ca-8517-ae4dfb637d3a',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:19'),(31,'2e388d97-e3ed-4069-9b02-f444672f7a57',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:30'),(32,'40ee8c65-3611-44e3-9961-e73551994de8',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:30'),(33,'7ca0e19e-2779-4e5b-a590-b5cb74bde892',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:31'),(34,'c39d28c1-0c44-47d7-a276-76538a16c8d0',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:31'),(35,'1f7ab619-c888-48cf-9190-be28e52ed36a',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:32'),(36,'de7de988-2e98-45f9-ab83-025b3030c68f',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:32'),(37,'e345892d-07a9-4ba7-8712-a811d0f58df8',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:51'),(38,'80d11341-d428-44c8-902b-e1336d84ac0a',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:54'),(39,'686d3fa3-6d46-4323-a3ee-0d317bb82c66',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:36:55'),(40,'0ff7131b-9e87-47a4-b5dc-f5e338209ecc',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:03'),(41,'208d83fa-ef88-4f0b-9d59-db2deab36f01',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:04'),(42,'86645a5a-967a-474f-b3db-d22431e54a5b',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:04'),(43,'847b68e2-90cc-4640-97cb-96f66ea4f585',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:05'),(44,'38fa4782-8268-4675-bd22-25c467fb0683',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:05'),(45,'b0f2227e-4665-46ca-a704-c77ca87b17ea',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:08'),(46,'48d196ef-e772-43dc-9ef5-7ab66b5d03dc',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:37:10'),(47,'f370a85f-0006-4cf4-867c-a1e4cbf56038',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:47'),(48,'025f557d-82e5-4326-a8b6-c4948e23ed38',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:48'),(49,'d2b3f9aa-02c0-4080-85c0-045a9075d98e',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:49'),(50,'ab18fd60-7b18-4fd0-8c4a-37e8ad7d6891',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:50'),(51,'2ca4eb0c-9afe-4513-9c67-a08568c28016',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:53'),(52,'796512e3-5e87-4f5d-875a-c9867fd0c345',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:53'),(53,'93b1291f-d62b-42fd-887c-16ce635cca47',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:54'),(54,'96a8a26c-3455-47aa-9fce-6a19e1d5585d',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:54'),(55,'094a3c9c-a502-4990-8c5c-50a78347d387',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:40:55'),(56,'2f0c8a62-0a99-413e-9448-a22294ac987d',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:04'),(57,'d47cdc35-d38a-4932-8669-31d6a9b5da99',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:05'),(58,'421d33a8-9b9d-4f27-80ce-09740bfc594d',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:06'),(59,'8b712b9d-99d8-4ae0-bed3-4080a3185e86',1,'delivery','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:10'),(60,'7819f86c-e7df-41b5-bcb1-53b9c7324d9a',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:16'),(61,'5e1204fa-ecd4-4137-92d4-4c121d52e188',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:25'),(62,'e75169af-49b3-4d23-a85c-cc2312816548',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:41'),(63,'2ece6e31-a592-49f1-b1ae-f38ce64b02c5',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:48'),(64,'9f95fb5b-ab4e-428e-b164-752c8df96e33',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:50'),(65,'e98ab709-1ecf-4f32-9d73-889c62900ef6',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:43:54'),(66,'4caa2cf6-685c-4fb6-8b09-609553631f77',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:06'),(67,'a4fecb29-563a-4b01-a8b2-7cf4829bae10',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:08'),(68,'526cc9ce-7877-4ca1-bd44-809b2558d787',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:09'),(69,'4f2623c2-2163-4ee7-b1dc-5def0e74105f',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:10'),(70,'97cc6178-1540-4a06-9d00-bfc1fc9fad48',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:11'),(71,'3673b325-64c5-48ae-b127-aab11cc965cb',1,'cashier','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:24'),(72,'2ed8c716-f598-4855-ab8f-b4f8028869ae',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:34'),(73,'afeb92f5-ebc8-425f-a6cc-ca7abd96a1fc',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:44'),(77,'1609699e-5eb7-4c0a-a1ed-c4fdb9577429',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:51'),(78,'e1aac100-f2ab-4ad4-9a3d-ede8bc8a8af4',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:52'),(79,'fef53ec2-64f5-49fe-bba3-41224405c115',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:52'),(80,'9982e44f-2f2d-46b8-a467-4e48ec9d72cb',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:44:59'),(81,'bf0d4a99-879b-4981-b3b3-fa1d28ea2554',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:37'),(82,'afb4cd27-2ae6-4888-a5dc-33250fb6fa1d',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:39'),(83,'10a6a3eb-e66a-49bf-b77a-57560310cbb7',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:41'),(84,'c392dff3-70d0-4e9c-9a48-fdb009d06e64',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:42'),(85,'e5fa8cfe-b212-4bc0-83e2-054a8361ca0f',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:44'),(86,'fffcd216-95ad-4194-b404-c22d2271ce30',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:45'),(87,'fef489b1-83c4-4289-93a2-8a05e1f28e94',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:45'),(88,'d69a1ae2-a954-4138-ade6-0c0bced1a5ee',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:45'),(89,'183112b4-956e-4e2e-8db8-4a9abc9c4ee6',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:46'),(90,'791bb0fb-dcf1-4430-ae80-f1df98a8284c',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:46'),(91,'7fb96239-d6fe-4651-bd64-779697f52c6f',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:47'),(92,'f16541d6-62ed-4814-92b6-2e167abab4c6',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:47'),(93,'61fdb33d-45f0-4d7a-94e5-c4d281b047f7',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:48'),(94,'04a02bd9-bf99-41b5-a2bb-b5c21b5b57c8',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:48'),(95,'84b39817-c13b-49ad-a1f0-f20383caaa04',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:48'),(96,'8e52d38f-be85-4536-b21b-3e3c310f95c4',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:49'),(97,'d58b82ac-5254-43c3-83af-6482c71edd56',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:49'),(98,'465b8e58-eba2-4f8b-a2f0-edd1f4de9976',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:50'),(99,'1e187bd9-c2e5-4cd3-903f-5fe9869ad102',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:51'),(100,'f97fb0ac-6e7d-4de5-b5d2-262acd4ce9e3',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:53'),(101,'e3dc86e1-a8d6-416a-adcd-7c1e67072dfe',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:53'),(102,'a1a63137-60cc-44d9-b1d4-c15c454726e2',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:53'),(103,'c6e1e4c7-87e9-4a8e-bac0-8988c4dcab62',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:54'),(104,'41728394-3692-4f19-804c-f83d9b211d23',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:54'),(105,'82bce239-62ef-443a-8899-f0a0f4e0125e',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-06 22:51:55'),(109,'f9b5c3c4-ef35-4af8-a1b8-e40c0ac37b5d',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:31'),(110,'14026cdd-fca2-432c-a0fe-44af98ee4b4e',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:33'),(111,'e5c52e86-1347-4ce9-8570-ca52be452315',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:37'),(112,'a3d32359-1823-4ce7-9c91-bbcdd38e0a7a',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:38'),(113,'b6f520f2-9d4d-49af-a73e-b70a8553e570',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:38'),(114,'2c13b8e2-33d3-42a6-bb80-f6292da8b049',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:39'),(115,'8a1ab27f-2da7-4bfc-8339-1b5b6068ab39',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:39'),(116,'47225011-c0bb-43ee-8d70-cb5986ffb91f',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:40'),(117,'d7fb094b-ca18-4d61-a9df-c6e80513e671',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:40'),(118,'da22c66f-167c-43e0-8be3-15be216d8de1',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:41'),(119,'9c930c2a-ab38-47ab-99da-db273ae435cf',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:41'),(120,'05114b7b-56ac-4bc5-b2cc-86051e08124a',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:41'),(121,'daa80dfa-f8bf-45d3-8029-83ba843b206b',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:42'),(122,'ab3d04d5-ef4a-4f3a-9fd4-d8c8087801e7',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:42'),(123,'a70e3223-8d5b-4ae0-9669-923a62857e78',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:53'),(124,'7dbe5ede-fb32-4b28-a59a-0291c5ce58a7',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:53'),(125,'5a98fc73-b0b6-4337-8329-bdf59f32be7f',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:53'),(126,'a3afec17-e8fa-4642-b9cf-0f92d6b35ef7',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:54'),(127,'bcba7d2b-1d48-4bc7-bd06-b731c2cec8fa',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:55'),(128,'0b70350b-743e-4810-8871-20cd7d2b491e',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:41:55'),(129,'1ff374f2-de96-4bc9-840f-59b081283a97',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:45:37'),(130,'15243157-e7c7-4fe9-8a5d-af9d3355ee00',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:45:37'),(131,'6165aeab-e637-4666-8055-252fe080dbb6',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:45:39'),(132,'a0ab8dd6-0770-43c9-8435-549206d1abcc',1,'cashier','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:45:44'),(133,'356933f8-42ed-4cf6-a847-5d5797907c8f',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:00'),(134,'b6137b7f-7b93-4a1c-ae37-7d2f9825a815',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:07'),(135,'1a79e439-5eac-445e-948b-40aae2ca9e8c',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:08'),(136,'c7a0ea14-5366-4585-aba7-285ee199ad7d',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:11'),(137,'a332b22e-a107-4ef9-9f47-e1d77163cbdf',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:11'),(138,'3b7e7bb1-f2dd-4484-9da0-e6c2607686a7',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:12'),(139,'d4354f67-79a6-4361-92c7-ddf7ee003b64',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:12'),(140,'b5b0d371-faa2-4c67-86e5-a1796548ed62',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:12'),(141,'f9415c6c-94c4-467b-87d8-a90fe13a3c35',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:13'),(142,'f541c2dc-391a-41a4-a809-fde6db32be3e',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:13'),(143,'1ecb7adb-66f9-4474-bbd2-b0c0b93ba372',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:46:14'),(150,'5bd4ad4c-591a-46dd-a99d-4c9b6927ecc1',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:06'),(151,'8b944ff1-7218-4351-a078-aa6dafb79077',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:08'),(152,'ac8190a2-ef22-41d8-96a8-870ed8294293',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:10'),(153,'03129e77-0086-4f96-a514-7fef75e629b6',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:10'),(154,'b482714c-c966-4a57-9a6e-269b335be07d',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:11'),(155,'13689de3-1cb8-4d49-a206-84109b2455ba',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:11'),(156,'061cc369-276f-45d7-a66d-d9a680524380',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:12'),(157,'255022d8-5f11-4cd0-ab61-b615e648b50c',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:12'),(158,'92b28e2b-ed18-4912-ac2b-92e64a8ea453',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:12'),(159,'e5f3b54e-f635-4297-aa8f-7f8f78f08a6b',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:36'),(160,'f06250d9-8b71-4bc6-a23f-bb5e5ed81940',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:47:58'),(161,'aa693d3d-4321-488e-b5b0-38dde5d5500e',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:03'),(162,'cac23eb0-d60e-42db-98d6-8aebf499aa5f',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:37'),(163,'cad3d1b3-a0b9-41c5-b137-a312a0ada3c1',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:39'),(164,'34de241f-da2d-4550-87d2-485cad59091d',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:51'),(165,'c985d244-509c-4283-a563-eb9243588697',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:52'),(166,'7149c926-2c38-4649-b82d-1e63118157bc',NULL,NULL,'POST','/api/auth/login',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:52'),(167,'6846b9c4-b068-4085-aa2f-f9c7fce3bf59',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:52'),(168,'445f9665-6ab5-466c-9b73-8f4da755ddae',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:53'),(169,'0bcdb589-f668-4ea2-9a8d-ab945375fc8c',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:54'),(170,'ad1e4eb1-b6a2-42b4-a3ce-097cb7d0e4f5',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:54'),(171,'daae508b-d417-4d21-b850-d41e5568cfcb',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:54'),(172,'91846a8d-65df-45e5-a38d-8936bfa0cc95',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:48:55'),(173,'1ff9bab8-e825-43f0-9637-bb2f8ac7c472',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:52:02'),(174,'16af94a4-a38a-44c7-b4d9-221089c8b555',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:52:03'),(175,'9f0c1aae-fae4-4f08-a0c6-71034121b77d',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:52:20'),(176,'6a257ed9-b296-4db3-ae1c-74a3b6d8932e',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','2026-07-07 05:52:21'),(177,'6bc0ff3f-950a-48d7-bad5-848b590ebec8',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:35:03'),(178,'c02ef311-c442-4460-afa9-725a4507e54b',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:35:06'),(179,'4e78065a-965f-418c-b835-3176bc48ca49',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:45:13'),(180,'defd7410-ce17-4e50-8837-674ed615b7c8',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:45:39'),(181,'702a4eb3-1b54-47f4-bf0e-5539f9e6c9ff',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:45:40'),(182,'f9a6d912-40f7-444b-ade9-12d5704ab9c0',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:45:53'),(183,'d724a40e-8b35-4cf4-8524-0fc8d7081be6',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:45:54'),(184,'16ce63e2-83bc-4f14-a049-453b47569b05',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:53:48'),(185,'69a313e0-8924-4034-9f31-3b579d7db290',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:54:05'),(186,'21b9ccd1-af2d-4060-9247-e88321407b06',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:54:07'),(187,'e6adfac4-62d7-4fb7-89ea-d255fedcd407',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:54:07'),(188,'4d8bb773-e96e-43c6-92f5-18462af1c228',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:54:08'),(189,'d738d4cc-5d63-449d-84bf-9a9ac4da138b',NULL,NULL,'POST','/api/auth/two-factor/verify',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:54:09'),(190,'353da961-96ee-489c-af10-b283ff11584e',NULL,NULL,'POST','/api/auth/forgot-password',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:58:31'),(191,'d0fe8a2e-05f0-4351-8922-80f4fb4c9859',NULL,NULL,'POST','/api/auth/reset-password',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 04:59:39'),(192,'42df4052-dfeb-4d07-abea-1ec35add6cd1',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 05:00:02'),(193,'a17871cf-9ced-4141-8f4d-bd8e106943d3',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 05:03:18'),(194,'1d2c5be7-2d3d-4d59-bf96-b902a4d8307f',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:09:17'),(195,'e47caa07-03d1-4dea-aad2-d622f0d60fa4',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:01'),(196,'c70350ad-2a47-46f0-8d23-5e451e5eb6f8',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:02'),(197,'07faec1b-6bc3-4ca3-b51c-04f39a602575',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:06'),(198,'f8e302c3-d12b-48d1-85d3-f6cf44a7d780',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:08'),(199,'d9e5a577-a766-4d6c-a46d-9869a2a56f85',1,'cashier','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:10'),(200,'bc72cd82-ce86-4342-9dee-31d9b8311552',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:20'),(201,'47eb47ca-27af-4e6d-813c-f3749949dc3c',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:22'),(202,'bccd6ff7-c687-444d-a101-1c4f4ba8cc23',1,'delivery','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:34'),(203,'90ff670e-4d51-45ac-8f10-bcd7c1319d9b',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:44'),(204,'e68bbd3e-28b5-421f-9d2f-72aa02d51361',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:10:46'),(205,'44ab18e4-00ad-46a7-91c2-0640ed4436f9',NULL,NULL,'POST','/api/auth/two-factor/verify',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:12:48'),(206,'c062713f-ece6-4ce2-8aa4-b28a3fd3ec50',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:13:57'),(207,'a2f48f96-1459-4251-8a47-65ff090748bc',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:14:06'),(208,'00e2972c-fd9f-4126-9b3a-12abbfc0eb04',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:14:08'),(209,'4331ff7e-3f0e-4ed2-b9dd-8862094ee1d4',NULL,NULL,'POST','/api/auth/two-factor/verify',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:14:35'),(210,'8774e8cb-3d89-45d5-bbf7-2683523b4723',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:14:42'),(211,'939fd783-4310-4534-a026-f781d3a15dd6',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:15:52'),(212,'fb415864-8e66-43e7-93f7-ed46d5de16aa',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:15:54'),(213,'e5991dbc-ef37-41cd-b240-4eee268c030f',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:16:08'),(214,'f09a16cc-fca1-4a76-970f-def1f02b73ba',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:16:08'),(215,'9e1fb7bc-ea24-4b80-b712-6e56e7065129',NULL,NULL,'POST','/api/auth/two-factor/verify',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:16:39'),(216,'b6011dd5-31e1-47c7-a26b-4d966c036f20',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:16:44'),(217,'eac5fe29-baea-4e6f-ab3b-65e904dadd9c',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:16:58'),(218,'d8303201-df67-49a0-aa92-1dd4f89a8881',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:17:01'),(219,'2d28ca3e-4dba-48b9-9411-88f13e917db6',NULL,NULL,'POST','/api/auth/two-factor/verify',422,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 06:17:17'),(232,'9fa38413-5793-44f1-9c63-1392541cb32d',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:02:17'),(233,'87716284-c6d4-4203-876e-b519c9fb96d6',NULL,NULL,'POST','/api/auth/select-role',202,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:02:23'),(234,'35f3e863-433d-4bd2-b8d6-abf5db3b993f',NULL,NULL,'POST','/api/auth/email-code/verify',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:03:02'),(235,'e3edaf4d-f5dc-49ab-89a8-c2fec1f63b7e',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:03:22'),(236,'5f406ec8-f2da-4ceb-87a6-8cb967453f3d',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:03:34'),(237,'9aa902e8-05e9-47cb-8a9b-ee2061202167',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:03:36'),(238,'ec4a8dad-84f7-4a73-9a18-726dbd02fb3e',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:27:26'),(239,'b1dc3b61-bdca-4683-aff4-be54eee20f69',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:27:28'),(240,'38688891-9a7b-4728-8d72-1ae8eb560368',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:44:30'),(241,'46ed504d-29d3-4d78-94cb-47acb6522490',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:38'),(242,'ffb80f26-ac70-45bf-83a3-b3c5e654b526',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:41'),(243,'31e21e92-0b86-4d8f-97a2-ecaf520b6030',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:43'),(244,'26133aeb-9ff1-4ef6-b619-f170a963a2d9',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:46'),(245,'edf66dec-5093-4693-bf61-dcfbc1b3adc4',NULL,NULL,'POST','/api/auth/login',401,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:48'),(246,'33ab9a47-de2e-4237-9689-7d7e8a61e874',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:45:51'),(247,'7ac5b5f3-9988-4e46-985c-432e54afa8ff',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:46:27'),(248,'3357d1aa-e9e3-4286-adcb-e0e7b5d3f1e9',NULL,NULL,'POST','/api/auth/login',429,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:46:31'),(249,'a228beee-b23f-4b8e-a705-a876e5521182',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:48:09'),(250,'719630c4-f06d-4a1f-a1d6-c5a256735af4',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-08 07:48:12'),(251,'9d8b9933-ed1b-4adf-9aa0-f78236d74a28',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 01:40:57'),(252,'7d3604df-105e-4d00-8909-5ca24cb26e2f',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 01:41:00'),(259,'43490613-49e4-4195-9f4f-7a90fcac10c2',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 01:51:31'),(260,'7fc40c40-41bf-4d97-86b4-4e824342c4c9',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 02:10:43'),(261,'e07aa1fb-6228-4c5c-9784-389ad89f1cdf',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 02:10:45'),(262,'73b88bfa-5d18-40d4-a90a-229b3f7aa841',1,'admin','POST','/api/configuracion/logo',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 02:11:01'),(263,'bfe7b334-214e-4929-b427-df57d523a70f',1,'admin','PUT','/api/configuracion/empresa',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 02:11:03'),(264,'e25870f5-49b4-463b-8c15-b87f5962e8b2',1,'admin','POST','/api/auth/logout',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 02:11:08'),(265,'b04b2ef4-ee30-4628-b685-fe7eb2df67e3',NULL,NULL,'POST','/api/auth/login',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 06:00:11'),(266,'b9d7738f-7ecd-48c4-acc3-ac5f7bf68c25',NULL,NULL,'POST','/api/auth/select-role',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 06:00:15'),(267,'4b5c86ab-9a29-4095-9f31-2c1893b320b7',1,'admin','DELETE','/api/configuracion/logo',200,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','2026-07-09 06:01:59');
/*!40000 ALTER TABLE `auditorias_seguridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clientes` (
  `cliente_id` int(11) NOT NULL AUTO_INCREMENT,
  `dni` char(8) DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `celular` char(9) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `ruc` char(11) DEFAULT NULL,
  `direccion_fiscal` varchar(200) DEFAULT NULL,
  `referencias` varchar(250) DEFAULT NULL,
  `latitud` decimal(10,7) DEFAULT NULL,
  `longitud` decimal(10,7) DEFAULT NULL,
  `foto_frontis_url` varchar(255) DEFAULT NULL,
  `ubicacion_actualizada_por` int(10) unsigned DEFAULT NULL,
  `ubicacion_actualizada_en` datetime DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `nombre_empresa` varchar(100) NOT NULL,
  PRIMARY KEY (`cliente_id`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `ruc` (`ruc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras_lote`
--

DROP TABLE IF EXISTS `compras_lote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compras_lote` (
  `compra_lote_id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `proveedor_id` int(11) DEFAULT NULL,
  `codigo_comprobante` varchar(50) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `estado` enum('ABIERTO','CERRADO') NOT NULL DEFAULT 'ABIERTO',
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`compra_lote_id`),
  KEY `fk_clote_usuario` (`usuario_id`),
  KEY `fk_clote_proveedor` (`proveedor_id`),
  CONSTRAINT `fk_clote_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`proveedor_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_clote_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras_lote`
--

LOCK TABLES `compras_lote` WRITE;
/*!40000 ALTER TABLE `compras_lote` DISABLE KEYS */;
/*!40000 ALTER TABLE `compras_lote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras_lote_detalle`
--

DROP TABLE IF EXISTS `compras_lote_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compras_lote_detalle` (
  `compra_lote_detalle_id` int(11) NOT NULL AUTO_INCREMENT,
  `compra_lote_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `presentacion_ingreso` varchar(30) DEFAULT NULL,
  `cantidad_presentacion` decimal(12,2) DEFAULT NULL,
  `factor_conversion` decimal(12,2) DEFAULT NULL,
  `costo_kilo` decimal(10,2) NOT NULL,
  `costo_total_compra` decimal(12,2) DEFAULT NULL,
  `precio_venta` decimal(10,2) NOT NULL,
  PRIMARY KEY (`compra_lote_detalle_id`),
  KEY `fk_cldet_lote` (`compra_lote_id`),
  KEY `fk_cldet_producto` (`producto_id`),
  CONSTRAINT `fk_cldet_lote` FOREIGN KEY (`compra_lote_id`) REFERENCES `compras_lote` (`compra_lote_id`),
  CONSTRAINT `fk_cldet_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras_lote_detalle`
--

LOCK TABLES `compras_lote_detalle` WRITE;
/*!40000 ALTER TABLE `compras_lote_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `compras_lote_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comprobante_series`
--

DROP TABLE IF EXISTS `comprobante_series`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comprobante_series` (
  `serie_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `codigo_tipo_comprobante` varchar(4) NOT NULL,
  `nombre_tipo` varchar(40) NOT NULL,
  `serie` varchar(10) NOT NULL,
  `correlativo_actual` bigint(20) unsigned NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`serie_id`),
  UNIQUE KEY `series_tipo_serie_unique` (`codigo_tipo_comprobante`,`serie`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comprobante_series`
--

LOCK TABLES `comprobante_series` WRITE;
/*!40000 ALTER TABLE `comprobante_series` DISABLE KEYS */;
/*!40000 ALTER TABLE `comprobante_series` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config_parametros`
--

DROP TABLE IF EXISTS `config_parametros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config_parametros` (
  `parametro_id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(60) NOT NULL,
  `valor` varchar(200) NOT NULL,
  `actualizado_por` int(11) NOT NULL,
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`parametro_id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `fk_param_usuario` (`actualizado_por`),
  CONSTRAINT `fk_param_usuario` FOREIGN KEY (`actualizado_por`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config_parametros`
--

LOCK TABLES `config_parametros` WRITE;
/*!40000 ALTER TABLE `config_parametros` DISABLE KEYS */;
/*!40000 ALTER TABLE `config_parametros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_empresa`
--

DROP TABLE IF EXISTS `configuracion_empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `configuracion_empresa` (
  `configuracion_empresa_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_empresa` varchar(180) NOT NULL DEFAULT 'Nombre de la empresa',
  `logo_url` varchar(500) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`configuracion_empresa_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_empresa`
--

LOCK TABLES `configuracion_empresa` WRITE;
/*!40000 ALTER TABLE `configuracion_empresa` DISABLE KEYS */;
INSERT INTO `configuracion_empresa` VALUES (1,'POLLO FRESCO',NULL,'2026-07-09 02:08:18','2026-07-09 06:01:59');
/*!40000 ALTER TABLE `configuracion_empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_sunat`
--

DROP TABLE IF EXISTS `configuracion_sunat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `configuracion_sunat` (
  `configuracion_sunat_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ambiente` varchar(20) NOT NULL DEFAULT 'beta',
  `ruc` varchar(11) NOT NULL,
  `razon_social` varchar(200) NOT NULL,
  `nombre_comercial` varchar(200) DEFAULT NULL,
  `direccion_fiscal` varchar(250) NOT NULL,
  `ubigeo` varchar(6) DEFAULT NULL,
  `departamento` varchar(100) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `distrito` varchar(100) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `usuario_sol` varchar(100) DEFAULT NULL,
  `clave_sol_encriptada` text DEFAULT NULL,
  `certificado_ruta` varchar(255) DEFAULT NULL,
  `certificado_clave_encriptada` text DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 0,
  `actualizado_por` int(11) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`configuracion_sunat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_sunat`
--

LOCK TABLES `configuracion_sunat` WRITE;
/*!40000 ALTER TABLE `configuracion_sunat` DISABLE KEYS */;
/*!40000 ALTER TABLE `configuracion_sunat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entregas_proveedor`
--

DROP TABLE IF EXISTS `entregas_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `entregas_proveedor` (
  `entrega_id` int(11) NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `cantidad_pollos` int(11) NOT NULL,
  `peso_total_kg` decimal(10,2) NOT NULL,
  `merma_kg` decimal(10,2) NOT NULL DEFAULT 0.00,
  `costo_total` decimal(10,2) NOT NULL,
  `tipo` varchar(50) NOT NULL DEFAULT 'POLLO',
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `estado_pago` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  PRIMARY KEY (`entrega_id`),
  KEY `fk_entrega_proveedor` (`proveedor_id`),
  KEY `fk_entrega_usuario` (`usuario_id`),
  CONSTRAINT `fk_entrega_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`proveedor_id`),
  CONSTRAINT `fk_entrega_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entregas_proveedor`
--

LOCK TABLES `entregas_proveedor` WRITE;
/*!40000 ALTER TABLE `entregas_proveedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `entregas_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gasto_auditoria`
--

DROP TABLE IF EXISTS `gasto_auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gasto_auditoria` (
  `auditoria_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) DEFAULT NULL,
  `accion` varchar(40) NOT NULL,
  `entidad` varchar(40) NOT NULL,
  `entidad_id` int(11) DEFAULT NULL,
  `fondo` varchar(30) DEFAULT NULL,
  `descripcion` varchar(250) NOT NULL,
  `datos_antes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_antes`)),
  `datos_despues` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_despues`)),
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`auditoria_id`),
  KEY `idx_auditoria_entidad` (`entidad`,`entidad_id`),
  KEY `idx_auditoria_fondo_fecha` (`fondo`,`creado_en`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gasto_auditoria`
--

LOCK TABLES `gasto_auditoria` WRITE;
/*!40000 ALTER TABLE `gasto_auditoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `gasto_auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gasto_capitales`
--

DROP TABLE IF EXISTS `gasto_capitales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gasto_capitales` (
  `capital_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) unsigned DEFAULT NULL,
  `fondo` varchar(30) NOT NULL,
  `fecha` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `nota` varchar(250) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  `anulado_en` timestamp NULL DEFAULT NULL,
  `anulado_por` bigint(20) unsigned DEFAULT NULL,
  `motivo_anulacion` varchar(250) DEFAULT NULL,
  `creado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`capital_id`),
  KEY `idx_gasto_capital_fondo_fecha` (`fondo`,`fecha`),
  KEY `idx_gasto_capital_estado_fecha` (`estado`,`fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gasto_capitales`
--

LOCK TABLES `gasto_capitales` WRITE;
/*!40000 ALTER TABLE `gasto_capitales` DISABLE KEYS */;
/*!40000 ALTER TABLE `gasto_capitales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gasto_categorias`
--

DROP TABLE IF EXISTS `gasto_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gasto_categorias` (
  `categoria_id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  PRIMARY KEY (`categoria_id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gasto_categorias`
--

LOCK TABLES `gasto_categorias` WRITE;
/*!40000 ALTER TABLE `gasto_categorias` DISABLE KEYS */;
INSERT INTO `gasto_categorias` VALUES (4,'Comida'),(7,'Compras personales'),(2,'Local'),(8,'Otros'),(1,'Personal'),(5,'Ropa'),(3,'Servicios'),(6,'Transporte');
/*!40000 ALTER TABLE `gasto_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gasto_cierres_mensuales`
--

DROP TABLE IF EXISTS `gasto_cierres_mensuales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gasto_cierres_mensuales` (
  `cierre_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `periodo` varchar(7) NOT NULL,
  `fecha_desde` date NOT NULL,
  `fecha_hasta` date NOT NULL,
  `pollo_ventas` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pollo_costos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pollo_ganancia` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pollo_gastos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pollo_saldo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `otros_ventas` decimal(10,2) NOT NULL DEFAULT 0.00,
  `otros_costos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `otros_ganancia` decimal(10,2) NOT NULL DEFAULT 0.00,
  `otros_gastos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `otros_saldo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `observacion` varchar(250) DEFAULT NULL,
  `cerrado_en` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`cierre_id`),
  UNIQUE KEY `uq_gasto_cierre_periodo` (`periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gasto_cierres_mensuales`
--

LOCK TABLES `gasto_cierres_mensuales` WRITE;
/*!40000 ALTER TABLE `gasto_cierres_mensuales` DISABLE KEYS */;
/*!40000 ALTER TABLE `gasto_cierres_mensuales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gastos`
--

DROP TABLE IF EXISTS `gastos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gastos` (
  `gasto_id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `fondo` varchar(30) NOT NULL DEFAULT 'POLLO_GALLINA',
  `fecha` date NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `nota` varchar(250) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  `anulado_en` datetime DEFAULT NULL,
  `anulado_por` int(11) DEFAULT NULL,
  `motivo_anulacion` varchar(250) DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`gasto_id`),
  KEY `fk_gasto_usuario` (`usuario_id`),
  KEY `fk_gasto_categoria` (`categoria_id`),
  CONSTRAINT `fk_gasto_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `gasto_categorias` (`categoria_id`),
  CONSTRAINT `fk_gasto_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gastos`
--

LOCK TABLES `gastos` WRITE;
/*!40000 ALTER TABLE `gastos` DISABLE KEYS */;
/*!40000 ALTER TABLE `gastos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mantenimiento_auditorias`
--

DROP TABLE IF EXISTS `mantenimiento_auditorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mantenimiento_auditorias` (
  `mantenimiento_auditoria_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint(20) unsigned DEFAULT NULL,
  `usuario` varchar(120) DEFAULT NULL,
  `accion` varchar(50) NOT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'completado',
  `detalle` text DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`mantenimiento_auditoria_id`),
  KEY `mantenimiento_auditorias_accion_creado_en_index` (`accion`,`creado_en`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mantenimiento_auditorias`
--

LOCK TABLES `mantenimiento_auditorias` WRITE;
/*!40000 ALTER TABLE `mantenimiento_auditorias` DISABLE KEYS */;
INSERT INTO `mantenimiento_auditorias` VALUES (4,NULL,NULL,'respaldo_automatico','pollo-fresco_manual_20260706_170925_9dfb9e.pfbak','completado','Tipo: manual',NULL,'2026-07-06 22:09:25'),(5,1,'deyvisgova','reiniciar_datos','pollo-fresco_pre-reinicio_20260706_172059_9c1264.pfbak','completado','Administrador conservado: deyvisgova','127.0.0.1','2026-07-06 22:20:59');
/*!40000 ALTER TABLE `mantenimiento_auditorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_06_06_000000_add_huevo_presentations_to_otros_productos',1),(2,'2026_06_07_000000_add_fondos_to_gastos_module',2),(3,'2026_06_07_010000_add_trazabilidad_to_gastos',3),(4,'2026_06_07_020000_create_gasto_cierres_mensuales',4),(5,'2014_10_12_000000_create_users_table',5),(6,'2014_10_12_100000_create_password_reset_tokens_table',5),(7,'2019_08_19_000000_create_failed_jobs_table',5),(8,'2026_06_11_000000_create_facturacion_electronica_base',6),(9,'2026_06_11_010000_backfill_facturacion_electronica',7),(10,'2026_06_12_000000_create_sunat_resumenes_and_credit_notes',8),(11,'2026_06_12_010000_create_sunat_comunicaciones_baja',9),(12,'2026_06_12_020000_link_pedidos_to_ventas',10),(13,'2026_06_14_000000_create_gasto_capitales_table',11),(14,'2026_06_21_000000_add_roles_permitidos_to_usuarios_table',12),(15,'2026_07_05_000000_create_mantenimiento_auditorias_table',13),(16,'2019_12_14_000001_create_personal_access_tokens_table',14),(17,'2024_01_01_000000_add_role_to_users_table',14),(18,'2024_05_01_000001_add_usuario_to_users_table',14),(19,'2026_07_06_000000_create_auditorias_seguridad_table',15),(20,'2026_01_15_000000_create_clientes_table',16),(21,'2026_02_01_000000_add_proveedor_to_compras_lote_table',16),(22,'2026_02_27_000000_add_tipo_to_entregas_proveedor_table',16),(23,'2026_03_04_000000_create_comprobantes_venta_tables',16),(24,'2026_03_09_000000_add_nombre_empresa_to_proveedores_table',16),(25,'2026_03_09_000000_rename_comprobantes_tables_to_ventas_tables',17),(26,'2026_03_10_000000_add_nombre_empresa_to_clientes_table',17),(27,'2026_03_10_010000_add_estado_pago_to_entregas_proveedor_table',17),(28,'2026_03_10_020000_create_pagos_proveedor_table',17),(29,'2026_03_11_000001_add_proveedor_pagado_to_pagos_proveedor_table',17),(30,'2026_03_18_020000_add_pedido_source_to_otros_productos_ventas_diarias_table',17),(31,'2026_06_05_000000_add_tipo_pedido_and_mesa_to_pedidos_table',17),(32,'2026_06_05_010000_add_delivery_location_fields_and_states',17),(33,'2026_06_08_000000_add_costo_total_compra_to_compras_lote_detalle',17),(34,'2026_06_08_010000_create_otros_productos_venta_lotes_consumos',17),(35,'2026_07_06_010000_add_two_factor_to_usuarios_table',18),(36,'2026_07_07_000000_remove_two_factor_fields_from_usuarios_table',19),(37,'2026_07_08_000000_create_configuracion_empresa_table',20);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otros_productos_venta_lotes_consumos`
--

DROP TABLE IF EXISTS `otros_productos_venta_lotes_consumos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `otros_productos_venta_lotes_consumos` (
  `consumo_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `venta_op_diaria_id` bigint(20) unsigned NOT NULL,
  `compra_lote_detalle_id` bigint(20) unsigned NOT NULL,
  `cantidad` decimal(12,4) NOT NULL,
  `costo_unitario` decimal(12,6) NOT NULL,
  `costo_total` decimal(12,2) NOT NULL,
  `creado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`consumo_id`),
  KEY `op_consumos_venta_idx` (`venta_op_diaria_id`),
  KEY `op_consumos_lote_idx` (`compra_lote_detalle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otros_productos_venta_lotes_consumos`
--

LOCK TABLES `otros_productos_venta_lotes_consumos` WRITE;
/*!40000 ALTER TABLE `otros_productos_venta_lotes_consumos` DISABLE KEYS */;
/*!40000 ALTER TABLE `otros_productos_venta_lotes_consumos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otros_productos_ventas_diarias`
--

DROP TABLE IF EXISTS `otros_productos_ventas_diarias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `otros_productos_ventas_diarias` (
  `venta_op_diaria_id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `pedido_id` bigint(20) unsigned DEFAULT NULL,
  `origen` varchar(20) DEFAULT NULL,
  `producto_id` int(11) NOT NULL,
  `compra_lote_detalle_id` int(11) DEFAULT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `presentacion_venta` varchar(30) DEFAULT NULL,
  `cantidad_presentacion` decimal(12,2) DEFAULT NULL,
  `factor_conversion` decimal(12,2) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_huevos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_congelados` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cerrado_en` datetime DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`venta_op_diaria_id`),
  KEY `fk_opvd_usuario` (`usuario_id`),
  KEY `fk_venta_lote_detalle` (`compra_lote_detalle_id`),
  CONSTRAINT `fk_opvd_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`),
  CONSTRAINT `fk_venta_lote_detalle` FOREIGN KEY (`compra_lote_detalle_id`) REFERENCES `compras_lote_detalle` (`compra_lote_detalle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otros_productos_ventas_diarias`
--

LOCK TABLES `otros_productos_ventas_diarias` WRITE;
/*!40000 ALTER TABLE `otros_productos_ventas_diarias` DISABLE KEYS */;
/*!40000 ALTER TABLE `otros_productos_ventas_diarias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagos_proveedor`
--

DROP TABLE IF EXISTS `pagos_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pagos_proveedor` (
  `pago_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `proveedor_id` int(11) DEFAULT NULL,
  `usuario_id` bigint(20) unsigned NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `monto_transferencia` decimal(12,2) NOT NULL DEFAULT 0.00,
  `monto_efectivo` decimal(12,2) NOT NULL DEFAULT 0.00,
  `saldo` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estado` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `fecha_desde` date DEFAULT NULL,
  `fecha_hasta` date DEFAULT NULL,
  `cantidad_entregas` int(10) unsigned NOT NULL DEFAULT 0,
  `proveedor_pagado` varchar(255) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`pago_id`),
  KEY `idx_pagos_estado_creado` (`estado`,`creado_en`),
  KEY `fk_pagos_proveedor_proveedor` (`proveedor_id`),
  CONSTRAINT `fk_pagos_proveedor_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`proveedor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos_proveedor`
--

LOCK TABLES `pagos_proveedor` WRITE;
/*!40000 ALTER TABLE `pagos_proveedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `pagos_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagos_proveedor_detalles`
--

DROP TABLE IF EXISTS `pagos_proveedor_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pagos_proveedor_detalles` (
  `detalle_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pago_id` bigint(20) unsigned NOT NULL,
  `entrega_id` int(11) NOT NULL,
  `monto_entrega` decimal(12,2) NOT NULL,
  `estado_pago_anterior` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `estado_pago_nuevo` varchar(20) NOT NULL DEFAULT 'PAGADO',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`detalle_id`),
  UNIQUE KEY `uk_pago_entrega` (`pago_id`,`entrega_id`),
  KEY `idx_entrega_id` (`entrega_id`),
  CONSTRAINT `fk_ppd_entrega` FOREIGN KEY (`entrega_id`) REFERENCES `entregas_proveedor` (`entrega_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ppd_pago` FOREIGN KEY (`pago_id`) REFERENCES `pagos_proveedor` (`pago_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos_proveedor_detalles`
--

LOCK TABLES `pagos_proveedor_detalles` WRITE;
/*!40000 ALTER TABLE `pagos_proveedor_detalles` DISABLE KEYS */;
/*!40000 ALTER TABLE `pagos_proveedor_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_detalle`
--

DROP TABLE IF EXISTS `pedido_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pedido_detalle` (
  `pedido_detalle_id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL DEFAULT 1.00,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descripcion` varchar(120) NOT NULL,
  `unidad` varchar(11) NOT NULL,
  PRIMARY KEY (`pedido_detalle_id`),
  KEY `fk_pdetalle_pedido` (`pedido_id`),
  CONSTRAINT `fk_pdetalle_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`pedido_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_detalle`
--

LOCK TABLES `pedido_detalle` WRITE;
/*!40000 ALTER TABLE `pedido_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_estados`
--

DROP TABLE IF EXISTS `pedido_estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pedido_estados` (
  `estado_id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  PRIMARY KEY (`estado_id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_estados`
--

LOCK TABLES `pedido_estados` WRITE;
/*!40000 ALTER TABLE `pedido_estados` DISABLE KEYS */;
INSERT INTO `pedido_estados` VALUES (4,'EN_RUTA'),(5,'NO_ENTREGADO');
/*!40000 ALTER TABLE `pedido_estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_pagos`
--

DROP TABLE IF EXISTS `pedido_pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pedido_pagos` (
  `pedido_pago_id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `registrado_por` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT current_timestamp(),
  `estado_pago` enum('COMPLETO','PENDIENTE','PARCIAL') NOT NULL,
  `pago_parcial` decimal(10,2) DEFAULT NULL,
  `vuelto` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`pedido_pago_id`),
  KEY `fk_ppago_pedido` (`pedido_id`),
  KEY `fk_ppago_usuario` (`registrado_por`),
  CONSTRAINT `fk_ppago_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`pedido_id`),
  CONSTRAINT `fk_ppago_usuario` FOREIGN KEY (`registrado_por`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_pagos`
--

LOCK TABLES `pedido_pagos` WRITE;
/*!40000 ALTER TABLE `pedido_pagos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedido_pagos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pedidos` (
  `pedido_id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) NOT NULL,
  `vendedor_usuario_id` int(11) NOT NULL,
  `delivery_usuario_id` int(11) DEFAULT NULL,
  `estado_id` int(11) NOT NULL,
  `tipo_pedido` varchar(20) NOT NULL DEFAULT 'DELIVERY',
  `mesa` varchar(50) DEFAULT NULL,
  `fecha_hora_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_hora_entrega` datetime DEFAULT NULL,
  `motivo_cancelacion` varchar(250) DEFAULT NULL,
  `latitud` decimal(10,7) DEFAULT NULL,
  `longitud` decimal(10,7) DEFAULT NULL,
  `foto_frontis_url` varchar(255) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`pedido_id`),
  KEY `fk_pedido_cliente` (`cliente_id`),
  KEY `fk_pedido_vendedor` (`vendedor_usuario_id`),
  KEY `fk_pedido_delivery` (`delivery_usuario_id`),
  KEY `fk_pedido_estado` (`estado_id`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`cliente_id`),
  CONSTRAINT `fk_pedido_delivery` FOREIGN KEY (`delivery_usuario_id`) REFERENCES `usuarios` (`usuario_id`),
  CONSTRAINT `fk_pedido_estado` FOREIGN KEY (`estado_id`) REFERENCES `pedido_estados` (`estado_id`),
  CONSTRAINT `fk_pedido_vendedor` FOREIGN KEY (`vendedor_usuario_id`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (28,'App\\Models\\User',1,'api-token','db9dca3ea4f012d87e5e4fb9cb9df044c04bac17f5506c55ab44b6b4cf03ac41','[\"role:admin\"]','2026-07-09 06:04:14','2026-07-09 14:00:15','2026-07-09 06:00:15','2026-07-09 06:04:14');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos` (
  `producto_id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `grupo_venta` enum('HUEVOS','CONGELADO','OTROS') NOT NULL DEFAULT 'OTROS',
  PRIMARY KEY (`producto_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores` (
  `proveedor_id` int(11) NOT NULL AUTO_INCREMENT,
  `dni` char(8) DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `ruc` char(11) DEFAULT NULL,
  `nombre_empresa` varchar(100) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` char(9) DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`proveedor_id`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `ruc` (`ruc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `rol_id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`rol_id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ADMINISTRADOR'),(3,'DELIVERY'),(2,'VENDEDOR');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sunat_comunicaciones_baja`
--

DROP TABLE IF EXISTS `sunat_comunicaciones_baja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sunat_comunicaciones_baja` (
  `comunicacion_baja_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comprobante_venta_id` bigint(20) unsigned NOT NULL,
  `fecha_documento` date NOT NULL,
  `fecha_comunicacion` date NOT NULL,
  `correlativo` int(10) unsigned NOT NULL,
  `motivo` varchar(250) NOT NULL,
  `nombre_archivo` varchar(100) NOT NULL,
  `ticket` varchar(100) DEFAULT NULL,
  `estado` varchar(35) NOT NULL DEFAULT 'PENDIENTE',
  `respuesta_codigo` varchar(20) DEFAULT NULL,
  `respuesta_descripcion` text DEFAULT NULL,
  `xml_ruta` varchar(255) DEFAULT NULL,
  `cdr_ruta` varchar(255) DEFAULT NULL,
  `usuario_id` int(10) unsigned DEFAULT NULL,
  `enviado_en` timestamp NULL DEFAULT NULL,
  `consultado_en` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`comunicacion_baja_id`),
  KEY `baja_venta_estado_idx` (`comprobante_venta_id`,`estado`),
  CONSTRAINT `fk_baja_venta` FOREIGN KEY (`comprobante_venta_id`) REFERENCES `ventas` (`comprobante_venta_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sunat_comunicaciones_baja`
--

LOCK TABLES `sunat_comunicaciones_baja` WRITE;
/*!40000 ALTER TABLE `sunat_comunicaciones_baja` DISABLE KEYS */;
/*!40000 ALTER TABLE `sunat_comunicaciones_baja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sunat_resumen_detalles`
--

DROP TABLE IF EXISTS `sunat_resumen_detalles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sunat_resumen_detalles` (
  `resumen_detalle_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `resumen_id` bigint(20) unsigned NOT NULL,
  `comprobante_venta_id` bigint(20) unsigned NOT NULL,
  `estado_item` varchar(2) NOT NULL DEFAULT '1',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`resumen_detalle_id`),
  UNIQUE KEY `resumen_venta_unique` (`resumen_id`,`comprobante_venta_id`),
  KEY `fk_resumen_detalle_venta` (`comprobante_venta_id`),
  CONSTRAINT `fk_resumen_detalle_resumen` FOREIGN KEY (`resumen_id`) REFERENCES `sunat_resumenes_diarios` (`resumen_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_resumen_detalle_venta` FOREIGN KEY (`comprobante_venta_id`) REFERENCES `ventas` (`comprobante_venta_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sunat_resumen_detalles`
--

LOCK TABLES `sunat_resumen_detalles` WRITE;
/*!40000 ALTER TABLE `sunat_resumen_detalles` DISABLE KEYS */;
/*!40000 ALTER TABLE `sunat_resumen_detalles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sunat_resumenes_diarios`
--

DROP TABLE IF EXISTS `sunat_resumenes_diarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sunat_resumenes_diarios` (
  `resumen_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fecha_documentos` date NOT NULL,
  `fecha_resumen` date NOT NULL,
  `correlativo` int(10) unsigned NOT NULL,
  `nombre_archivo` varchar(100) NOT NULL,
  `ticket` varchar(100) DEFAULT NULL,
  `estado` varchar(35) NOT NULL DEFAULT 'PENDIENTE',
  `respuesta_codigo` varchar(20) DEFAULT NULL,
  `respuesta_descripcion` text DEFAULT NULL,
  `xml_ruta` varchar(255) DEFAULT NULL,
  `cdr_ruta` varchar(255) DEFAULT NULL,
  `usuario_id` int(10) unsigned DEFAULT NULL,
  `enviado_en` timestamp NULL DEFAULT NULL,
  `consultado_en` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`resumen_id`),
  UNIQUE KEY `resumen_fecha_correlativo_unique` (`fecha_resumen`,`correlativo`),
  KEY `resumen_fecha_estado_idx` (`fecha_documentos`,`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sunat_resumenes_diarios`
--

LOCK TABLES `sunat_resumenes_diarios` WRITE;
/*!40000 ALTER TABLE `sunat_resumenes_diarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `sunat_resumenes_diarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `usuario` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'cashier',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_usuario_unique` (`usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `usuario_id` int(11) NOT NULL AUTO_INCREMENT,
  `rol_id` int(11) NOT NULL,
  `roles_permitidos` text DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `usuario` varchar(60) NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefono` char(9) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`usuario_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_usuarios_roles` (`rol_id`),
  CONSTRAINT `fk_usuarios_roles` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`rol_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,1,'[1,2,3]','DEYVIS','GOICOCHEA VÁSQUEZ','deyvisgova','deyvisgova@gmail.com','923556352','$2y$12$s155GRjXgIXfmIWZgrItHuHeqcGAzZocLNT8imBO.WnEBdKT0u1dy',1,'2026-03-09 17:29:08','2026-07-08 01:16:39');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta_detalle`
--

DROP TABLE IF EXISTS `venta_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venta_detalle` (
  `comprobante_venta_detalle_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comprobante_venta_id` bigint(20) unsigned NOT NULL,
  `descripcion` varchar(120) NOT NULL,
  `unidad` varchar(10) NOT NULL DEFAULT 'UND',
  `codigo_unidad` varchar(5) NOT NULL DEFAULT 'NIU',
  `tipo_afectacion_igv` varchar(4) NOT NULL DEFAULT '20',
  `cantidad` decimal(12,2) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `valor_unitario` decimal(14,6) NOT NULL DEFAULT 0.000000,
  `valor_venta` decimal(14,2) NOT NULL DEFAULT 0.00,
  `igv` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_impuestos` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_linea` decimal(12,2) NOT NULL,
  PRIMARY KEY (`comprobante_venta_detalle_id`),
  KEY `fk_vdet_venta` (`comprobante_venta_id`),
  CONSTRAINT `fk_vdet_venta` FOREIGN KEY (`comprobante_venta_id`) REFERENCES `ventas` (`comprobante_venta_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta_detalle`
--

LOCK TABLES `venta_detalle` WRITE;
/*!40000 ALTER TABLE `venta_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `venta_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ventas` (
  `comprobante_venta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `pedido_id` bigint(20) unsigned DEFAULT NULL,
  `tipo_comprobante` varchar(20) NOT NULL,
  `codigo_tipo_comprobante` varchar(4) DEFAULT NULL,
  `serie` varchar(10) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `estado_sunat` varchar(30) NOT NULL DEFAULT 'NO_ENVIADO',
  `respuesta_sunat_codigo` varchar(20) DEFAULT NULL,
  `respuesta_sunat_descripcion` text DEFAULT NULL,
  `xml_firmado_ruta` varchar(255) DEFAULT NULL,
  `cdr_ruta` varchar(255) DEFAULT NULL,
  `codigo_hash` varchar(120) DEFAULT NULL,
  `enviado_sunat_en` datetime DEFAULT NULL,
  `fecha_emision` date NOT NULL,
  `moneda` varchar(10) NOT NULL DEFAULT 'PEN',
  `forma_pago` varchar(40) NOT NULL DEFAULT 'Contado',
  `metodo_pago` varchar(30) NOT NULL DEFAULT 'efectivo',
  `cliente_tipo_documento` varchar(10) DEFAULT NULL,
  `cliente_documento` varchar(20) DEFAULT NULL,
  `cliente_nombre` varchar(150) DEFAULT NULL,
  `cliente_direccion` varchar(255) DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `operacion_gravada` decimal(14,2) NOT NULL DEFAULT 0.00,
  `operacion_exonerada` decimal(14,2) NOT NULL DEFAULT 0.00,
  `operacion_inafecta` decimal(14,2) NOT NULL DEFAULT 0.00,
  `igv` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_impuestos` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `monto_recibido` decimal(12,2) DEFAULT NULL,
  `vuelto` decimal(12,2) NOT NULL DEFAULT 0.00,
  `referencia_serie` varchar(10) DEFAULT NULL,
  `referencia_numero` varchar(20) DEFAULT NULL,
  `referencia_motivo` varchar(255) DEFAULT NULL,
  `venta_referencia_id` bigint(20) unsigned DEFAULT NULL,
  `nota_motivo_codigo` varchar(4) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`comprobante_venta_id`),
  UNIQUE KEY `ventas_pedido_unique` (`pedido_id`),
  KEY `idx_ventas_serie_numero` (`serie`,`numero`),
  KEY `idx_ventas_fecha_emision` (`fecha_emision`),
  KEY `fk_venta_usuario` (`usuario_id`),
  CONSTRAINT `fk_venta_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas_pollo_gallina_diarias`
--

DROP TABLE IF EXISTS `ventas_pollo_gallina_diarias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ventas_pollo_gallina_diarias` (
  `venta_pg_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `venta_pollo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `venta_gallina` decimal(10,2) NOT NULL DEFAULT 0.00,
  `observacion` varchar(250) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`venta_pg_id`),
  UNIQUE KEY `uq_ventas_pg_usuario_fecha` (`usuario_id`,`fecha`),
  CONSTRAINT `fk_ventas_pg_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas_pollo_gallina_diarias`
--

LOCK TABLES `ventas_pollo_gallina_diarias` WRITE;
/*!40000 ALTER TABLE `ventas_pollo_gallina_diarias` DISABLE KEYS */;
/*!40000 ALTER TABLE `ventas_pollo_gallina_diarias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'pollo_fresco'
--

--
-- Dumping routines for database 'pollo_fresco'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-08 20:09:25
