CREATE DATABASE petshop_db;
DROP DATABASE petshop_db;

USE petshop_db;

CREATE TABLE usuarios (
  id INT  AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  senha VARCHAR(255) NOT NULL,
  telefone VARCHAR(20),
  perfil ENUM('cliente', 'admin')
);

CREATE TABLE pets (
  id INT  AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT  NOT NULL,
  nome VARCHAR(80) NOT NULL,
  especie ENUM('cachorro', 'gato', 'ave', 'roedor', 'outro'),
  raca VARCHAR(80),
  data_nascimento DATE,
	FOREIGN KEY (usuario_id) REFERENCES usuarios(id)

);

CREATE TABLE agendamentos (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pet_id INT NOT NULL,
  servico_id INT NOT NULL,
  data DATE NOT NULL,
  status ENUM('pendente', 'confirmado', 'concluido', 'cancelado'),
    FOREIGN KEY (pet_id) REFERENCES pets(id)
);

INSERT INTO
  usuarios(nome, email, senha)
VALUES
  ("Cristiano", "PaiDeRobo@gmail.com", "omilior")
  ("Mario", "Cano@gmail.com", "cogumelo")
  ("Ash", "Kanto@gmail.com", "mistys2")

INSERT INTO
  pets(nome, raca, usuario_id)
VALUES
  ("Messi", "FDP", 1)
  ("Yoshy", "Dragao", 2) 
  ("Pikachu", "Rato", 3)

-- BUSCAR INFORMAÇÕES
SELECT * FROM usuarios;
SELECT * FROM pets;
SELECT * FROM agendamento;

