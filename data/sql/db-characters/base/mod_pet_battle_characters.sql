-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.4.10 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.20.0.7320
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando estructura para tabla acore_characters.bp_pet_bestiary
CREATE TABLE IF NOT EXISTS `bp_pet_bestiary` (
  `account_id` int unsigned NOT NULL,
  `item_entry` int unsigned NOT NULL,
  PRIMARY KEY (`account_id`,`item_entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando estructura para tabla acore_characters.bp_pet_info
CREATE TABLE IF NOT EXISTS `bp_pet_info` (
  `guid_jugador` int unsigned NOT NULL,
  `spell_id` int unsigned NOT NULL,
  `item_entry` int unsigned NOT NULL DEFAULT '0',
  `mascotaID` int unsigned NOT NULL DEFAULT '0',
  `vida` int NOT NULL DEFAULT '0',
  `tipo` int NOT NULL DEFAULT '0',
  `cant_daño_1` int NOT NULL DEFAULT '0',
  `cant_daño_2` int NOT NULL DEFAULT '0',
  `cant_daño_3` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`guid_jugador`,`spell_id`),
  KEY `idx_spell_id` (`spell_id`),
  KEY `idx_item_entry` (`item_entry`),
  KEY `idx_mascotaID` (`mascotaID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando estructura para tabla acore_characters.bp_pet_player_score
CREATE TABLE IF NOT EXISTS `bp_pet_player_score` (
  `guid` bigint unsigned NOT NULL,
  `victory` int unsigned NOT NULL DEFAULT '0',
  `lose` int unsigned NOT NULL DEFAULT '0',
  `rendiciones` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- Volcando estructura para tabla acore_characters.bp_pet_team
CREATE TABLE IF NOT EXISTS `bp_pet_team` (
  `guid` int unsigned NOT NULL,
  `slot1_creature_entry` int unsigned NOT NULL DEFAULT '0',
  `slot2_creature_entry` int unsigned NOT NULL DEFAULT '0',
  `slot3_creature_entry` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
