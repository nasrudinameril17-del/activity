CREATE DATABASE IF NOT EXISTS activity_registration_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE activity_registration_db;

CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL,
    participant_name VARCHAR(100) NOT NULL,
    activity_name VARCHAR(100) NOT NULL,
    event_period VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

INSERT INTO registrations (registration_number, participant_name, activity_name, event_period, status)
SELECT * FROM (
    SELECT 'REG-2026-101' AS registration_number, 'Tariq Pendatun' AS participant_name, 'LAN Cabling & Switch Workshop' AS activity_name, 'October 2026' AS event_period, 'Registered' AS status
    UNION ALL
    SELECT 'REG-2026-102', 'Hanna Dilangalen', 'Inter-Barangay 3x3 Basketball Clinic', 'November 2026', 'Registered'
    UNION ALL
    SELECT 'REG-2026-103', 'Kenji Mamaluba', 'Intro to HTML & CSS Layout Sprint', 'November 2026', 'Withdrawn'
) AS seed_rows
WHERE NOT EXISTS (SELECT 1 FROM registrations LIMIT 1);
