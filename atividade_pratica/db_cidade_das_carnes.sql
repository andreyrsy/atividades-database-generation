CREATE DATABASE db_cidade_das_carnes;

USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    quantidade INT,
    preco DECIMAL(8, 2) NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao)
VALUES ('Bovinos', 'Carnes de boi'),
    ('Suínos', 'Carnes de porco'),
    ('Aves', 'Carnes de aves'),
    ('Embutidos', 'Linguiças e salsichas'),
    ('Outros', 'Outros tipos de carnes');

INSERT INTO tb_produtos (nome, descricao, quantidade, preco, categoria_id)
VALUES ('Picanha', 'Corte nobre', 50, 89.90, 1),
    ('Costela', 'Costela gaúcha', 30, 45.00, 1),
    ('Alcatra', 'Carne macia', 40, 55.00, 1),
    ('Bisteca', 'Bisteca suína', 60, 25.00, 2),
    ('Linguiça Toscana', 'Para churrasco', 80, 22.00, 4),
    ('Filé de Frango', 'Sem osso', 70, 20.00, 3),
    ('Coxa de Frango', 'Com pele', 50, 15.00, 3),
    ('Cupim', 'Carne saborosa', 20, 60.00, 1);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id WHERE tb_categorias.nome = 'Aves';