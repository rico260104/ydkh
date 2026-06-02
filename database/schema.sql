-- ============================================================
-- Database Schema — Versi Umum
-- All identifiers in English; UI text in Indonesian (in seed)
-- ============================================================

-- ----------------------------------------------------------
-- Foundation general profile (single row)
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS foundation_profile (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name            VARCHAR(200)  NOT NULL,
  tagline         VARCHAR(300)  DEFAULT NULL,
  description     TEXT          DEFAULT NULL,
  founding_story  TEXT          DEFAULT NULL,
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
-- Milestones / founding history timeline
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS milestones (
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
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name    VARCHAR(200)  NOT NULL,
  position     VARCHAR(200)  NOT NULL,
  photo_url    VARCHAR(500)  DEFAULT NULL,
  bio          TEXT          DEFAULT NULL,
  order_index  SMALLINT      NOT NULL DEFAULT 0,
  created_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------
-- Programs / activities
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS programs (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title       VARCHAR(300)  NOT NULL,
  description TEXT          NOT NULL,
  image_url   VARCHAR(500)  DEFAULT NULL,
  created_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------
-- Gallery items
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS gallery_items (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  image_url  VARCHAR(500)  NOT NULL,
  caption    VARCHAR(300)  DEFAULT NULL,
  created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------
-- Contact messages (from contact form)
-- ----------------------------------------------------------
CREATE TABLE IF NOT EXISTS contact_messages (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(200)  NOT NULL,
  email      VARCHAR(150)  NOT NULL,
  message    TEXT          NOT NULL,
  created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
