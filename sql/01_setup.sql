
-- NovaShop Database Project
-- Database initialization

CREATE DATABASE IF NOT EXISTS novashop;

USE novashop;

CREATE TABLE IF NOT EXISTS productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio DECIMAL(10,2),
    stock INT
);
