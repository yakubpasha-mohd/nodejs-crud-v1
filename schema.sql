-- schema.sql: create database, user (local), table
CREATE DATABASE IF NOT EXISTS node_crud CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE node_crud;

-- create users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;