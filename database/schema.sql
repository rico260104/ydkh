-- ============================================================
-- Database Schema — Yayasan Dhamar Kahuripan Haqqullah
-- All identifiers in English; UI text (seed) in Indonesian
-- ============================================================

CREATE DATABASE IF NOT EXISTS ydkh_umum CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ydkh_umum;

-- ----------------------------------------------------------
-- Foundation general profile (single row)
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS foundation_profile (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name            VARCHAR(200)  NOT NULL,
  tagline         VARCHAR(300)  DEFAULT NULL,
  description     TEXT          DEFAULT NULL,
  vision          TEXT          DEFAULT NULL,
  mission         TEXT          DEFAULT NULL,
  email           VARCHAR(150)  DEFAULT NULL,
  phone           VARCHAR(30)   DEFAULT NULL,
  address         TEXT          DEFAULT NULL,
  maps_embed_url  TEXT          DEFAULT NULL,
  created_at      TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------
-- Founding history / timeline entries
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS history (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  year        YEAR          NOT NULL,
  title       VARCHAR(300)  NOT NULL,
  description TEXT          NOT NULL,
  created_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------
-- Board members / organizational structure
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS board_members (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name           VARCHAR(200)  NOT NULL,
  position       VARCHAR(200)  NOT NULL,
  photo_url      VARCHAR(500)  DEFAULT NULL,
  bio            TEXT          DEFAULT NULL,
  display_order  SMALLINT      NOT NULL DEFAULT 0,
  created_at     TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at     TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
