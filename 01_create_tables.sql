CREATE DATABASE IF NOT EXISTS cleancar;
USE cleancar;

CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo_usuario ENUM('comum','lavajato') NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE lava_jato (
    id_lava_jato INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(20),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE veiculo (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    placa VARCHAR(10) UNIQUE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE agendamento (
    id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_lava_jato INT NOT NULL,
    id_veiculo INT NOT NULL,
    data_horario DATETIME NOT NULL,
    status ENUM('pendente','confirmado','cancelado') NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_lava_jato) REFERENCES lava_jato(id_lava_jato),
    FOREIGN KEY (id_veiculo) REFERENCES veiculo(id_veiculo)
);
