-- ============================================================
-- APAAS: Agricultural Problem Analysis and Advisory System
-- Database schema for MySQL Server 8.0
-- ============================================================

CREATE DATABASE IF NOT EXISTS apaas
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE apaas;

SET NAMES utf8mb4;

-- A. USERS AND FARM MANAGEMENT
CREATE TABLE IF NOT EXISTS users (
  user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  phone VARCHAR(30) NULL,
  password_hash VARCHAR(255) NOT NULL,
  account_status ENUM('ACTIVE','INACTIVE','SUSPENDED') NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS roles (
  role_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  role_name VARCHAR(50) NOT NULL UNIQUE,
  description VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS user_roles (
  user_id BIGINT UNSIGNED NOT NULL,
  role_id BIGINT UNSIGNED NOT NULL,
  assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, role_id),
  CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS farms (
  farm_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  farm_name VARCHAR(150) NOT NULL,
  location VARCHAR(255) NOT NULL,
  total_area DECIMAL(10,2) NULL,
  area_unit VARCHAR(20) NOT NULL DEFAULT 'hectare',
  owner_user_id BIGINT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_farms_owner FOREIGN KEY (owner_user_id) REFERENCES users(user_id) ON DELETE RESTRICT,
  CONSTRAINT chk_farm_area CHECK (total_area IS NULL OR total_area > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS farm_members (
  farm_id BIGINT UNSIGNED NOT NULL,
  user_id BIGINT UNSIGNED NOT NULL,
  member_role ENUM('OWNER','MANAGER','WORKER','ADVISOR') NOT NULL DEFAULT 'WORKER',
  joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (farm_id, user_id),
  CONSTRAINT fk_farm_members_farm FOREIGN KEY (farm_id) REFERENCES farms(farm_id) ON DELETE CASCADE,
  CONSTRAINT fk_farm_members_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS fields (
  field_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  farm_id BIGINT UNSIGNED NOT NULL,
  field_name VARCHAR(120) NOT NULL,
  area DECIMAL(10,2) NULL,
  area_unit VARCHAR(20) NOT NULL DEFAULT 'hectare',
  soil_type VARCHAR(80) NULL,
  location_description VARCHAR(255) NULL,
  UNIQUE KEY uq_field_farm_name (farm_id, field_name),
  CONSTRAINT fk_fields_farm FOREIGN KEY (farm_id) REFERENCES farms(farm_id) ON DELETE CASCADE,
  CONSTRAINT chk_field_area CHECK (area IS NULL OR area > 0)
) ENGINE=InnoDB;

-- B. AGRICULTURAL INFORMATION
CREATE TABLE IF NOT EXISTS crops (
  crop_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  crop_name VARCHAR(100) NOT NULL UNIQUE,
  scientific_name VARCHAR(150) NULL,
  category VARCHAR(80) NULL,
  description TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS crop_varieties (
  variety_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  crop_id BIGINT UNSIGNED NOT NULL,
  variety_name VARCHAR(120) NOT NULL,
  description TEXT NULL,
  UNIQUE KEY uq_variety_crop_name (crop_id, variety_name),
  UNIQUE KEY uq_variety_crop_pair (variety_id, crop_id),
  CONSTRAINT fk_varieties_crop FOREIGN KEY (crop_id) REFERENCES crops(crop_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS planting_cycles (
  planting_cycle_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  field_id BIGINT UNSIGNED NOT NULL,
  crop_id BIGINT UNSIGNED NOT NULL,
  variety_id BIGINT UNSIGNED NULL,
  planting_date DATE NOT NULL,
  expected_harvest_date DATE NULL,
  actual_harvest_date DATE NULL,
  cycle_status ENUM('PLANNED','ACTIVE','HARVESTED','CANCELLED') NOT NULL DEFAULT 'ACTIVE',
  CONSTRAINT fk_cycles_field FOREIGN KEY (field_id) REFERENCES fields(field_id) ON DELETE RESTRICT,
  CONSTRAINT fk_cycles_crop FOREIGN KEY (crop_id) REFERENCES crops(crop_id) ON DELETE RESTRICT,
  CONSTRAINT fk_cycles_variety_crop FOREIGN KEY (variety_id, crop_id)
    REFERENCES crop_varieties(variety_id, crop_id) ON DELETE RESTRICT,
  CONSTRAINT chk_cycle_dates CHECK (expected_harvest_date IS NULL OR expected_harvest_date >= planting_date)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS symptoms (
  symptom_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  symptom_name VARCHAR(120) NOT NULL UNIQUE,
  description TEXT NULL,
  affected_plant_part VARCHAR(80) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS problem_categories (
  category_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS agricultural_problems (
  problem_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id BIGINT UNSIGNED NOT NULL,
  problem_name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT NOT NULL,
  severity ENUM('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL DEFAULT 'MEDIUM',
  CONSTRAINT fk_problems_category FOREIGN KEY (category_id) REFERENCES problem_categories(category_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS crop_problems (
  crop_id BIGINT UNSIGNED NOT NULL,
  problem_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (crop_id, problem_id),
  CONSTRAINT fk_crop_problems_crop FOREIGN KEY (crop_id) REFERENCES crops(crop_id) ON DELETE CASCADE,
  CONSTRAINT fk_crop_problems_problem FOREIGN KEY (problem_id) REFERENCES agricultural_problems(problem_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS problem_symptoms (
  problem_id BIGINT UNSIGNED NOT NULL,
  symptom_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (problem_id, symptom_id),
  CONSTRAINT fk_problem_symptoms_problem FOREIGN KEY (problem_id) REFERENCES agricultural_problems(problem_id) ON DELETE CASCADE,
  CONSTRAINT fk_problem_symptoms_symptom FOREIGN KEY (symptom_id) REFERENCES symptoms(symptom_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- C. OBSERVATIONS AND MEASUREMENTS
CREATE TABLE IF NOT EXISTS observations (
  observation_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  planting_cycle_id BIGINT UNSIGNED NOT NULL,
  recorded_by BIGINT UNSIGNED NOT NULL,
  observation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  growth_stage VARCHAR(80) NULL,
  growth_condition ENUM('POOR','SLOW','NORMAL','GOOD') NULL,
  notes TEXT NULL,
  CONSTRAINT fk_observations_cycle FOREIGN KEY (planting_cycle_id) REFERENCES planting_cycles(planting_cycle_id) ON DELETE RESTRICT,
  CONSTRAINT fk_observations_user FOREIGN KEY (recorded_by) REFERENCES users(user_id) ON DELETE RESTRICT,
  INDEX idx_observations_cycle_date (planting_cycle_id, observation_date)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS observation_symptoms (
  observation_id BIGINT UNSIGNED NOT NULL,
  symptom_id BIGINT UNSIGNED NOT NULL,
  severity ENUM('MILD','MODERATE','SEVERE') NOT NULL DEFAULT 'MODERATE',
  PRIMARY KEY (observation_id, symptom_id),
  CONSTRAINT fk_obs_symptoms_observation FOREIGN KEY (observation_id) REFERENCES observations(observation_id) ON DELETE CASCADE,
  CONSTRAINT fk_obs_symptoms_symptom FOREIGN KEY (symptom_id) REFERENCES symptoms(symptom_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS measurement_types (
  measurement_type_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  measurement_name VARCHAR(100) NOT NULL UNIQUE,
  standard_unit VARCHAR(30) NOT NULL,
  description VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS environmental_measurements (
  environmental_measurement_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  observation_id BIGINT UNSIGNED NOT NULL,
  measurement_type_id BIGINT UNSIGNED NOT NULL,
  measurement_value DECIMAL(12,3) NOT NULL,
  unit VARCHAR(30) NOT NULL,
  measured_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_env_measurement_observation FOREIGN KEY (observation_id) REFERENCES observations(observation_id) ON DELETE CASCADE,
  CONSTRAINT fk_env_measurement_type FOREIGN KEY (measurement_type_id) REFERENCES measurement_types(measurement_type_id) ON DELETE RESTRICT,
  INDEX idx_env_observation_type (observation_id, measurement_type_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS soil_samples (
  soil_sample_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  field_id BIGINT UNSIGNED NOT NULL,
  collected_by BIGINT UNSIGNED NOT NULL,
  collection_date DATE NOT NULL,
  soil_ph DECIMAL(4,2) NULL,
  notes TEXT NULL,
  CONSTRAINT fk_soil_samples_field FOREIGN KEY (field_id) REFERENCES fields(field_id) ON DELETE RESTRICT,
  CONSTRAINT fk_soil_samples_user FOREIGN KEY (collected_by) REFERENCES users(user_id) ON DELETE RESTRICT,
  CONSTRAINT chk_soil_ph CHECK (soil_ph IS NULL OR (soil_ph >= 0 AND soil_ph <= 14))
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS soil_sample_measurements (
  soil_measurement_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  soil_sample_id BIGINT UNSIGNED NOT NULL,
  measurement_type_id BIGINT UNSIGNED NOT NULL,
  measurement_value DECIMAL(12,3) NOT NULL,
  unit VARCHAR(30) NOT NULL,
  CONSTRAINT fk_soil_measurement_sample FOREIGN KEY (soil_sample_id) REFERENCES soil_samples(soil_sample_id) ON DELETE CASCADE,
  CONSTRAINT fk_soil_measurement_type FOREIGN KEY (measurement_type_id) REFERENCES measurement_types(measurement_type_id) ON DELETE RESTRICT,
  UNIQUE KEY uq_soil_sample_measurement (soil_sample_id, measurement_type_id)
) ENGINE=InnoDB;
