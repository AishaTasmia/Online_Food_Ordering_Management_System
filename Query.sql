-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema online_food_ordering
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema online_food_ordering
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `online_food_ordering` DEFAULT CHARACTER SET utf8mb4;
USE `online_food_ordering` ;

-- -----------------------------------------------------
-- Table `online_food_ordering`.`customers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`customers` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `full_name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(20) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`restaurants`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`restaurants` (
  `restaurant_id` INT NOT NULL AUTO_INCREMENT,
  `restaurant_name` VARCHAR(100) NOT NULL,
  `address` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(20) NULL,
  `status` VARCHAR(20) NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`restaurant_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`categories`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`categories` (
  `category_id` INT NOT NULL AUTO_INCREMENT,
  `category_name` VARCHAR(80) NOT NULL,
  `description` VARCHAR(255) NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE INDEX `categoriescol_UNIQUE` (`category_name` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`menu_items`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`menu_items` (
  `item_id` INT NOT NULL AUTO_INCREMENT,
  `restaurant_id` INT NOT NULL,
  `category_id` INT NOT NULL,
  `item_name` VARCHAR(100) NOT NULL,
  `description` VARCHAR(255) NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `availability` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`item_id`),
  INDEX `restaurant_id_idx` (`restaurant_id` ASC) VISIBLE,
  INDEX `category_id_idx` (`category_id` ASC) VISIBLE,
  CONSTRAINT `fk_menu_restaurant`
    FOREIGN KEY (`restaurant_id`)
    REFERENCES `online_food_ordering`.`restaurants` (`restaurant_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT,
  CONSTRAINT `fk_menu_category`
    FOREIGN KEY (`category_id`)
    REFERENCES `online_food_ordering`.`categories` (`category_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`orders` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NOT NULL,
  `restaurant_id` INT NOT NULL,
  `order_date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` DECIMAL(10,2) NOT NULL,
  `order_status` VARCHAR(30) NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`order_id`),
  INDEX `restaurant_id_idx` (`restaurant_id` ASC) VISIBLE,
  CONSTRAINT `fk_orders_customer`
    FOREIGN KEY (`customer_id`)
    REFERENCES `online_food_ordering`.`customers` (`customer_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT,
  CONSTRAINT `fk_orders_restaurant`
    FOREIGN KEY (`restaurant_id`)
    REFERENCES `online_food_ordering`.`restaurants` (`restaurant_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`order_items`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`order_items` (
  `order_item_id` INT NOT NULL AUTO_INCREMENT,
  `order_id` INT NOT NULL,
  `item_id` INT NOT NULL,
  `quantity` INT NOT NULL,
  `unit_price` DECIMAL(10,2) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  INDEX `order_id_idx` (`order_id` ASC) VISIBLE,
  INDEX `item_id_idx` (`item_id` ASC) VISIBLE,
  CONSTRAINT `fk_orderitems_order`
    FOREIGN KEY (`order_id`)
    REFERENCES `online_food_ordering`.`orders` (`order_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT,
  CONSTRAINT `fk_orderitems_menu`
    FOREIGN KEY (`item_id`)
    REFERENCES `online_food_ordering`.`menu_items` (`item_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`payments`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`payments` (
  `payment_id` INT NOT NULL AUTO_INCREMENT,
  `order_id` INT NOT NULL,
  `payment_method` VARCHAR(30) NOT NULL,
  `payment_amount` DECIMAL(10,2) NOT NULL,
  `payment_status` VARCHAR(30) NOT NULL DEFAULT 'Pending',
  `payment_date` DATETIME NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE INDEX `order_id_UNIQUE` (`order_id` ASC) VISIBLE,
  CONSTRAINT `fk_payments_order`
    FOREIGN KEY (`order_id`)
    REFERENCES `online_food_ordering`.`orders` (`order_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`delivery_staff`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`delivery_staff` (
  `staff_id` INT NOT NULL AUTO_INCREMENT,
  `full_name` VARCHAR(100) NOT NULL,
  `phone` VARCHAR(20) NOT NULL,
  `availability` VARCHAR(20) NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`staff_id`),
  UNIQUE INDEX `phone_UNIQUE` (`phone` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `online_food_ordering`.`deliveries`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `online_food_ordering`.`deliveries` (
  `delivery_id` INT NOT NULL AUTO_INCREMENT,
  `order_id` INT NOT NULL,
  `staff_id` INT NULL,
  `delivery_address` VARCHAR(255) NOT NULL,
  `delivery_status` VARCHAR(30) NOT NULL DEFAULT 'Assigned',
  `delivery_date` DATETIME NULL,
  PRIMARY KEY (`delivery_id`),
  UNIQUE INDEX `order_id_UNIQUE` (`order_id` ASC) VISIBLE,
  INDEX `staff_id_idx` (`staff_id` ASC) VISIBLE,
  CONSTRAINT `fk_deliveries_order`
    FOREIGN KEY (`order_id`)
    REFERENCES `online_food_ordering`.`orders` (`order_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT,
  CONSTRAINT `fk_deliveries_staff`
    FOREIGN KEY (`staff_id`)
    REFERENCES `online_food_ordering`.`delivery_staff` (`staff_id`)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
