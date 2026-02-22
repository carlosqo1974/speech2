CREATE DATABASE IF NOT EXISTS speech_analytics CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE speech_analytics;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin', 'monitor') NOT NULL DEFAULT 'monitor',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS settings (
  `key` VARCHAR(120) PRIMARY KEY,
  `value` TEXT
);

CREATE TABLE IF NOT EXISTS campaigns (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(180) NOT NULL,
  description TEXT,
  general_prompt TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS campaign_parameters (
  id INT AUTO_INCREMENT PRIMARY KEY,
  campaign_id INT NOT NULL,
  name VARCHAR(180) NOT NULL,
  prompt TEXT NOT NULL,
  result_type ENUM('discreto', 'libre') NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (campaign_id) REFERENCES campaigns(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS recordings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  campaign_id INT NOT NULL,
  uploaded_by INT NOT NULL,
  original_filename VARCHAR(255) NOT NULL,
  file_path VARCHAR(255) NOT NULL,
  call_datetime DATETIME,
  transcript LONGTEXT,
  diarization_json JSON,
  status ENUM('pendiente','procesando','evaluando','completado','error') DEFAULT 'pendiente',
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (campaign_id) REFERENCES campaigns(id),
  FOREIGN KEY (uploaded_by) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS parameter_results (
  id INT AUTO_INCREMENT PRIMARY KEY,
  recording_id INT NOT NULL,
  parameter_id INT NOT NULL,
  discrete_result ENUM('Cumple', 'No Cumple') NULL,
  free_result TEXT NULL,
  reasoning TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
  FOREIGN KEY (parameter_id) REFERENCES campaign_parameters(id) ON DELETE CASCADE
);

-- Password: admin123
INSERT INTO users (name, email, password_hash, role)
VALUES ('Administrador', 'admin@speech.local', '$2a$10$6oe2jfN2WjNQgPVq8eC7fOV68fLxNblfQVCfM7zgPz0ovfyyY68Ta', 'admin')
ON DUPLICATE KEY UPDATE name = VALUES(name);
