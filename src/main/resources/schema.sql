CREATE TABLE IF NOT EXISTS category (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  code VARCHAR(50) NOT NULL,
  sort_order INT NOT NULL DEFAULT 0,
  enabled TINYINT NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  UNIQUE KEY uk_category_code (code)
);

CREATE TABLE IF NOT EXISTS source (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  website VARCHAR(255),
  api_provider VARCHAR(50),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS news_article (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  category_id BIGINT NOT NULL,
  source_id BIGINT,
  external_id VARCHAR(100),
  title VARCHAR(200) NOT NULL,
  summary VARCHAR(500),
  author VARCHAR(100),
  thumbnail_url VARCHAR(500),
  content CLOB,
  publish_time DATETIME,
  last_update_time DATETIME NOT NULL,
  read_count INT NOT NULL DEFAULT 0,
  is_video TINYINT NOT NULL DEFAULT 0,
  status TINYINT NOT NULL DEFAULT 1,
  deleted TINYINT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  CONSTRAINT fk_article_category FOREIGN KEY (category_id) REFERENCES category(id),
  CONSTRAINT fk_article_source FOREIGN KEY (source_id) REFERENCES source(id)
);

CREATE INDEX IF NOT EXISTS idx_article_category_time ON news_article (category_id, last_update_time);
CREATE INDEX IF NOT EXISTS idx_article_title ON news_article (title);
CREATE INDEX IF NOT EXISTS idx_article_publish_time ON news_article (publish_time);
CREATE INDEX IF NOT EXISTS idx_article_read_count ON news_article (read_count);

CREATE TABLE IF NOT EXISTS news_image (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  article_id BIGINT NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  caption VARCHAR(200),
  sort_order INT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_image_article FOREIGN KEY (article_id) REFERENCES news_article(id)
);

CREATE TABLE IF NOT EXISTS video_news (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  article_id BIGINT,
  title VARCHAR(200) NOT NULL,
  cover_url VARCHAR(500),
  video_url VARCHAR(500) NOT NULL,
  duration_seconds INT,
  source_name VARCHAR(100),
  publish_time DATETIME,
  play_count INT NOT NULL DEFAULT 0,
  status TINYINT NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  CONSTRAINT fk_video_article FOREIGN KEY (article_id) REFERENCES news_article(id)
);

CREATE INDEX IF NOT EXISTS idx_video_publish_time ON video_news (publish_time);

CREATE TABLE IF NOT EXISTS app_user (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL,
  nickname VARCHAR(50),
  avatar_url VARCHAR(500),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  UNIQUE KEY uk_user_username (username)
);

CREATE TABLE IF NOT EXISTS favorite (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  article_id BIGINT NOT NULL,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_favorite_user FOREIGN KEY (user_id) REFERENCES app_user(id),
  CONSTRAINT fk_favorite_article FOREIGN KEY (article_id) REFERENCES news_article(id),
  UNIQUE KEY uk_favorite_user_article (user_id, article_id)
);

CREATE INDEX IF NOT EXISTS idx_favorite_user ON favorite (user_id, created_at);

CREATE TABLE IF NOT EXISTS reading_record (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT,
  article_id BIGINT NOT NULL,
  client_ip VARCHAR(50),
  user_agent VARCHAR(500),
  read_time DATETIME NOT NULL,
  CONSTRAINT fk_reading_user FOREIGN KEY (user_id) REFERENCES app_user(id),
  CONSTRAINT fk_reading_article FOREIGN KEY (article_id) REFERENCES news_article(id)
);

CREATE INDEX IF NOT EXISTS idx_reading_article ON reading_record (article_id, read_time);

CREATE TABLE IF NOT EXISTS api_fetch_log (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  provider VARCHAR(50) NOT NULL,
  request_url VARCHAR(1000) NOT NULL,
  request_params CLOB,
  success TINYINT NOT NULL,
  status_code VARCHAR(30),
  message VARCHAR(500),
  cost_ms INT,
  created_at DATETIME NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_api_fetch_provider ON api_fetch_log (provider, created_at);

CREATE TABLE IF NOT EXISTS system_config (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  config_key VARCHAR(100) NOT NULL,
  config_value VARCHAR(1000),
  description VARCHAR(255),
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  UNIQUE KEY uk_config_key (config_key)
);

CREATE OR REPLACE VIEW v_news_list AS
SELECT
  a.id,
  a.title,
  a.summary,
  a.thumbnail_url,
  a.read_count,
  a.last_update_time,
  c.name AS category_name,
  c.code AS category_code,
  s.name AS source_name
FROM news_article a
JOIN category c ON a.category_id = c.id
LEFT JOIN source s ON a.source_id = s.id
WHERE a.status = 1 AND a.deleted = 0;

CREATE OR REPLACE VIEW v_news_detail AS
SELECT
  a.id,
  a.title,
  a.summary,
  a.author,
  a.thumbnail_url,
  a.content,
  a.publish_time,
  a.last_update_time,
  a.read_count,
  c.name AS category_name,
  s.name AS source_name
FROM news_article a
JOIN category c ON a.category_id = c.id
LEFT JOIN source s ON a.source_id = s.id
WHERE a.status = 1 AND a.deleted = 0;

CREATE OR REPLACE VIEW v_video_list AS
SELECT
  v.id,
  v.article_id,
  v.title,
  v.cover_url,
  v.video_url,
  v.duration_seconds,
  v.source_name,
  v.publish_time,
  v.play_count
FROM video_news v
WHERE v.status = 1;

CREATE OR REPLACE VIEW v_hot_news AS
SELECT
  a.id,
  a.title,
  a.thumbnail_url,
  a.read_count,
  a.last_update_time,
  c.name AS category_name
FROM news_article a
JOIN category c ON a.category_id = c.id
WHERE a.status = 1 AND a.deleted = 0 AND a.read_count >= 1000;

CREATE OR REPLACE VIEW v_user_favorites AS
SELECT
  f.id AS favorite_id,
  f.user_id,
  u.username,
  f.article_id,
  a.title,
  a.thumbnail_url,
  a.last_update_time,
  f.created_at AS favorite_time
FROM favorite f
JOIN app_user u ON f.user_id = u.id
JOIN news_article a ON f.article_id = a.id
WHERE a.status = 1 AND a.deleted = 0;
