CREATE DATABASE IF NOT EXISTS int_courses;
USE int_courses;

-- USERS
CREATE TABLE users (
    email VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'student') NOT NULL
);

-- COURSES
CREATE TABLE courses(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    fees INT,
    start_date DATE,
    end_date DATE,
    video_expire_days INT
);

-- STUDENTS
CREATE TABLE students (
    reg_no INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50),
    course_id INT,
    mobile_no VARCHAR(20),
    profile_pic BLOB,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (email) REFERENCES users(email)
);

-- VIDEOS
CREATE TABLE videos (
    video_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    title VARCHAR(100),
    description VARCHAR(255),
    youtube_url VARCHAR(255),
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- INSERT USERS
INSERT INTO users VALUES
('123@gmail.com','123','student'),
('124@gmail.com','124','student'),
('125@gmail.com','126','student'),
('129@gmail.com','126','student'),
('admin@gmail.com','admin','admin'),
('navnath@gmail.com','sunbeam','student');

-- INSERT COURSES
INSERT INTO courses VALUES
(1,'MERN','Mangodb, Express.js , react.js,node.js',4000,'2025-12-29','2026-01-05',30),
(2,'Artificial Intelligence','Mega projects using AI',4000,'2025-12-29','2026-01-05',30),
(3,'Android Development','Android Development',4000,'2025-12-29','2026-01-05',30),
(4,'Python Programming','python Programming',4000,'2025-12-29','2026-01-05',30),
(5,'Java Programming','Development using Java',4000,'2025-12-29','2026-01-05',30),
(6,'Web Development','Development using Python',4000,'2025-12-29','2026-01-05',30),
(10,'DEMO UPDATED','this is updated course',4000,'2026-01-01','2026-02-01',30);

-- INSERT STUDENTS
INSERT INTO students VALUES
(1,'Digvijay','123@gmail.com',1,'1234567891',NULL),
(2,'Vrushabh','124@gmail.com',2,'1234567892',NULL),
(3,'Dikshant','125@gmail.com',3,'1234567893',NULL),
(4,'Suresh','129@gmail.com',3,'1235467895',NULL),
(29,'Vrushabh','124@gmail.com',6,'1234567890',NULL),
(30,'Navnath','navnath@gmail.com',3,'123',NULL),
(31,'Navnath','navnath@gmail.com',2,'123',NULL);

-- INSERT VIDEOS
INSERT INTO videos VALUES
(1,1,'MERN Stack Roadmap','Complete guide','https://www.youtube.com/watch?v=Ea9rrRj9e0Y','2025-12-31'),
(2,1,'React Hooks Tutorial','Deep dive','https://www.youtube.com/watch?v=lI7IIOWM0Mo','2025-12-31'),
(3,2,'Intro to Neural Networks','AI learning','https://www.youtube.com/watch?v=EYeF2e2IKEo','2025-12-31'),
(4,2,'Generative AI Basics','LLM intro','https://www.youtube.com/watch?v=d4yCWBGFCEs','2025-12-31'),
(5,3,'Kotlin vs Java','Android choice','https://www.youtube.com/watch?v=X3S2Ihh5KBc','2025-12-31'),
(6,4,'Python Data Structures','DSA','https://www.youtube.com/watch?v=pkYVOmU3MgA','2025-12-31'),
(7,5,'Java Collections','Collections','https://www.youtube.com/watch?v=rzA7UJ-hQn4','2025-12-31'),
(8,5,'Multithreading','Threads','https://www.youtube.com/watch?v=YDH7f9dTXAs','2025-12-31'),
(9,6,'CSS Flexbox','Layouts','http://youtube.com/watch?v=DWk2mndNTHY','2025-12-31'),
(11,6,'Postman Demo','Testing','https://www.youtube.com/watch?v=wyCMCMtOJc0','2026-01-01');