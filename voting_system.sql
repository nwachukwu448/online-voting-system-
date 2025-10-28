-- Create database
CREATE DATABASE IF NOT EXISTS online_voting_system;
USE online_voting_system;

-- Table: contestants
CREATE TABLE contestants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(20) NOT NULL,
    password VARCHAR(20) NOT NULL,
    rpassword VARCHAR(20) NOT NULL,
    party VARCHAR(100) NOT NULL,
    passport VARCHAR(255) NOT NULL
);

-- Table: voters
CREATE TABLE voters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL,
    password VARCHAR(20) NOT NULL,
    rpassword VARCHAR(20) NOT NULL,
    passport VARCHAR(255) NOT NULL,
    unique_id VARCHAR(10) NOT NULL,
    has_voted TINYINT(1) DEFAULT 0
);

-- Table: votes
CREATE TABLE votes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    voter_id VARCHAR(10) NOT NULL,
    contestant_id INT NOT NULL,
    FOREIGN KEY (contestant_id) REFERENCES contestants(id)
);
