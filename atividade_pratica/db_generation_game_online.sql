CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255),
    PRIMARY KEY (id)
);

INSERT INTO tb_classes (nome, descricao)
VALUES ('Guerreiro', 'Especialista em combate corpo a corpo'),
    ('Mago', 'Mestre das artes arcanas'),
    ('Arqueiro', 'Atirador de elite com arco e flecha'),
    ('Ladino', 'Mestre da furtividade e agilidade'),
    ('Clérigo', 'Curandeiro e protetor divino');

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id)
VALUES ('Aragorn', 2500, 1500, 10, 1),
    ('Gandalf', 3000, 1200, 20, 2),
    ('Legolas', 2100, 1000, 15, 3),
    ('Frodo', 500, 800, 5, 4),
    ('Gimli', 2300, 1800, 12, 1),
    ('Saruman', 2800, 1100, 18, 2),
    ('Boromir', 2200, 1600, 11, 1),
    ('Celeborn', 1800, 1300, 14, 3);

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

SELECT * FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id WHERE tb_classes.nome = 'Arqueiro';