-- ============================================
-- 智能门禁系统 - MySQL 数据库
-- ============================================

CREATE DATABASE IF NOT EXISTS person
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_general_ci;

USE person;

CREATE TABLE IF NOT EXISTS users (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  phone    VARCHAR(20)  NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  name     VARCHAR(50)  DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入数据 (phone → name 映射)
INSERT INTO users (phone, password, name) VALUES
  ('13800000000', '123456', 'test'),
  ('', '123456', ''),
  (', '123456', ''),
  ('', '123456', '')
ON DUPLICATE KEY UPDATE name = VALUES(name);
