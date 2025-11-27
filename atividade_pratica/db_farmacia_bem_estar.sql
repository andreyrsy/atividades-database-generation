CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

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
VALUES ('Medicamentos','Remédios em geral'),
    ('Cosméticos','Produtos de beleza e cuidados pessoais'),
    ('Higiene','Produtos de higiene pessoal'),
    ('Suplementos','Vitaminas e suplementos alimentares'),
    ('Infantil','Produtos para bebês e crianças');

INSERT INTO tb_produtos (nome,descricao,quantidade,preco,categoria_id)
VALUES ('Dipirona 500mg','Analgésico e antitérmico',100,5.50,1),
    ('Shampoo Anticaspa','Limpeza profunda',50,25.90,3),
    ('Protetor Solar FPS 50','Proteção contra raios UV',30,65.00,2),
    ('Vitamina C 1g','Imunidade',80,15.00,4),
    ('Fralda P','Pacote com 20 unidades',40,35.00,5),
    ('Creme Hidratante Facial','Pele seca',25,55.00,2),
    ('Paracetamol 750mg','Analgésico',120,8.00,1),
    ('Sabonete Líquido','Fragrância suave',60,12.00,3);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id WHERE tb_categorias.nome = 'Cosméticos';