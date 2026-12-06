-- Schema from the midterm submission, under a separate demo database name.
CREATE DATABASE IF NOT EXISTS gut_precision_medicine_demo
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gut_precision_medicine_demo;

CREATE TABLE participants (
  participant_id VARCHAR(30) PRIMARY KEY,
  diagnosis VARCHAR(60) NOT NULL,
  cohort ENUM('Healthy','IBD') NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE samples (
  sample_id BIGINT PRIMARY KEY,
  external_id VARCHAR(30) NOT NULL UNIQUE,
  participant_id VARCHAR(30) NOT NULL,
  week_num INT NOT NULL,
  diagnosis VARCHAR(60) NOT NULL,
  fecalcal DECIMAL(14,5) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_samples_participant FOREIGN KEY (participant_id)
    REFERENCES participants(participant_id)
    ON DELETE CASCADE,
  INDEX idx_samples_participant_week (participant_id, week_num),
  INDEX idx_samples_diagnosis (diagnosis)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE taxa (
  taxa_id INT PRIMARY KEY,
  taxa_name VARCHAR(191) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE sample_taxa_abundance (
  sample_id BIGINT NOT NULL,
  taxa_id INT NOT NULL,
  abundance DECIMAL(18,10) NOT NULL,
  PRIMARY KEY (sample_id, taxa_id),
  CONSTRAINT fk_sta_sample FOREIGN KEY (sample_id)
    REFERENCES samples(sample_id)
    ON DELETE CASCADE,
  CONSTRAINT fk_sta_taxa FOREIGN KEY (taxa_id)
    REFERENCES taxa(taxa_id)
    ON DELETE CASCADE,
  INDEX idx_sta_taxa (taxa_id),
  INDEX idx_sta_abundance (abundance)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE key_species (
  taxa_name VARCHAR(191) PRIMARY KEY,
  display_name VARCHAR(255) NOT NULL,
  display_order INT NOT NULL,
  CONSTRAINT fk_key_species_taxa_name FOREIGN KEY (taxa_name)
    REFERENCES taxa(taxa_name)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
