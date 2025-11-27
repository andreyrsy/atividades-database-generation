CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE tb_turmas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_turmas (nome) VALUES ('3A'), ('2B'), ('1C');

CREATE TABLE tb_estudantes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE NOT NULL,
    nota DECIMAL(4, 2) NOT NULL,
    turma_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (turma_id) REFERENCES tb_turmas (id)
);

INSERT INTO tb_estudantes (nome, data_nascimento, nota, turma_id)
VALUES ('Pedro', '2005-04-22', 8.5, 1),
    ('Mariana', '2006-08-15', 9.0, 2),
    ('Lucas', '2005-01-10', 6.5, 1),
    ('Rafael', '2007-03-30', 7.5, 3),
    ('Cleiton', '2006-02-05', 5.0, 2),
    ('Bruna', '2005-08-04', 10.0, 1),
    ('Joana', '2006-03-27', 8.0, 2);

SELECT * FROM tb_estudantes WHERE nota > 7.0;

SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes SET nota = 6.0 WHERE id = 5;

SELECT * FROM tb_estudantes WHERE nota > 7.0;

SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes SET nota = 6.0 WHERE id = 5;

SELECT * FROM tb_estudantes;