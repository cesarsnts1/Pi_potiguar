SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `pi_potiguar`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `pi_potiguar`;

CREATE TABLE IF NOT EXISTS `categorias` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_nome` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pontos_turisticos` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(150) NOT NULL,
  `resumo` TEXT NULL,
  `descricao` TEXT NOT NULL,
  `historia` LONGTEXT NULL,
  `curiosidades` TEXT NULL,
  `receita` LONGTEXT NULL,
  `sugestao_lugar` TEXT NULL,
  `localizacao` VARCHAR(200) NULL,
  `latitude` DECIMAL(10,7) NULL,
  `longitude` DECIMAL(10,7) NULL,
  `nome_imagem` VARCHAR(500) NULL,
  `nome_imagem2` VARCHAR(500) NULL,
  `nome_imagem3` VARCHAR(500) NULL,
  `nome_imagem4` VARCHAR(500) NULL,
  `tipo_imagem` VARCHAR(50) NULL,
  `imagem` LONGBLOB NULL,
  `tipo_imagem2` VARCHAR(50) NULL,
  `imagem2` LONGBLOB NULL,
  `tipo_imagem3` VARCHAR(50) NULL,
  `imagem3` LONGBLOB NULL,
  `tipo_imagem4` VARCHAR(50) NULL,
  `imagem4` LONGBLOB NULL,
  `categoria_id` INT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pontos_categoria` (`categoria_id`),
  CONSTRAINT `fk_pontos_categoria`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `locais_comida` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `comida_id` INT NOT NULL,
  `ordem` TINYINT NOT NULL,
  `nome` VARCHAR(180) NOT NULL,
  `endereco` VARCHAR(250) NOT NULL,
  `latitude` DECIMAL(10,7) NOT NULL,
  `longitude` DECIMAL(10,7) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_comida_ordem` (`comida_id`, `ordem`),
  CONSTRAINT `fk_locais_comida_ponto`
    FOREIGN KEY (`comida_id`) REFERENCES `pontos_turisticos` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `conteudo_seeds` (
  `chave` VARCHAR(150) NOT NULL,
  `aplicado_em` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`chave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `sugestoes` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(150) NOT NULL,
  `categoria_id` INT NULL,
  `localizacao` VARCHAR(200) NOT NULL,
  `descricao` TEXT NOT NULL,
  `imagem` VARCHAR(500) NULL,
  `nome_sugerente` VARCHAR(150) NULL,
  `contato` VARCHAR(180) NULL,
  `status` VARCHAR(30) NOT NULL DEFAULT 'Pendente',
  `criado_em` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_sugestoes_categoria` (`categoria_id`),
  CONSTRAINT `fk_sugestoes_categoria`
    FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `categorias` (`nome`) VALUES
  ('Histórico'), ('Cultural'), ('Comidas'), ('Eventos')
ON DUPLICATE KEY UPDATE `nome` = VALUES(`nome`);
