CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    duracao_horas INT,
    preco DECIMAL(8, 2) NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao)
VALUES ('Programação','Cursos de desenvolvimento de software'),
    ('Design','Cursos de design gráfico e UX/UI'),
    ('Marketing','Cursos de marketing digital'),
    ('Idiomas','Cursos de línguas estrangeiras'),
    ('Gestão','Cursos de administração e gestão');

INSERT INTO tb_cursos (nome,descricao,duracao_horas,preco,categoria_id)
VALUES ('Java Completo','Do básico ao avançado',80,750.00,1),
    ('Python para Data Science','Análise de dados com Python',60,650.00,1),
    ('UX Design','Experiência do usuário',40,450.00,2),
    ('Marketing Digital','Estratégias de marketing online',50,550.00,3),
    ('Inglês Intensivo','Curso rápido de inglês',100,1200.00,4),
    ('Gestão de Projetos','Metodologias ágeis',45,600.00,5),
    ('JavaScript Front-end','React e Vue',70,800.00,1),
    ('Photoshop Avançado','Edição de imagens',30,400.00,2);

SELECT * FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE '%J%';

SELECT * FROM tb_cursos INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id;

SELECT * FROM tb_cursos INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id WHERE tb_categorias.nome = 'Programação';