CREATE DATABASE IF NOT EXISTS bulkMonitor;
USE bulkMonitor;

-- ===================================
-- Modelo Físico (DDL)
-- ===================================

CREATE TABLE Personais (
    id_personal INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nas DATE NOT NULL,
    objetivo ENUM(
        "Perda de peso",
        "Hipertrofia",
        "Reabilitação",
        "Condicionamento",
        "Manutenção"
    ) DEFAULT "Perda de peso",
    personal_id INT NOT NULL,
    CONSTRAINT FK_Clientes_Personais FOREIGN KEY (personal_id)
        REFERENCES Personais (id_personal)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Metas (
    id_medida INT AUTO_INCREMENT PRIMARY KEY,
    parte VARCHAR(50) NOT NULL,
    media_inicial DECIMAL(5,2) NOT NULL,
    medida_alvo DECIMAL(5,2) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT (CURRENT_DATE),
    data_conclusao DATE DEFAULT NULL,
    concluido BOOLEAN DEFAULT FALSE,
    id_cliente INT NOT NULL,
    CONSTRAINT FK_Metas_Clientes FOREIGN KEY (id_cliente)
        REFERENCES Clientes (id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Avaliacoes (
    id_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    data_avaliacao DATE NOT NULL,
    peso DECIMAL(5,2) NOT NULL,         -- Ex: 120.50 kg
    altura DECIMAL(3,2) NOT NULL,       -- Ex: 1.85 m
    braco_esquerdo DECIMAL(5,2),
    braco_direito DECIMAL(5,2),
    antebraco_esquerdo DECIMAL(5,2),
    antebraco_direito DECIMAL(5,2),
    ombros DECIMAL(5,2),
    peito DECIMAL(5,2),
    cintura DECIMAL(5,2),
    abdomen DECIMAL(5,2),
    quadril DECIMAL(5,2),
    coxa_esquerda DECIMAL(5,2),
    coxa_direita DECIMAL(5,2),
    panturrilha_esquerda DECIMAL(5,2),
    panturrilha_direita DECIMAL(5,2),
    id_cliente INT NOT NULL,
    CONSTRAINT FK_Avaliacoes_Clientes FOREIGN KEY (id_cliente)
        REFERENCES Clientes (id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ===================================
-- Carga Inicial de Dados (DML)
-- ===================================

-- 1. Inserindo Personais (5 registros com senhas de demonstração)
INSERT INTO Personais (nome, senha) VALUES
('Carlos Silva', 'carlos123'),
('Ana Paula Souza', 'ana123'),
('Marcos Vinícius', 'marcos123'),
('Juliana Mendes', 'juliana123'),
('Roberto Almeida', 'roberto123');

-- 2. Inserindo Clientes (8 registros vinculados aos personais)
INSERT INTO Clientes (nome, data_nas, objetivo, personal_id) VALUES
('Lucas Oliveira', '1995-04-12', 'Hipertrofia', 1),
('Mariana Costa', '1990-08-22', 'Perda de peso', 1),
('Pedro Henrique', '1988-11-05', 'Condicionamento', 2),
('Beatriz Lima', '1997-02-14', 'Hipertrofia', 2),
('Gabriel Santos', '1992-06-30', 'Reabilitação', 3),
('Camila Ribeiro', '1999-12-01', 'Perda de peso', 4),
('Thiago Martins', '1985-09-19', 'Manutenção', 4),
('Larissa Farias', '1994-03-25', 'Condicionamento', 5);

-- 3. Inserindo Metas (8 registros vinculados aos clientes)
INSERT INTO Metas (parte, media_inicial, medida_alvo, data_criacao, data_conclusao, concluido, id_cliente) VALUES
('Peso (kg)', 82.50, 75.00, '2026-01-10', NULL, FALSE, 1),
('Cintura (cm)', 95.00, 85.00, '2026-01-15', NULL, FALSE, 2),
('Peito (cm)', 100.00, 110.00, '2026-02-01', NULL, FALSE, 3),
('Braço Direito (cm)', 32.00, 38.00, '2026-01-20', NULL, FALSE, 4),
('Joelho / Mobilidade', 0.00, 0.00, '2026-02-10', '2026-03-01', TRUE, 5),
('Peso (kg)', 78.00, 68.00, '2026-01-05', NULL, FALSE, 6),
('Abdomen (cm)', 88.00, 80.00, '2026-02-05', NULL, FALSE, 7),
('Coxa Direita (cm)', 55.00, 60.00, '2026-01-12', NULL, FALSE, 8);

-- 4. Inserindo Avaliações (8 registros vinculados aos clientes)
INSERT INTO Avaliacoes (
    data_avaliacao, peso, altura,
    braco_esquerdo, braco_direito, antebraco_esquerdo, antebraco_direito,
    ombros, peito, cintura, abdomen, quadril,
    coxa_esquerda, coxa_direita, panturrilha_esquerda, panturrilha_direita,
    id_cliente
) VALUES
('2026-01-10', 82.50, 1.78, 33.00, 33.50, 27.00, 27.50, 115.00, 102.00, 88.00, 92.00, 100.00, 58.00, 59.00, 38.00, 38.50, 1),
('2026-01-15', 74.20, 1.65, 27.00, 27.50, 23.00, 23.50, 102.00, 90.00, 82.00, 89.00, 104.00, 54.00, 54.50, 34.00, 34.50, 2),
('2026-02-01', 85.00, 1.82, 35.00, 35.50, 29.00, 29.50, 120.00, 108.00, 85.00, 88.00, 99.00, 62.00, 62.50, 40.00, 40.50, 3),
('2026-01-20', 60.50, 1.60, 26.00, 26.50, 22.00, 22.50, 98.00, 86.00, 70.00, 75.00, 95.00, 50.00, 50.50, 32.00, 32.50, 4),
('2026-02-10', 79.00, 1.75, 31.00, 31.50, 26.00, 26.50, 110.00, 98.00, 86.00, 90.00, 98.00, 57.00, 57.50, 37.00, 37.50, 5),
('2026-01-05', 78.00, 1.68, 29.00, 29.50, 24.50, 25.00, 105.00, 92.00, 80.00, 86.00, 102.00, 55.00, 55.50, 35.00, 35.50, 6),
('2026-02-05', 88.00, 1.80, 34.00, 34.50, 28.00, 28.50, 118.00, 106.00, 90.00, 94.00, 103.00, 60.00, 60.50, 39.00, 39.50, 7),
('2026-01-12', 66.00, 1.70, 28.00, 28.50, 23.50, 24.00, 103.00, 91.00, 74.00, 78.00, 97.00, 53.00, 53.50, 33.00, 33.50, 8);

-- ===================================
-- Automação de conclusão de metas
-- ===================================
-- A "medida atual" é o valor correspondente na última avaliação registrada
-- do cliente (tabela Avaliacoes). Ao inserir uma avaliação, as metas
-- pendentes do cliente são recalculadas.
--
-- Direção da meta:
--   - redução (medida_alvo < media_inicial): concluída quando atual <= alvo
--   - aumento (medida_alvo > media_inicial): concluída quando atual >= alvo
--   - igual: concluída

DELIMITER $$

CREATE FUNCTION fn_medida_atual_avaliacao(
    p_parte VARCHAR(50),
    p_peso DECIMAL(5,2),
    p_altura DECIMAL(3,2),
    p_braco_esquerdo DECIMAL(5,2),
    p_braco_direito DECIMAL(5,2),
    p_antebraco_esquerdo DECIMAL(5,2),
    p_antebraco_direito DECIMAL(5,2),
    p_ombros DECIMAL(5,2),
    p_peito DECIMAL(5,2),
    p_cintura DECIMAL(5,2),
    p_abdomen DECIMAL(5,2),
    p_quadril DECIMAL(5,2),
    p_coxa_esquerda DECIMAL(5,2),
    p_coxa_direita DECIMAL(5,2),
    p_panturrilha_esquerda DECIMAL(5,2),
    p_panturrilha_direita DECIMAL(5,2)
) RETURNS DECIMAL(5,2)
DETERMINISTIC
NO SQL
BEGIN
    RETURN CASE
        WHEN p_parte LIKE 'Peso%' THEN p_peso
        WHEN p_parte LIKE 'Altura%' THEN p_altura
        WHEN p_parte LIKE 'Bra_o Esquerdo%' OR p_parte LIKE 'Braco Esquerdo%' THEN p_braco_esquerdo
        WHEN p_parte LIKE 'Bra_o Direito%'  OR p_parte LIKE 'Braco Direito%'  THEN p_braco_direito
        WHEN p_parte LIKE 'Antebra_o Esquerdo%' OR p_parte LIKE 'Antebraco Esquerdo%' THEN p_antebraco_esquerdo
        WHEN p_parte LIKE 'Antebra_o Direito%'  OR p_parte LIKE 'Antebraco Direito%'  THEN p_antebraco_direito
        WHEN p_parte LIKE 'Ombro%' THEN p_ombros
        WHEN p_parte LIKE 'Peito%' THEN p_peito
        WHEN p_parte LIKE 'Cintura%' THEN p_cintura
        WHEN p_parte LIKE 'Abdomen%' OR p_parte LIKE 'Abd_men%' THEN p_abdomen
        WHEN p_parte LIKE 'Quadril%' THEN p_quadril
        WHEN p_parte LIKE 'Coxa Esquerda%' THEN p_coxa_esquerda
        WHEN p_parte LIKE 'Coxa Direita%' THEN p_coxa_direita
        WHEN p_parte LIKE 'Panturrilha Esquerda%' THEN p_panturrilha_esquerda
        WHEN p_parte LIKE 'Panturrilha Direita%' THEN p_panturrilha_direita
        ELSE NULL
    END;
END$$

CREATE TRIGGER trg_avaliacoes_ai_atualiza_metas
AFTER INSERT ON Avaliacoes
FOR EACH ROW
BEGIN
    UPDATE Metas m
    JOIN (
        SELECT
            m2.id_medida,
            fn_medida_atual_avaliacao(
                m2.parte,
                NEW.peso, NEW.altura,
                NEW.braco_esquerdo, NEW.braco_direito,
                NEW.antebraco_esquerdo, NEW.antebraco_direito,
                NEW.ombros, NEW.peito, NEW.cintura, NEW.abdomen, NEW.quadril,
                NEW.coxa_esquerda, NEW.coxa_direita,
                NEW.panturrilha_esquerda, NEW.panturrilha_direita
            ) AS medida_atual
        FROM Metas m2
        WHERE m2.id_cliente = NEW.id_cliente
          AND m2.concluido = FALSE
    ) calc ON calc.id_medida = m.id_medida
    SET
        m.concluido = CASE
            WHEN calc.medida_atual IS NULL THEN m.concluido
            WHEN m.medida_alvo = m.media_inicial THEN TRUE
            WHEN m.medida_alvo > m.media_inicial THEN calc.medida_atual >= m.medida_alvo
            ELSE calc.medida_atual <= m.medida_alvo
        END,
        m.data_conclusao = CASE
            WHEN calc.medida_atual IS NULL THEN m.data_conclusao
            WHEN m.medida_alvo = m.media_inicial THEN COALESCE(m.data_conclusao, NEW.data_avaliacao)
            WHEN m.medida_alvo > m.media_inicial AND calc.medida_atual >= m.medida_alvo THEN NEW.data_avaliacao
            WHEN m.medida_alvo < m.media_inicial AND calc.medida_atual <= m.medida_alvo THEN NEW.data_avaliacao
            ELSE m.data_conclusao
        END;
END$$

DELIMITER ;

-- ===================================
-- Criação das Views
-- ===================================

CREATE OR REPLACE VIEW vw_clientes AS
SELECT
    c.personal_id,
    c.nome AS "cliente",
    TIMESTAMPDIFF(YEAR, c.data_nas, CURRENT_DATE()) AS "idade",
    ROUND((a.peso / POWER(a.altura, 2)), 1) AS "imc",
    DATE_FORMAT(a.data_avaliacao, '%d/%m/%y') AS "ultima avaliação",
    c.objetivo
FROM Clientes c
LEFT JOIN (
    SELECT id_cliente, peso, altura, data_avaliacao
    FROM (
        SELECT a1.*,
               ROW_NUMBER() OVER (
                   PARTITION BY a1.id_cliente
                   ORDER BY a1.data_avaliacao DESC, a1.id_avaliacao DESC
               ) AS rn
        FROM Avaliacoes a1
    ) ranked
    WHERE rn = 1
) a ON a.id_cliente = c.id_cliente;

-- Exemplo de consulta filtrando pelo personal
SELECT cliente, idade, imc, `ultima avaliação`, objetivo
FROM vw_clientes
WHERE personal_id = 1;

CREATE OR REPLACE VIEW vw_progresso_metas AS
SELECT
    m.id_cliente,
    TIMESTAMPDIFF(DAY, m.data_criacao, CURRENT_DATE()) AS "dias ativa",
    CONCAT(m.parte, ' ', m.medida_alvo, ' cm') AS "objetivo",
    CASE
        WHEN m.concluido = TRUE THEN 0.00
        WHEN m.medida_alvo = m.media_inicial THEN 0.00
        WHEN calc.medida_atual IS NULL THEN 100.00
        WHEN m.medida_alvo < m.media_inicial THEN
            ROUND(GREATEST(0, LEAST(100,
                (GREATEST(calc.medida_atual, m.medida_alvo) - m.medida_alvo) / (m.media_inicial - m.medida_alvo) * 100
            )), 2)
        WHEN m.medida_alvo > m.media_inicial THEN
            ROUND(GREATEST(0, LEAST(100,
                (m.medida_alvo - LEAST(calc.medida_atual, m.medida_alvo)) / (m.medida_alvo - m.media_inicial) * 100
            )), 2)
        ELSE 100.00
    END AS percentual_restante
FROM Metas m
LEFT JOIN (
    SELECT
        a.id_cliente,
        fn_medida_atual_avaliacao(
            m2.parte,
            a.peso, a.altura,
            a.braco_esquerdo, a.braco_direito,
            a.antebraco_esquerdo, a.antebraco_direito,
            a.ombros, a.peito, a.cintura, a.abdomen, a.quadril,
            a.coxa_esquerda, a.coxa_direita,
            a.panturrilha_esquerda, a.panturrilha_direita
        ) AS medida_atual,
        m2.id_medida
    FROM Metas m2
    JOIN (
        SELECT id_cliente, peso, altura,
               braco_esquerdo, braco_direito,
               antebraco_esquerdo, antebraco_direito,
               ombros, peito, cintura, abdomen, quadril,
               coxa_esquerda, coxa_direita,
               panturrilha_esquerda, panturrilha_direita
        FROM (
            SELECT a1.*,
                   ROW_NUMBER() OVER (
                       PARTITION BY a1.id_cliente
                       ORDER BY a1.data_avaliacao DESC, a1.id_avaliacao DESC
                   ) AS rn
            FROM Avaliacoes a1
        ) ranked
        WHERE rn = 1
    ) a ON a.id_cliente = m2.id_cliente
) calc ON calc.id_medida = m.id_medida
WHERE m.concluido = FALSE;

-- Exemplo de consulta filtrando pelo cliente
SELECT `dias ativa`, objetivo, percentual_restante
FROM vw_progresso_metas vpm
WHERE vpm.id_cliente = 1;

UPDATE Clientes
SET objetivo = 'Manutenção'
WHERE id_cliente = 1
  AND personal_id = 1
LIMIT 1;

-- Exemplo de manutenção em metas pendentes antigas com limite
UPDATE Metas
SET medida_alvo = ROUND(medida_alvo * 0.98, 2)
WHERE concluido = FALSE
  AND data_criacao < '2026-02-01'
LIMIT 2;

-- Remove uma avaliação específica de teste (ex.: registro duplicado ou incorreto)
DELETE FROM Avaliacoes
WHERE id_avaliacao = 8
  AND id_cliente = 8
LIMIT 1;

-- ===================================
-- Consultas Analíticas (DQL)
-- ===================================

SELECT
    p.nome AS personal,
    c.nome AS cliente,
    c.objetivo,
    m.parte AS meta_parte,
    m.media_inicial,
    m.medida_alvo,
    m.concluido,
    a.data_avaliacao AS ultima_avaliacao,
    a.peso AS peso_atual
FROM Personais p
INNER JOIN Clientes c
    ON c.personal_id = p.id_personal
LEFT JOIN Metas m
    ON m.id_cliente = c.id_cliente
LEFT JOIN Avaliacoes a
    ON a.id_cliente = c.id_cliente
   AND a.id_avaliacao = (
       SELECT MAX(a2.id_avaliacao)
       FROM Avaliacoes a2
       WHERE a2.id_cliente = c.id_cliente
   )
ORDER BY p.nome, c.nome;

SELECT
    c.id_cliente,
    c.nome,
    c.data_nas,
    c.objetivo,
    m.parte
FROM Clientes c
LEFT JOIN Metas m
    ON m.id_cliente = c.id_cliente
WHERE (c.objetivo IN ('Hipertrofia', 'Perda de peso') OR c.objetivo = 'Condicionamento')
  AND c.data_nas BETWEEN '1988-01-01' AND '1998-12-31'
  AND c.nome LIKE '%a%'
  AND c.nome NOT LIKE '_a%'; -- ex.: nomes cuja 2ª letra não seja 'a'

-- Exemplo adicional de LIKE com curinga '_' em parte de meta
SELECT
    id_medida,
    parte,
    media_inicial,
    medida_alvo
FROM Metas
WHERE parte LIKE 'Pe_to%'
   OR parte LIKE 'C_ntura%';

SELECT
    p.id_personal,
    p.nome AS personal,
    COUNT(DISTINCT c.id_cliente) AS total_clientes,
    COUNT(m.id_medida) AS total_metas,
    ROUND(AVG(a.peso), 2) AS peso_medio,
    MIN(a.peso) AS menor_peso,
    MAX(a.peso) AS maior_peso,
    SUM(CASE WHEN m.concluido = TRUE THEN 1 ELSE 0 END) AS metas_concluidas
FROM Personais p
LEFT JOIN Clientes c
    ON c.personal_id = p.id_personal
LEFT JOIN Avaliacoes a
    ON a.id_cliente = c.id_cliente
LEFT JOIN Metas m
    ON m.id_cliente = c.id_cliente
GROUP BY p.id_personal, p.nome
HAVING COUNT(DISTINCT c.id_cliente) >= 1
ORDER BY total_clientes DESC, p.nome ASC;