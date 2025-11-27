-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
-- -----------------------------------------------------
-- Schema world
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema world
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `world` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Viewers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Viewers` (
  `Viewer ID` INT NOT NULL,
  `Gender` VARCHAR(45) NOT NULL,
  `Reviews` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Viewer ID`),
  UNIQUE INDEX `Viewer ID_UNIQUE` (`Viewer ID` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Location`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Location` (
  `Location ID` INT NOT NULL,
  `State Name` VARCHAR(45) NOT NULL,
  `City Name` VARCHAR(45) NOT NULL,
  `Pincode` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Location ID`),
  UNIQUE INDEX `State ID_UNIQUE` (`Location ID` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Discounts via cards`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Discounts via cards` (
  `Card ID` INT NOT NULL,
  `Card Name` VARCHAR(45) NOT NULL,
  `Bank Name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Card ID`),
  UNIQUE INDEX `Card ID_UNIQUE` (`Card ID` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Languages`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Languages` (
  `Language ID` INT NOT NULL,
  `Language Name` VARCHAR(45) NOT NULL,
  `Region` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Language ID`),
  UNIQUE INDEX `Language ID_UNIQUE` (`Language ID` ASC) VISIBLE,
  UNIQUE INDEX `Language Name_UNIQUE` (`Language Name` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Partners`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Partners` (
  `Partner ID` INT NOT NULL,
  `Partner Name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Partner ID`),
  UNIQUE INDEX `Partner ID_UNIQUE` (`Partner ID` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `world`.`Prices`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `world`.`Prices` (
  `Prices ID` VARCHAR(45) NOT NULL DEFAULT 'F',
  `Gold` VARCHAR(45) NOT NULL DEFAULT '0.0',
  `Silver` VARCHAR(45) NOT NULL,
  `Platinum` VARCHAR(45) NOT NULL,
  `Viewers_Viewer ID` INT NOT NULL,
  UNIQUE INDEX `Price ID_UNIQUE` (`Prices ID` ASC) VISIBLE,
  PRIMARY KEY (`Prices ID`),
  INDEX `fk_Prices_Viewers1_idx` (`Viewers_Viewer ID` ASC) VISIBLE,
  CONSTRAINT `fk_Prices_Viewers1`
    FOREIGN KEY (`Viewers_Viewer ID`)
    REFERENCES `mydb`.`Viewers` (`Viewer ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `world`.`Shows`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `world`.`Shows` (
  `Show ID` INT NOT NULL,
  `Name` VARCHAR(45) NOT NULL DEFAULT '',
  `Price` VARCHAR(45) NOT NULL DEFAULT '',
  `Location` VARCHAR(45) NOT NULL DEFAULT '',
  `Cities_City ID` CHAR(26) NOT NULL,
  `Prices_Price ID` VARCHAR(45) NOT NULL,
  `Partner ID` VARCHAR(45) NULL,
  `Partners_Partner ID` INT NOT NULL,
  PRIMARY KEY (`Show ID`, `Name`, `Partners_Partner ID`),
  UNIQUE INDEX `Movies_UNIQUE` (`Show ID` ASC) VISIBLE,
  INDEX `fk_Shows_Prices1_idx` (`Prices_Price ID` ASC) VISIBLE,
  INDEX `fk_Shows_Partners1_idx` (`Partners_Partner ID` ASC) VISIBLE,
  CONSTRAINT `fk_Shows_Prices1`
    FOREIGN KEY (`Prices_Price ID`)
    REFERENCES `world`.`Prices` (`Prices ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Shows_Partners1`
    FOREIGN KEY (`Partners_Partner ID`)
    REFERENCES `mydb`.`Partners` (`Partner ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
AUTO_INCREMENT = 4080
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mydb`.`Languages_has_Shows`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Languages_has_Shows` (
  `Languages_Language ID` INT NOT NULL,
  `Shows_Show ID` INT NOT NULL,
  PRIMARY KEY (`Languages_Language ID`, `Shows_Show ID`),
  INDEX `fk_Languages_has_Shows_Shows1_idx` (`Shows_Show ID` ASC) VISIBLE,
  INDEX `fk_Languages_has_Shows_Languages_idx` (`Languages_Language ID` ASC) VISIBLE,
  CONSTRAINT `fk_Languages_has_Shows_Languages`
    FOREIGN KEY (`Languages_Language ID`)
    REFERENCES `mydb`.`Languages` (`Language ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Languages_has_Shows_Shows1`
    FOREIGN KEY (`Shows_Show ID`)
    REFERENCES `world`.`Shows` (`Show ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Payment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Payment` (
  `Payment ID` INT NOT NULL,
  `Mode of Payment` VARCHAR(45) NOT NULL,
  `Amount` VARCHAR(45) NOT NULL,
  `Status` VARCHAR(45) NOT NULL,
  `Discounts via cards_Card ID` INT NOT NULL,
  PRIMARY KEY (`Payment ID`),
  UNIQUE INDEX `Payment ID_UNIQUE` (`Payment ID` ASC) VISIBLE,
  INDEX `fk_Payment_Discounts via cards1_idx` (`Discounts via cards_Card ID` ASC) VISIBLE,
  CONSTRAINT `fk_Payment_Discounts via cards1`
    FOREIGN KEY (`Discounts via cards_Card ID`)
    REFERENCES `mydb`.`Discounts via cards` (`Card ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;

USE `world` ;

-- -----------------------------------------------------
-- Table `world`.`Shows_has_Location`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `world`.`Shows_has_Location` (
  `Shows_Show ID` INT NOT NULL,
  `Location_Location ID` INT NOT NULL,
  PRIMARY KEY (`Shows_Show ID`, `Location_Location ID`),
  INDEX `fk_Shows_has_Location_Location1_idx` (`Location_Location ID` ASC) VISIBLE,
  INDEX `fk_Shows_has_Location_Shows1_idx` (`Shows_Show ID` ASC) VISIBLE,
  CONSTRAINT `fk_Shows_has_Location_Shows1`
    FOREIGN KEY (`Shows_Show ID`)
    REFERENCES `world`.`Shows` (`Show ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Shows_has_Location_Location1`
    FOREIGN KEY (`Location_Location ID`)
    REFERENCES `mydb`.`Location` (`Location ID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
