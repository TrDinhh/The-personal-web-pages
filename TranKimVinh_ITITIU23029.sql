-- ============================================================
-- Lab 1 – Exercise 2: Personal Portfolio Database
-- File: TranKimVinh_ITITIU23029.sql
-- Description: 5 tables related to a personal portfolio website
-- ============================================================

CREATE DATABASE IF NOT EXISTS portfolio_db;
USE portfolio_db;

-- ============================================================
-- Table 1: users (owner/admin info)
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
  user_id     INT AUTO_INCREMENT PRIMARY KEY,
  full_name   VARCHAR(100) NOT NULL,
  email       VARCHAR(150) NOT NULL UNIQUE,
  phone       VARCHAR(20),
  city        VARCHAR(100),
  country     VARCHAR(100),
  bio         TEXT,
  created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (full_name, email, phone, city, country, bio) VALUES
('Trần Kim Vinh', 'trndinhh1905@gmail.com', '0703132619', 'Ho Chi Minh City', 'Vietnam', 'IT Student at International University – VNU HCM.'),
('Nguyen Duc Minh',   'ducminh@gmail.com', '0912345678', 'Hanoi', 'Vietnam', 'Full-stack developer with 3 years of experience.'),
('Nguyen Van An',  'vanan@gmail.com', '0923456789', 'Da Nang', 'Vietnam', 'UI/UX designer and HTML/CSS enthusiast.');

-- ============================================================
-- Table 2: skills
-- ============================================================
CREATE TABLE IF NOT EXISTS skills (
  skill_id    INT AUTO_INCREMENT PRIMARY KEY,
  user_id     INT NOT NULL,
  skill_name  VARCHAR(100) NOT NULL,
  level       ENUM('Beginner', 'Intermediate', 'Advanced', 'Expert') DEFAULT 'Beginner',
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO skills (user_id, skill_name, level) VALUES
(1, 'HTML5',       'Advanced'),
(1, 'CSS3',        'Advanced'),
(1, 'JavaScript',  'Intermediate'),
(1, 'Figma',       'Intermediate'),
(1, 'Git',         'Intermediate'),
(2, 'Python',      'Expert'),
(2, 'Django',      'Advanced'),
(3, 'Adobe XD',    'Expert'),
(3, 'CSS3',        'Advanced');

-- ============================================================
-- Table 3: projects
-- ============================================================
CREATE TABLE IF NOT EXISTS projects (
  project_id    INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT NOT NULL,
  title         VARCHAR(200) NOT NULL,
  description   TEXT,
  tech_stack    VARCHAR(255),
  live_url      VARCHAR(255),
  github_url    VARCHAR(255),
  created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO projects (user_id, title, description, tech_stack, live_url, github_url) VALUES
(1, 'Battleship Game', 'DSA Project using Java.', 'Java, OOP', NULL, 'https://github.com/TranKimVinh/battleship')
(1, 'Weather App',           'A weather app using OpenWeatherMap API.',                       'HTML, CSS, JS, API',   'https://vinh.dev/weather', 'https://github.com/TranKimVinh/weather-app'),
(2, 'E-Commerce Backend',    'REST API for an e-commerce platform.',                          'Python, Django, PostgreSQL', NULL,                           'https://github.com/TranKimVinh/ecom-api'),
(3, 'UI Design System',      'A reusable design system with components and guidelines.',      'Figma, Adobe XD',      NULL,                              NULL),
(1, 'Task Manager App',      'A simple to-do/task management web app.',                       'HTML, CSS, JS',        'https://vinh.dev/tasks',   'https://github.com/TranKimVinh/taskmanager');

-- ============================================================
-- Table 4: experiences (work history)
-- ============================================================
CREATE TABLE IF NOT EXISTS experiences (
  exp_id        INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT NOT NULL,
  company_name  VARCHAR(200) NOT NULL,
  job_title     VARCHAR(200) NOT NULL,
  location      VARCHAR(200),
  start_date    DATE NOT NULL,
  end_date      DATE,
  is_current    TINYINT(1) DEFAULT 0,
  description   TEXT,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO experiences (user_id, company_name, job_title, location, start_date, end_date, is_current, description) VALUES
(1, 'TechCorp Vietnam', 'Frontend Intern',    'Ho Chi Minh City, Vietnam', '2023-06-01', '2023-08-31', 0, 'Built responsive UI components and implemented Figma designs.'),
(1, 'Freelance',        'Web Developer',      'Remote',                    '2024-01-01', NULL,          1, 'Designed landing pages and maintained websites for local businesses.'),
(2, 'StartupXYZ',       'Backend Developer',  'Hanoi, Vietnam',            '2022-03-01', '2024-12-31', 0, 'Developed REST APIs and managed PostgreSQL databases.'),
(3, 'Design Studio',    'UI/UX Designer',     'Da Nang, Vietnam',          '2021-09-01', NULL,          1, 'Created design systems and wireframes for mobile and web apps.');

-- ============================================================
-- Table 5: education
-- ============================================================
CREATE TABLE IF NOT EXISTS education (
  edu_id        INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT NOT NULL,
  institution   VARCHAR(200) NOT NULL,
  degree        VARCHAR(200) NOT NULL,
  field         VARCHAR(200),
  location      VARCHAR(200),
  start_year    YEAR NOT NULL,
  end_year      YEAR,
  is_current    TINYINT(1) DEFAULT 0,
  description   TEXT,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO education (user_id, institution, degree, field, location, start_year, end_year, is_current, description) VALUES
(1, 'International University – VNU HCM', 'Bachelor of Science', 'Information Technology', 'Ho Chi Minh City, Vietnam', 2023, 2027, 1,  'Studied web development, databases, software engineering. Joined coding clubs and hackathons.'),
(2, 'Hanoi University of Science and Technology', 'Bachelor of Engineering', 'Computer Science', 'Hanoi, Vietnam', 2021, 2025, 0, 'Graduated with honors. Thesis on scalable REST APIs with Django.'),
(3, 'FPT University',                    'Bachelor of Design',   'Digital Media',               'Da Nang, Vietnam',          2020, 2024, 0, 'Specialized in UI/UX design and visual communication.');

-- ============================================================
-- Verification Queries
-- ============================================================
SELECT 'users'       AS tbl, COUNT(*) AS rows FROM users
UNION ALL
SELECT 'skills',      COUNT(*) FROM skills
UNION ALL
SELECT 'projects',    COUNT(*) FROM projects
UNION ALL
SELECT 'experiences', COUNT(*) FROM experiences
UNION ALL
SELECT 'education',   COUNT(*) FROM education;
