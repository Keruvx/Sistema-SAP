CREATE DATABASE petshop_db;
DROP DATABASE petshop_db;

USE petshop_db;

CREATE TABLE usuarios (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  senha_hash VARCHAR(255) NOT NULL,
  telefone VARCHAR(20),
  perfil ENUM('cliente', 'admin') NOT NULL DEFAULT 'cliente',
  criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pets (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT UNSIGNED NOT NULL,
  nome VARCHAR(80) NOT NULL,
  especie ENUM('cachorro', 'gato', 'ave', 'roedor', 'outro') NOT NULL DEFAULT 'cachorro',
  raca VARCHAR(80),
  data_nascimento DATE,
  observacoes TEXT,
	FOREIGN KEY (usuario_id) REFERENCES usuarios(id)

);

CREATE TABLE agendamentos (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  pet_id INT UNSIGNED NOT NULL,
  servico_id INT UNSIGNED NOT NULL,
  data_hora DATETIME NOT NULL,
  status ENUM('pendente', 'confirmado', 'concluido', 'cancelado') NOT NULL DEFAULT 'pendente',
  observacoes VARCHAR(255),
    FOREIGN KEY (pet_id) REFERENCES pets(id),
    FOREIGN KEY (servico_id) REFERENCES servicos(id)
);
    
-- EXCLUIR TABELAS
-- DROP TABLE tb_usuarios;

-- BUSCAR INFORMAÇÕES
SELECT * FROM tb_tutor;
SELECT * FROM tb_pet;
SELECT * FROM tb_agenda;

