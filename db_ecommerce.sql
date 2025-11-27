CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_categorias (nome) 
VALUES ('Eletrônicos'), ('Acessórios'), ('Móveis');

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_produtos (nome, descricao, preco, estoque, categoria_id)
VALUES ('Smartphone X', 'Samsung s25 ultra', 3500.00, 50, 1),
    ('Notebook Pro', 'Notebook Lenovo', 6000.00, 30, 1),
    ('Mouse Gamer', 'Mouse Logitech', 150.00, 100, 2),
    ('Teclado Mecânico', 'Teclado G PRO', 300.00, 80, 2),
    ('Monitor 24"', 'Monitor Full HD', 900.00, 40, 1),
    ('Cadeira Gamer', 'Cadeira ergonômica', 1200.00, 20, 3),
    ('Headset 7.1', 'Headset Morcego', 450.00, 60, 2),
    ('Webcam HD', 'Webcam 1080p', 250.00, 70, 2);

SELECT * FROM tb_produtos WHERE preco > 500;

SELECT * FROM tb_produtos WHERE preco < 500;

UPDATE tb_produtos SET preco = 130.00 WHERE id = 3;