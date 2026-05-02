-- ============================================================
--  PortfolioForge — MySQL Database Schema
--  Run this file once to set up your database
--  Command: mysql -u root -p < db.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS portfolioforge;
USE portfolioforge;

-- ── USERS ────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(100)  NOT NULL,
  email         VARCHAR(150)  NOT NULL UNIQUE,
  password_hash VARCHAR(255)  DEFAULT NULL,       -- NULL for OAuth users
  oauth_provider VARCHAR(50)  DEFAULT NULL,        -- 'google' | 'github' | NULL
  oauth_id      VARCHAR(100)  DEFAULT NULL,        -- provider's user ID
  avatar_url    VARCHAR(500)  DEFAULT NULL,
  created_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ── PORTFOLIOS ───────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS portfolios (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT           NOT NULL,
  slug          VARCHAR(100)  NOT NULL UNIQUE,     -- used in public URL  /u/:slug
  theme         VARCHAR(50)   DEFAULT 'ocean',
  bio           TEXT          DEFAULT NULL,
  job_title     VARCHAR(150)  DEFAULT NULL,
  email_public  VARCHAR(150)  DEFAULT NULL,
  experience    TEXT          DEFAULT NULL,
  is_published  TINYINT(1)   DEFAULT 0,
  created_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ── SKILLS ───────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS skills (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  portfolio_id  INT           NOT NULL,
  name          VARCHAR(100)  NOT NULL,
  sort_order    INT           DEFAULT 0,
  FOREIGN KEY (portfolio_id) REFERENCES portfolios(id) ON DELETE CASCADE
);

-- ── PROJECTS ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS projects (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  portfolio_id  INT           NOT NULL,
  title         VARCHAR(200)  NOT NULL,
  description   TEXT          DEFAULT NULL,
  tech_stack    VARCHAR(300)  DEFAULT NULL,        -- comma-separated e.g. "React, Node.js"
  project_url   VARCHAR(500)  DEFAULT NULL,
  sort_order    INT           DEFAULT 0,
  FOREIGN KEY (portfolio_id) REFERENCES portfolios(id) ON DELETE CASCADE
);

-- ── SESSIONS (express-mysql-session) ────────────────────────
CREATE TABLE IF NOT EXISTS sessions (
  session_id    VARCHAR(128)  NOT NULL PRIMARY KEY,
  expires       INT(11)       UNSIGNED NOT NULL,
  data          MEDIUMTEXT,
  created_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ── SAMPLE DATA (optional — remove in production) ────────────
INSERT INTO users (name, email, password_hash) VALUES
  ('Demo User', 'demo@portfolioforge.io', '$2b$10$exampleHashedPasswordHere');

INSERT INTO portfolios (user_id, slug, theme, bio, job_title, email_public, is_published) VALUES
  (1, 'demo', 'ocean', 'Full-stack developer passionate about building great products.', 'Full Stack Developer', 'demo@portfolioforge.io', 1);

INSERT INTO skills (portfolio_id, name, sort_order) VALUES
  (1, 'HTML5', 1),(1, 'CSS3', 2),(1, 'JavaScript', 3),(1, 'Node.js', 4),(1, 'MySQL', 5);

INSERT INTO projects (portfolio_id, title, description, tech_stack, sort_order) VALUES
  (1, 'Portfolio Builder', 'A web app to create professional portfolios without coding.', 'HTML5, CSS3, Node.js, MySQL', 1),
  (1, 'E-Commerce Platform', 'Full-featured online store with cart and payments.', 'React, Node.js, MySQL, AWS', 2);
