-- BANCO DO PETSHOP
CREATE DATABASE bd_petshop;
DROP DATABASE bd_petshop;

-- UTILIZAR O BANCO
USE bd_petshop;


CREATE TABLE tb_tutor(
	id_tutor INT PRIMARY KEY AUTO_INCREMENT,
    nome_tutor VARCHAR(50) NOT NULL,
    email_tutor VARCHAR(50) NOT NULL,
    senha_tutor VARCHAR(50),
	dt_nasci_tutor DATE,
    tel_tutor VARCHAR(15)
);


CREATE TABLE tb_pet(
	id_pet INT PRIMARY KEY AUTO_INCREMENT,
    nome_pet VARCHAR(45) NOT NULL,
    dt_nasc_pet DATE,
    tutor_pet INT,
    FOREIGN KEY (tutor_pet) REFERENCES tb_tutor(id_tutor)

);


CREATE TABLE tb_agenda(
	id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    dt_consulta DATE,
    confir_agenda TINYINT,
    ident_pet INT,
    FOREIGN KEY (ident_pet) REFERENCES tb_pet(id_pet)
);


INSERT INTO 
	tb_tutor(nome_tutor, email_tutor, senha_tutor)
VALUES 
	("Cristiano", "cristiano@gmail.com", "ronal1"),
	("Mario", "mario@gmail.com", "cogumelo"),
	("Ash", "pika@gmail.com","pokedex");

INSERT INTO 
	tb_pet(nome_pet, dt_nasc_pet, tutor_pet)
VALUES
	("Messi", "2001-09-11", 1),	
	("Yoshy", "2000-01-26", 2),	
  	("Pikachu", "2005-05-25", 3); 
    
INSERT INTO 
	tb_agenda(dt_consulta, ident_pet)
VALUES
	("2001-06-11", 3),	
	("2001-06-26", 2),	
  	("2001-06-25", 1); 
    
    
    
-- EXCLUIR TABELAS
-- DROP TABLE tb_usuarios;

-- BUSCAR INFORMAÇÕES
SELECT * FROM tb_tutor;
SELECT * FROM tb_pet;
SELECT * FROM tb_agenda;

