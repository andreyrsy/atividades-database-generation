CREATE DATABASE db_recursoshumanos;

USE db_recursoshumanos;

CREATE TABLE tb_cargos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_cargos (nome)
VALUES ('Desenvolvedor Junior'),
    ('Analista de RH'),
    ('Assistente Administrativo'),
    ('Gerente de Projetos'),
    ('Estagiário de TI');

CREATE TABLE tb_colaboradores (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL,
    data_admissao DATE NOT NULL,
    cargo_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (cargo_id) REFERENCES tb_cargos (id)
);

INSERT INTO tb_colaboradores (nome, email, salario, data_admissao, cargo_id)
VALUES ('João Silva', 'joao@gmail.com', 2500.00, '2023-01-15', 1),
    ('Maria Santos', 'maria@gmail.com', 3500.00, '2022-05-20', 2),
    ('Carlos Oliveira', 'carlos@gmail.com', 1800.00, '2023-08-10', 3),
    ('Ana Pereira', 'ana@gmail.com', 8000.00, '2021-03-01', 4),
    ('Lucas Souza', 'lucas@gmail.com', 1500.00, '2023-11-05', 5);

SELECT * FROM tb_colaboradores WHERE salario > 2000;

SELECT * FROM tb_colaboradores WHERE salario < 2000;

UPDATE tb_colaboradores SET salario = 1900.00 WHERE id = 3;

SELECT * FROM tb_colaboradores;