BEGIN;

-- 1. PAÍSES: inclui apenas países necessários para os atletas, árbitros e eventos.
CREATE TEMP TABLE stg_pais (
    nome VARCHAR(100) NOT NULL,
    sigla VARCHAR(10) PRIMARY KEY
) ON COMMIT DROP;

INSERT INTO stg_pais (nome, sigla) VALUES
('Rússia', 'RUS'),
('Brasil', 'BRA'),
('Estados Unidos', 'USA'),
('Nigéria', 'NGR'),
('Japão', 'JPN'),
('Suécia', 'SWE'),
('China', 'CHN'),
('México', 'MEX'),
('Gana', 'GHA'),
('Espanha', 'ESP'),
('Finlândia', 'FIN'),
('Bielorrússia', 'BLR'),
('Polônia', 'POL'),
('Canadá', 'CAN'),
('Inglaterra', 'ENG'),
('Jamaica', 'JAM'),
('Nova Zelândia', 'NZL'),
('Reino Unido', 'GBR'),
('Emirados Árabes Unidos', 'ARE');

INSERT INTO pais (nome, sigla)
SELECT s.nome, s.sigla
FROM stg_pais s
WHERE NOT EXISTS (
    SELECT 1 FROM pais p WHERE UPPER(p.sigla) = UPPER(s.sigla)
);

-- 2. CATEGORIAS: divisões oficiais com limite de peso conhecido.
CREATE TEMP TABLE stg_categoria (
    nome VARCHAR(100) PRIMARY KEY,
    peso_limite NUMERIC(6,2) NOT NULL,
    descricao TEXT
) ON COMMIT DROP;

INSERT INTO stg_categoria (nome, peso_limite, descricao) VALUES
('Peso-palha feminino', 52.2, 'Divisão feminina até 115 lb (aprox. 52,2 kg).'),
('Peso-mosca', 56.7, 'Divisão até 125 lb (aprox. 56,7 kg).'),
('Peso-mosca feminino', 56.7, 'Divisão feminina até 125 lb (aprox. 56,7 kg).'),
('Peso-galo', 61.2, 'Divisão até 135 lb (aprox. 61,2 kg).'),
('Peso-galo feminino', 61.2, 'Divisão feminina até 135 lb (aprox. 61,2 kg).'),
('Peso-pena', 65.8, 'Divisão até 145 lb (aprox. 65,8 kg).'),
('Peso-pena feminino', 65.8, 'Divisão feminina até 145 lb (aprox. 65,8 kg).'),
('Peso-leve', 70.3, 'Divisão até 155 lb (aprox. 70,3 kg).'),
('Peso-meio-médio', 77.1, 'Divisão até 170 lb (aprox. 77,1 kg).'),
('Peso-médio', 83.9, 'Divisão até 185 lb (aprox. 83,9 kg).'),
('Peso-meio-pesado', 93.0, 'Divisão até 205 lb (aprox. 93,0 kg).'),
('Peso-pesado', 120.2, 'Divisão até 265 lb (aprox. 120,2 kg).');

INSERT INTO categoria (nome, peso_limite, descricao)
SELECT s.nome, s.peso_limite, s.descricao
FROM stg_categoria s
WHERE NOT EXISTS (
    SELECT 1 FROM categoria c WHERE LOWER(c.nome) = LOWER(s.nome)
);

-- 3. LUTADORES: valores físicos de origem em polegadas/libras.
-- Conversão de polegadas/libras para centímetros/quilogramas no INSERT.
-- Esta tabela temporária possui SOMENTE os campos da entidade LUTADOR
-- (mais pais_sigla para localizar a FK). Categoria não é atributo de LUTADOR.
CREATE TEMP TABLE stg_lutador (
    nome VARCHAR(150) PRIMARY KEY,
    apelido VARCHAR(100),
    altura_in NUMERIC(5,2),
    peso_lb NUMERIC(6,2),
    envergadura_in NUMERIC(6,2),
    pais_sigla VARCHAR(10) NOT NULL,
    data_nascimento DATE
) ON COMMIT DROP;

INSERT INTO stg_lutador
(nome, apelido, altura_in, peso_lb, envergadura_in, pais_sigla, data_nascimento)
VALUES
('Shamil Abdurakhimov', 'Abrek', 75, 254, 76, 'RUS', '1981-09-02'),
('Ricardo Abreu', 'Demente', 71, 184, 73, 'BRA', '1984-04-27'),
('Klidson Abreu', 'White Bear', 74, 205, NULL, 'BRA', '1992-12-24'),
('Juan Adams', 'The Kraken', 77, 265, 81, 'USA', '1992-01-16'),
('Israel Adesanya', 'The Last Stylebender', 76, 185, 80, 'NGR', '1989-07-22'),
('Kevin Aguilar', 'Angel of Death', 67, 145, 72, 'USA', '1988-09-07'),
('Omari Akhmedov', 'Wolverine', 72, 185, 73, 'RUS', '1987-10-12'),
('Yoshihiro Akiyama', 'Sexyama', 70, 169, 73.5, 'JPN', '1975-07-29'),
('Rostem Akman', NULL, 70, 170, 72, 'SWE', '1991-12-19'),
('Heili Alateng', 'The Mongolian Knight', 65, 135, 66.5, 'CHN', '1991-12-14'),
('Junior Albini', 'Baby', 75, 264, 74, 'BRA', '1991-03-15'),
('Iuri Alcantara', 'Marajo', 69, 135, 71, 'BRA', '1980-08-04'),
('Hector Aldana', 'El Charro', 71, 170, 72.5, 'MEX', '1988-08-17'),
('Jose Aldo', NULL, 67, 135, 70, 'BRA', '1986-09-09'),
('Abdul Razak Alhassan', NULL, 70, 170, 73, 'GHA', '1985-08-11'),
('Sultan Aliev', NULL, 71, 170, 74.5, 'RUS', '1984-09-17'),
('John Allan', NULL, 73, 205, 75, 'BRA', '1993-02-22'),
('Brendan Allen', 'All In', 74, 185, 77, 'USA', '1995-12-28'),
('Arnold Allen', 'Almighty', 68, 145, 70, 'ENG', '1994-01-22'),
('Thomas Almeida', 'Thominhas', 67, 145, 70, 'BRA', '1991-07-31'),
('Eddie Alvarez', 'The Underground King', 69, 155, 69, 'USA', '1984-11-04'),
('Joel Alvarez', 'El Fenomeno', 74, 155, NULL, 'ESP', '1993-03-02'),
('Warlley Alves', NULL, 71, 170, 72, 'BRA', '1991-01-04'),
('Makwan Amirkhani', NULL, 70, 145, 72, 'FIN', '1988-11-08'),
('Eryk Anders', NULL, 73, 185, 75, 'USA', '1987-04-21'),
('Corey Anderson', NULL, 75, 205, 79, 'USA', '1989-09-22'),
('Magomed Ankalaev', NULL, 75, 205, 75, 'RUS', '1992-02-06'),
('Gadzhimurad Antigulov', NULL, 71, 205, 70.5, 'RUS', '1987-02-09'),
('Julio Arce', NULL, 67, 145, 70, 'USA', '1989-10-27'),
('Andrei Arlovski', 'The Pit Bull', 75, 240, 77, 'BLR', '1979-02-04'),
('Austin Arnett', 'Golden Boy', 72, 145, 72, 'USA', '1991-10-22'),
('Joseph Benavidez', NULL, 64, 125, 65, 'USA', '1984-07-31'),
('Gabriel Benitez', 'Moggly', 68, 145, 71, 'MEX', '1988-06-15'),
('Ryan Benoit', 'Baby Face', 65, 125, 68.5, 'USA', '1989-08-25'),
('Dennis Bermudez', 'The Menace', 66, 155, 66, 'USA', '1986-12-13'),
('Manny Bermudez', 'The Bermudez Triangle', 70, 145, 71.5, 'USA', '1994-07-16'),
('Matt Bessette', 'The Mangler', 70, 145, 70.5, 'USA', '1984-12-28'),
('Magomed Bibulatov', 'Chaborz', 65, 125, 66.5, 'RUS', '1988-08-22'),
('Jan Blachowicz', NULL, 74, 205, 78, 'POL', '1983-02-24'),
('Curtis Blaydes', 'Razor', 76, 265, 80, 'USA', '1991-02-18'),
('Tim Boetsch', 'The Barbarian', 72, 185, 74, 'USA', '1981-01-28'),
('Rogerio Bontorin', NULL, 65, 125, 67, 'BRA', '1992-04-25'),
('Ray Borg', 'The Tazmexican Devil', 64, 135, 63, 'USA', '1993-08-04'),
('Tanner Boser', 'The Bulldozer', 74, 265, 75.5, 'CAN', '1991-08-02'),
('Sean Brady', NULL, 70, 170, 73.5, 'USA', '1992-11-23'),
('David Branch', NULL, 73, 185, 78, 'USA', '1981-09-26'),
('Martin Bravo', 'El Toro', 68, 145, 71.5, 'MEX', '1993-09-21'),
('Jarred Brooks', 'The Monkey God', 63, 125, 62, 'USA', '1993-05-02'),
('Randy Brown', 'Rudeboy', 75, 170, 78, 'JAM', '1990-07-08'),
('Matt Brown', 'The Immortal', 72, 170, 75, 'USA', '1982-01-05'),
('Derek Brunson', NULL, 73, 185, 77, 'USA', '1984-01-04'),
('Wuliji Buren', 'Beast Master', 69, 135, 69, 'CHN', '1989-03-01'),
('Papy Abedi', 'Makambo', 71, 185, 74, 'SWE', '1978-06-30'),
('Thiago Alves', 'Pitbull', 69, 170, 70, 'BRA', '1983-10-03'),
('Zubaira Tukhugov', 'Warrior', 68, 145, 68, 'RUS', '1991-01-15'),
('Jessica Aguilar', 'Jag', 63, 115, 63, 'USA', '1982-05-08'),
('Jodie Esquibel', NULL, 63, 115, 64, 'USA', '1986-05-07'),
('Chris Leben', 'The Crippler', 71, 185, 74, 'USA', '1980-07-21'),
('Alejandro Perez', 'Turbo', 66, 135, 67, 'MEX', '1989-09-02'),
('Kenny Florian', 'KenFlo', 70, 145, 74, 'USA', '1976-05-26'),
('Diego Sanchez', 'Nightmare', 70, 170, 72, 'USA', '1981-12-31'),
('John Alessio', NULL, NULL, NULL, NULL, 'CAN', '1979-07-05'),
('Jordan Rinaldi', NULL, 70, 155, 72, 'USA', '1987-09-25'),
('Glover Teixeira', NULL, 74, 205, 76, 'BRA', '1979-10-28');


CREATE TEMP TABLE stg_lutador_categoria (
    nome_lutador VARCHAR(150) NOT NULL,
    categoria_nome VARCHAR(100) NOT NULL,
    PRIMARY KEY (nome_lutador, categoria_nome)
) ON COMMIT DROP;

INSERT INTO stg_lutador_categoria (nome_lutador, categoria_nome)
VALUES
('Shamil Abdurakhimov', 'Peso-pesado'),
('Ricardo Abreu', 'Peso-médio'),
('Klidson Abreu', 'Peso-meio-pesado'),
('Juan Adams', 'Peso-pesado'),
('Israel Adesanya', 'Peso-médio'),
('Kevin Aguilar', 'Peso-pena'),
('Omari Akhmedov', 'Peso-médio'),
('Yoshihiro Akiyama', 'Peso-meio-médio'),
('Rostem Akman', 'Peso-meio-médio'),
('Heili Alateng', 'Peso-galo'),
('Junior Albini', 'Peso-pesado'),
('Iuri Alcantara', 'Peso-galo'),
('Hector Aldana', 'Peso-meio-médio'),
('Jose Aldo', 'Peso-galo'),
('Abdul Razak Alhassan', 'Peso-meio-médio'),
('Sultan Aliev', 'Peso-meio-médio'),
('John Allan', 'Peso-meio-pesado'),
('Brendan Allen', 'Peso-médio'),
('Arnold Allen', 'Peso-pena'),
('Thomas Almeida', 'Peso-galo'),
('Eddie Alvarez', 'Peso-leve'),
('Joel Alvarez', 'Peso-leve'),
('Warlley Alves', 'Peso-meio-médio'),
('Makwan Amirkhani', 'Peso-pena'),
('Eryk Anders', 'Peso-médio'),
('Corey Anderson', 'Peso-meio-pesado'),
('Magomed Ankalaev', 'Peso-meio-pesado'),
('Gadzhimurad Antigulov', 'Peso-meio-pesado'),
('Julio Arce', 'Peso-pena'),
('Andrei Arlovski', 'Peso-pesado'),
('Austin Arnett', 'Peso-pena'),
('Joseph Benavidez', 'Peso-mosca'),
('Gabriel Benitez', 'Peso-pena'),
('Ryan Benoit', 'Peso-mosca'),
('Dennis Bermudez', 'Peso-leve'),
('Manny Bermudez', 'Peso-pena'),
('Matt Bessette', 'Peso-pena'),
('Magomed Bibulatov', 'Peso-mosca'),
('Jan Blachowicz', 'Peso-meio-pesado'),
('Curtis Blaydes', 'Peso-pesado'),
('Tim Boetsch', 'Peso-médio'),
('Rogerio Bontorin', 'Peso-mosca'),
('Ray Borg', 'Peso-galo'),
('Tanner Boser', 'Peso-pesado'),
('Sean Brady', 'Peso-meio-médio'),
('David Branch', 'Peso-médio'),
('Martin Bravo', 'Peso-pena'),
('Jarred Brooks', 'Peso-mosca'),
('Randy Brown', 'Peso-meio-médio'),
('Matt Brown', 'Peso-meio-médio'),
('Derek Brunson', 'Peso-médio'),
('Wuliji Buren', 'Peso-galo'),
('Papy Abedi', 'Peso-meio-médio'),
('Thiago Alves', 'Peso-meio-médio'),
('Zubaira Tukhugov', 'Peso-pena'),
('Jessica Aguilar', 'Peso-palha feminino'),
('Jodie Esquibel', 'Peso-palha feminino'),
('Chris Leben', 'Peso-médio'),
('Alejandro Perez', 'Peso-galo'),
('Kenny Florian', 'Peso-pena'),
('Diego Sanchez', 'Peso-meio-médio'),
('Jordan Rinaldi', 'Peso-leve'),
('Glover Teixeira', 'Peso-meio-pesado');

-- O INSERT abaixo utiliza exatamente as colunas existentes em LUTADOR.
INSERT INTO lutador
(nome, altura, peso, envergadura, apelido, id_pais, data_nascimento)
SELECT
    s.nome,
    CASE WHEN s.altura_in IS NULL THEN NULL ELSE ROUND(s.altura_in * 2.54, 2) END,
    CASE WHEN s.peso_lb IS NULL THEN NULL ELSE ROUND(s.peso_lb * 0.45359237, 2) END,
    CASE WHEN s.envergadura_in IS NULL THEN NULL ELSE ROUND(s.envergadura_in * 2.54, 2) END,
    s.apelido,
    p.id_pais,
    s.data_nascimento
FROM stg_lutador s
JOIN pais p ON UPPER(p.sigla) = UPPER(s.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM lutador l WHERE LOWER(l.nome) = LOWER(s.nome)
);

-- 4. EVENTOS: local confirmado; arena não preenchida quando não comprovada.
CREATE TEMP TABLE stg_evento (
    nome VARCHAR(150) NOT NULL,
    data_evento DATE NOT NULL,
    arena VARCHAR(150),
    cidade VARCHAR(100) NOT NULL,
    pais_sigla VARCHAR(10) NOT NULL,
    PRIMARY KEY (nome, data_evento)
) ON COMMIT DROP;

INSERT INTO stg_evento (nome, data_evento, arena, cidade, pais_sigla) VALUES
('UFC 138: Leben vs Munoz', '2011-11-05', NULL, 'Birmingham', 'GBR'),
('UFC Fight Night: Felder vs. Hooker', '2020-02-22', NULL, 'Auckland', 'NZL'),
('UFC Fight Night: Dos Santos vs. Ivanov', '2018-07-14', NULL, 'Boise', 'USA'),
('UFC 116: Lesnar vs Carwin', '2010-07-03', NULL, 'Las Vegas', 'USA'),
('UFC Fight Night: Swanson vs. Ortega', '2017-12-09', NULL, 'Fresno', 'USA'),
('UFC 136: Edgar vs. Maynard 3', '2011-10-08', NULL, 'Houston', 'USA'),
('UFC 60: Hughes vs Gracie', '2006-05-27', NULL, 'Los Angeles', 'USA'),
('UFC Fight Night: Till vs. Masvidal', '2019-03-16', NULL, 'London', 'GBR'),
('UFC 267: Blachowicz vs. Teixeira', '2021-10-30', 'Etihad Arena', 'Abu Dhabi', 'ARE');

INSERT INTO evento (nome, data_evento, arena, id_pais, cidade)
SELECT s.nome, s.data_evento, s.arena, p.id_pais, s.cidade
FROM stg_evento s
JOIN pais p ON UPPER(p.sigla) = UPPER(s.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM evento e
    WHERE LOWER(e.nome) = LOWER(s.nome)
      AND e.data_evento = s.data_evento
);

-- 5. ÁRBITROS: nacionalidade conforme as fontes biográficas consultadas.
CREATE TEMP TABLE stg_arbitro (
    nome VARCHAR(150) PRIMARY KEY,
    pais_sigla VARCHAR(10) NOT NULL,
    data_nascimento DATE
) ON COMMIT DROP;

INSERT INTO stg_arbitro (nome, pais_sigla, data_nascimento) VALUES
('Dan Miragliotta', 'USA', NULL),
('Marc Goddard', 'GBR', NULL),
('Herb Dean', 'USA', '1970-09-30'),
('Josh Rosenthal', 'USA', NULL),
('Steve Mazzagatti', 'USA', NULL),
('Leon Roberts', 'GBR', '1974-05-11');

INSERT INTO arbitro (nome, id_pais, data_nascimento)
SELECT s.nome, p.id_pais, s.data_nascimento
FROM stg_arbitro s
JOIN pais p ON UPPER(p.sigla) = UPPER(s.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM arbitro a WHERE LOWER(a.nome) = LOWER(s.nome)
);

-- 6. TÍTULOS: cinturões das divisões oficiais do UFC.
CREATE TEMP TABLE stg_titulo (
    nome VARCHAR(150) PRIMARY KEY,
    descricao TEXT
) ON COMMIT DROP;

INSERT INTO stg_titulo (nome, descricao) VALUES
('Cinturão UFC - Peso-palha feminino', 'Título da divisão feminina peso-palha.'),
('Cinturão UFC - Peso-mosca masculino', 'Título da divisão masculina peso-mosca.'),
('Cinturão UFC - Peso-mosca feminino', 'Título da divisão feminina peso-mosca.'),
('Cinturão UFC - Peso-galo masculino', 'Título da divisão masculina peso-galo.'),
('Cinturão UFC - Peso-galo feminino', 'Título da divisão feminina peso-galo.'),
('Cinturão UFC - Peso-pena masculino', 'Título da divisão masculina peso-pena.'),
('Cinturão UFC - Peso-pena feminino', 'Título da divisão feminina peso-pena.'),
('Cinturão UFC - Peso-leve masculino', 'Título da divisão masculina peso-leve.'),
('Cinturão UFC - Peso-meio-médio masculino', 'Título da divisão masculina peso-meio-médio.'),
('Cinturão UFC - Peso-médio masculino', 'Título da divisão masculina peso-médio.'),
('Cinturão UFC - Peso-meio-pesado masculino', 'Título da divisão masculina peso-meio-pesado.'),
('Cinturão UFC - Peso-pesado masculino', 'Título da divisão masculina peso-pesado.');

INSERT INTO titulo (nome, descricao)
SELECT s.nome, s.descricao
FROM stg_titulo s
WHERE NOT EXISTS (
    SELECT 1 FROM titulo t WHERE LOWER(t.nome) = LOWER(s.nome)
);

-- 7. LUTAS: 9 combates reais selecionados, com evento, categoria e árbitro.
CREATE TEMP TABLE stg_luta (
    source_key VARCHAR(30) PRIMARY KEY,
    evento_nome VARCHAR(150) NOT NULL,
    data_luta DATE NOT NULL,
    lutador_1 VARCHAR(150) NOT NULL,
    resultado_1 VARCHAR(20) NOT NULL,
    lutador_2 VARCHAR(150) NOT NULL,
    resultado_2 VARCHAR(20) NOT NULL,
    categoria_nome VARCHAR(100) NOT NULL,
    metodo VARCHAR(100),
    duracao INTERVAL,
    num_rounds SMALLINT NOT NULL,
    arbitro_nome VARCHAR(150) NOT NULL
) ON COMMIT DROP;

INSERT INTO stg_luta VALUES
('f001', 'UFC 138: Leben vs Munoz', '2011-11-05', 'Papy Abedi', 'DERROTA', 'Thiago Alves', 'VITORIA', 'Peso-meio-médio', 'Finalização', '00:03:32', 3, 'Dan Miragliotta'),
('f002', 'UFC Fight Night: Felder vs. Hooker', '2020-02-22', 'Kevin Aguilar', 'DERROTA', 'Zubaira Tukhugov', 'VITORIA', 'Peso-pena', 'KO/TKO', '00:03:21', 3, 'Marc Goddard'),
('f003', 'UFC Fight Night: Dos Santos vs. Ivanov', '2018-07-14', 'Jessica Aguilar', 'VITORIA', 'Jodie Esquibel', 'DERROTA', 'Peso-palha feminino', 'Decisão Unânime', '00:15:00', 3, 'Herb Dean'),
('f004', 'UFC 116: Lesnar vs Carwin', '2010-07-03', 'Chris Leben', 'VITORIA', 'Yoshihiro Akiyama', 'DERROTA', 'Peso-médio', 'Finalização', '00:14:40', 3, 'Herb Dean'),
('f005', 'UFC Fight Night: Swanson vs. Ortega', '2017-12-09', 'Iuri Alcantara', 'DERROTA', 'Alejandro Perez', 'VITORIA', 'Peso-galo', 'Decisão Unânime', '00:15:00', 3, 'Josh Rosenthal'),
('f006', 'UFC 136: Edgar vs. Maynard 3', '2011-10-08', 'Jose Aldo', 'VITORIA', 'Kenny Florian', 'DERROTA', 'Peso-pena', 'Decisão Unânime', '00:25:00', 5, 'Dan Miragliotta'),
('f007', 'UFC 60: Hughes vs Gracie', '2006-05-27', 'Diego Sanchez', 'VITORIA', 'John Alessio', 'DERROTA', 'Peso-meio-médio', 'Decisão Unânime', '00:15:00', 3, 'Steve Mazzagatti'),
('f008', 'UFC Fight Night: Till vs. Masvidal', '2019-03-16', 'Arnold Allen', 'VITORIA', 'Jordan Rinaldi', 'DERROTA', 'Peso-pena', 'Decisão Unânime', '00:15:00', 3, 'Leon Roberts'),
('f009', 'UFC 267: Blachowicz vs. Teixeira', '2021-10-30', 'Glover Teixeira', 'VITORIA', 'Jan Blachowicz', 'DERROTA', 'Peso-meio-pesado', 'Finalização', '00:08:02', 5, 'Marc Goddard');

-- Mapeia apenas lutas ainda não cadastradas. Os dois participantes fazem parte
-- da verificação para evitar duplicação mesmo que o script seja executado de novo.
CREATE TEMP TABLE stg_luta_map ON COMMIT DROP AS
SELECT
    s.source_key,
    NEXTVAL(PG_GET_SERIAL_SEQUENCE('public.luta', 'id_luta')::REGCLASS)::INTEGER AS id_luta
FROM stg_luta s
JOIN evento e
  ON LOWER(e.nome) = LOWER(s.evento_nome) AND e.data_evento = s.data_luta
JOIN categoria c
  ON LOWER(c.nome) = LOWER(s.categoria_nome)
JOIN arbitro a
  ON LOWER(a.nome) = LOWER(s.arbitro_nome)
JOIN lutador l1
  ON LOWER(l1.nome) = LOWER(s.lutador_1)
JOIN lutador l2
  ON LOWER(l2.nome) = LOWER(s.lutador_2)
WHERE NOT EXISTS (
    SELECT 1
    FROM luta l
    JOIN participacao p1 ON p1.id_luta = l.id_luta AND p1.id_lutador = l1.id_lutador
    JOIN participacao p2 ON p2.id_luta = l.id_luta AND p2.id_lutador = l2.id_lutador
    WHERE l.id_evento = e.id_evento
      AND l.id_categoria = c.id_categoria
      AND l.id_arbitro = a.id_arbitro
      AND l.data_luta = s.data_luta
);

INSERT INTO luta
(id_luta, metodo_finalizacao, duracao, num_rounds, data_luta,
 peso_combinado, id_evento, id_categoria, id_arbitro)
SELECT
    m.id_luta,
    s.metodo,
    s.duracao,
    s.num_rounds,
    s.data_luta,
    NULL,
    e.id_evento,
    c.id_categoria,
    a.id_arbitro
FROM stg_luta_map m
JOIN stg_luta s ON s.source_key = m.source_key
JOIN evento e
  ON LOWER(e.nome) = LOWER(s.evento_nome) AND e.data_evento = s.data_luta
JOIN categoria c
  ON LOWER(c.nome) = LOWER(s.categoria_nome)
JOIN arbitro a
  ON LOWER(a.nome) = LOWER(s.arbitro_nome);

-- 8. PARTICIPAÇÕES: um registro para cada atleta em cada luta.
INSERT INTO participacao (id_luta, id_lutador, resultado, favorito)
SELECT m.id_luta, l.id_lutador, s.resultado_1, FALSE
FROM stg_luta_map m
JOIN stg_luta s ON s.source_key = m.source_key
JOIN lutador l ON LOWER(l.nome) = LOWER(s.lutador_1)
WHERE NOT EXISTS (
    SELECT 1 FROM participacao p
    WHERE p.id_luta = m.id_luta AND p.id_lutador = l.id_lutador
)
UNION ALL
SELECT m.id_luta, l.id_lutador, s.resultado_2, FALSE
FROM stg_luta_map m
JOIN stg_luta s ON s.source_key = m.source_key
JOIN lutador l ON LOWER(l.nome) = LOWER(s.lutador_2)
WHERE NOT EXISTS (
    SELECT 1 FROM participacao p
    WHERE p.id_luta = m.id_luta AND p.id_lutador = l.id_lutador
);

-- 9. LUTADOR_CATEGORIA: relacionamento N:N entre LUTADOR e CATEGORIA.
INSERT INTO lutador_categoria (id_lutador, id_categoria)
SELECT l.id_lutador, c.id_categoria
FROM stg_lutador_categoria s
JOIN lutador l ON LOWER(l.nome) = LOWER(s.nome_lutador)
JOIN categoria c ON LOWER(c.nome) = LOWER(s.categoria_nome)
ON CONFLICT (id_lutador, id_categoria) DO NOTHING;

-- Complementa o histórico de categorias com as divisões verificadas nas lutas
-- deste lote. Cada participante recebe a categoria daquela luta.
INSERT INTO lutador_categoria (id_lutador, id_categoria)
SELECT pares.id_lutador, c.id_categoria
FROM stg_luta s
JOIN categoria c ON LOWER(c.nome) = LOWER(s.categoria_nome)
CROSS JOIN LATERAL (
    SELECT l1.id_lutador
    FROM lutador l1
    WHERE LOWER(l1.nome) = LOWER(s.lutador_1)
    UNION
    SELECT l2.id_lutador
    FROM lutador l2
    WHERE LOWER(l2.nome) = LOWER(s.lutador_2)
) AS pares
ON CONFLICT (id_lutador, id_categoria) DO NOTHING;

-- 10. CONQUISTA_DE_TITULO: reinado confirmado de Glover Teixeira.
-- Venceu o cinturão em 30/10/2021 no UFC 267 e o perdeu em 11/06/2022.
INSERT INTO conquista_de_titulo
(id_lutador, id_titulo, data_perda, data_conquista)
SELECT l.id_lutador, t.id_titulo, DATE '2022-06-11', DATE '2021-10-30'
FROM lutador l
JOIN titulo t ON LOWER(t.nome) = LOWER('Cinturão UFC - Peso-meio-pesado masculino')
WHERE LOWER(l.nome) = LOWER('Glover Teixeira')
  AND NOT EXISTS (
      SELECT 1 FROM conquista_de_titulo ct
      WHERE ct.id_lutador = l.id_lutador AND ct.id_titulo = t.id_titulo
  );

-- 11. ODD: nenhuma linha adicionada nesta carga.
-- A fonte de odds consultada disponibiliza valores agregados, sem identificar
-- sempre a casa de apostas de cada odd. Não preencher casa_aposta com um
-- agregador seria atribuir uma informação incorreta.

COMMIT;

-- ============================================================
-- CONFERÊNCIA DA CARGA
-- ============================================================
SELECT 'pais' AS tabela, COUNT(*) AS total FROM pais
UNION ALL SELECT 'lutador', COUNT(*) FROM lutador
UNION ALL SELECT 'categoria', COUNT(*) FROM categoria
UNION ALL SELECT 'evento', COUNT(*) FROM evento
UNION ALL SELECT 'arbitro', COUNT(*) FROM arbitro
UNION ALL SELECT 'luta', COUNT(*) FROM luta
UNION ALL SELECT 'participacao', COUNT(*) FROM participacao
UNION ALL SELECT 'odd', COUNT(*) FROM odd
UNION ALL SELECT 'titulo', COUNT(*) FROM titulo
UNION ALL SELECT 'conquista_de_titulo', COUNT(*) FROM conquista_de_titulo
UNION ALL SELECT 'lutador_categoria', COUNT(*) FROM lutador_categoria
ORDER BY tabela;

-- Conferência específica: categorias associadas a cada lutador.
SELECT
    lu.nome AS lutador,
    c.nome AS categoria
FROM lutador_categoria lc
JOIN lutador lu ON lu.id_lutador = lc.id_lutador
JOIN categoria c ON c.id_categoria = lc.id_categoria
ORDER BY lu.nome, c.nome;

-- Exemplo de conferência de relacionamentos entre luta, evento, árbitro e atleta:
SELECT
    e.nome AS evento,
    l.data_luta,
    cat.nome AS categoria,
    arb.nome AS arbitro,
    lut.nome AS lutador,
    p.resultado
FROM luta l
JOIN evento e ON e.id_evento = l.id_evento
JOIN categoria cat ON cat.id_categoria = l.id_categoria
JOIN arbitro arb ON arb.id_arbitro = l.id_arbitro
JOIN participacao p ON p.id_luta = l.id_luta
JOIN lutador lut ON lut.id_lutador = p.id_lutador
WHERE e.nome IN (
    'UFC 138: Leben vs Munoz',
    'UFC Fight Night: Felder vs. Hooker',
    'UFC 267: Blachowicz vs. Teixeira'
)
ORDER BY l.data_luta, e.nome, lut.nome;


SELECT
    l.id_luta,
    e.nome AS evento,
    l.data_luta,
    COUNT(p.id_lutador) AS quantidade_participantes

FROM luta l

JOIN evento e
    ON e.id_evento = l.id_evento

LEFT JOIN participacao p
    ON p.id_luta = l.id_luta

GROUP BY
    l.id_luta,
    e.nome,
    l.data_luta

ORDER BY l.data_luta;

-- Inserir países que ainda não existem.

INSERT INTO pais (nome, sigla)
SELECT 'Suíça', 'CHE'
WHERE NOT EXISTS (
    SELECT 1 FROM pais WHERE sigla = 'CHE'
);

INSERT INTO pais (nome, sigla)
SELECT 'França', 'FRA'
WHERE NOT EXISTS (
    SELECT 1 FROM pais WHERE sigla = 'FRA'
);

-- Inserir árbitros que ainda não existem
INSERT INTO arbitro (nome, id_pais)
SELECT 'Jason Herzog', p.id_pais
FROM pais p
WHERE p.sigla = 'USA'
AND NOT EXISTS (
    SELECT 1 FROM arbitro
    WHERE nome = 'Jason Herzog'
);


INSERT INTO arbitro (nome, id_pais)
SELECT 'Daniel Movahedi', p.id_pais
FROM pais p
WHERE p.sigla = 'ENG'
AND NOT EXISTS (
    SELECT 1 FROM arbitro
    WHERE nome = 'Daniel Movahedi'
);


INSERT INTO arbitro (nome, id_pais)
SELECT 'Vyacheslav Kiselev', p.id_pais
FROM pais p
WHERE p.sigla = 'RUS'
AND NOT EXISTS (
    SELECT 1 FROM arbitro
    WHERE nome = 'Vyacheslav Kiselev'
);

-- Inserção de novos lutadores.
-- Os dados físicos e apelidos não informados ficam NULL.
-- O id_pais é obtido pela sigla cadastrada na tabela PAIS.

INSERT INTO lutador (nome, id_pais)

SELECT dados.nome, p.id_pais

FROM (VALUES
    ('Petr Yan', 'RUS'),
    ('Cory Sandhagen', 'USA'),
    ('Islam Makhachev', 'RUS'),
    ('Dan Hooker', 'NZL'),
    ('Alexander Volkov', 'RUS'),
    ('Marcin Tybura', 'POL'),
    ('Khamzat Chimaev', 'RUS'),
    ('Li Jingliang', 'CHN'),
    ('Volkan Oezdemir', 'CHE'),
    ('Amanda Ribas', 'BRA'),
    ('Virna Jandiroba', 'BRA'),
    ('Ricardo Ramos', 'BRA'),
    ('Albert Duraev', 'RUS'),
    ('Roman Kopylov', 'RUS'),
    ('Elizeu Zaleski dos Santos', 'BRA'),
    ('Benoit Saint Denis', 'FRA'),
    ('Michal Oleksiejczuk', 'POL'),
    ('Shamil Gamzatov', 'RUS'),
    ('Lerone Murphy', 'ENG'),
    ('Andre Petroski', 'USA'),
    ('Yaozong Hu', 'CHN'),
    ('Tagir Ulanbekov', 'RUS'),
    ('Allan Nascimento', 'BRA')

) AS dados(nome, sigla_pais)

JOIN pais p
    ON p.sigla = dados.sigla_pais

WHERE NOT EXISTS (
    SELECT 1
    FROM lutador l
    WHERE LOWER(l.nome) = LOWER(dados.nome)
);

INSERT INTO evento (
    nome,
    data_evento,
    arena,
    id_pais,
    cidade
)

UPDATE lutador AS l

SET
    altura = COALESCE(l.altura, d.altura),
    peso = COALESCE(l.peso, d.peso),
    envergadura = COALESCE(l.envergadura, d.envergadura),
    apelido = COALESCE(l.apelido, d.apelido),
    data_nascimento = COALESCE(
        l.data_nascimento,
        d.data_nascimento
    )

FROM (VALUES

    ('Petr Yan', 171.45, 61.23, 170.18,
     'No Mercy', DATE '1993-02-11'),

    ('Cory Sandhagen', 180.34, 61.23, 177.80,
     'The Sandman', DATE '1992-04-20'),

    ('Islam Makhachev', 177.80, 77.11, 179.07,
     NULL, DATE '1991-10-27'),

    ('Dan Hooker', 182.88, 70.31, 190.50,
     'The Hangman', DATE '1990-02-13'),

    ('Alexander Volkov', 200.66, 108.86, 203.20,
     'Drago', DATE '1988-10-24'),

    ('Marcin Tybura', 190.50, 108.86, 198.12,
     'Tybur', DATE '1985-11-09'),

    ('Khamzat Chimaev', 187.96, 83.91, 190.50,
     'Borz', DATE '1994-05-01'),

    ('Li Jingliang', 182.88, 77.11, 181.61,
     'The Leech', DATE '1988-03-20'),

    ('Volkan Oezdemir', 187.96, 92.99, 190.50,
     'No Time', DATE '1989-09-19'),

    ('Amanda Ribas', 162.56, 52.62, 167.64,
     'Amandinha', DATE '1993-08-26'),

    ('Virna Jandiroba', 160.02, 52.16, 162.56,
     'Carcará', DATE '1988-05-30'),

    ('Ricardo Ramos', 175.26, 66.22, 182.88,
     'Carcacinha', DATE '1995-08-01'),

    ('Albert Duraev', 180.34, 83.91, 190.50,
     'Machete', DATE '1989-01-05'),

    ('Roman Kopylov', 182.88, 83.91, 190.50,
     NULL, DATE '1992-05-04'),

    ('Elizeu Zaleski dos Santos', 180.34, 77.11, 185.42,
     'Capoeira', DATE '1986-11-12'),

    ('Benoit Saint Denis', 180.34, 70.31, 185.42,
     'God of War', DATE '1995-12-18'),

    ('Michal Oleksiejczuk', 182.88, 83.91, 187.96,
     'Hussar', DATE '1995-02-22'),

    ('Shamil Gamzatov', 187.96, 92.99, 193.04,
     'Umar', DATE '1990-08-09'),

    ('Lerone Murphy', 175.26, 65.77, 186.69,
     'The Miracle', DATE '1991-07-22'),

    ('Andre Petroski', 182.88, 83.91, 185.42,
     NULL, DATE '1991-06-12'),

    ('Yaozong Hu', 190.50, 83.91, 182.88,
     'Totoro', DATE '1995-04-07'),

    ('Tagir Ulanbekov', 170.18, 56.70, 177.80,
     NULL, DATE '1991-07-08'),

    ('Allan Nascimento', 173.99, 56.70, 176.53,
     'Puro Osso', DATE '1991-09-11')

) AS d(
    nome,
    altura,
    peso,
    envergadura,
    apelido,
    data_nascimento
)

WHERE LOWER(l.nome) = LOWER(d.nome);

-- Inserir as lutas do UFC 267.
-- duracao representa o tempo total decorrido da luta.
-- num_rounds representa a quantidade de rounds programados.

INSERT INTO luta (
    metodo_finalizacao,
    duracao,
    num_rounds,
    data_luta,
    peso_combinado,
    id_evento,
    id_categoria,
    id_arbitro
)

SELECT
    dados.metodo,
    dados.duracao::INTERVAL,
    dados.num_rounds,
    DATE '2021-10-30',
    NULL,
    e.id_evento,
    c.id_categoria,
    a.id_arbitro

FROM (VALUES

    ('Petr Yan', 'Cory Sandhagen',
     'Peso-galo', 'Jason Herzog',
     'Decisão Unânime', '25 minutes', 5),

    ('Islam Makhachev', 'Dan Hooker',
     'Peso-leve', 'Daniel Movahedi',
     'Finalização (Kimura)', '2 minutes 25 seconds', 3),

    ('Alexander Volkov', 'Marcin Tybura',
     'Peso-pesado', 'Marc Goddard',
     'Decisão Unânime', '15 minutes', 3),

    ('Khamzat Chimaev', 'Li Jingliang',
     'Peso-meio-médio', 'Jason Herzog',
     'Finalização (Mata-leão)', '3 minutes 16 seconds', 3),

    ('Magomed Ankalaev', 'Volkan Oezdemir',
     'Peso-meio-pesado', 'Marc Goddard',
     'Decisão Unânime', '15 minutes', 3),

    ('Amanda Ribas', 'Virna Jandiroba',
     'Peso-palha feminino', 'Daniel Movahedi',
     'Decisão Unânime', '15 minutes', 3),

    ('Zubaira Tukhugov', 'Ricardo Ramos',
     'Peso-pena', 'Marc Goddard',
     'Decisão Unânime', '15 minutes', 3),

    ('Albert Duraev', 'Roman Kopylov',
     'Peso-médio', 'Jason Herzog',
     'Decisão Unânime', '15 minutes', 3),

    ('Elizeu Zaleski dos Santos', 'Benoit Saint Denis',
     'Peso-meio-médio', 'Vyacheslav Kiselev',
     'Decisão Unânime', '15 minutes', 3),

    ('Michal Oleksiejczuk', 'Shamil Gamzatov',
     'Peso-meio-pesado', 'Daniel Movahedi',
     'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3),

    ('Lerone Murphy', 'Makwan Amirkhani',
     'Peso-pena', 'Marc Goddard',
     'Nocaute (Joelhada)', '5 minutes 14 seconds', 3),

    ('Andre Petroski', 'Yaozong Hu',
     'Peso-médio', 'Jason Herzog',
     'Finalização (Katagatame)', '14 minutes 46 seconds', 3),

    ('Tagir Ulanbekov', 'Allan Nascimento',
     'Peso-mosca', 'Daniel Movahedi',
     'Decisão Dividida', '15 minutes', 3)

) AS dados(
    lutador_1,
    lutador_2,
    categoria,
    arbitro,
    metodo,
    duracao,
    num_rounds
)

JOIN evento e
    ON e.nome = 'UFC 267: Blachowicz vs. Teixeira'
    AND e.data_evento = DATE '2021-10-30'

JOIN categoria c
    ON c.nome = dados.categoria

JOIN arbitro a
    ON a.nome = dados.arbitro

WHERE EXISTS (
    SELECT 1 FROM lutador l
    WHERE LOWER(l.nome) = LOWER(dados.lutador_1)
)

AND EXISTS (
    SELECT 1 FROM lutador l
    WHERE LOWER(l.nome) = LOWER(dados.lutador_2)
)

AND NOT EXISTS (
    SELECT 1
    FROM luta l

    WHERE l.id_evento = e.id_evento
      AND l.id_categoria = c.id_categoria
      AND l.id_arbitro = a.id_arbitro
      AND l.data_luta = DATE '2021-10-30'
      AND l.metodo_finalizacao = dados.metodo
      AND l.duracao = dados.duracao::INTERVAL
      AND l.num_rounds = dados.num_rounds
);

-- Inserir os participantes e seus resultados.

INSERT INTO participacao (
    id_luta,
    id_lutador,
    resultado,
    favorito
)

SELECT
    l.id_luta,
    lu.id_lutador,
    dados.resultado,
    FALSE

FROM (VALUES

    ('Petr Yan', 'VITORIA', 'Peso-galo',
     'Jason Herzog', 'Decisão Unânime', '25 minutes', 5),

    ('Cory Sandhagen', 'DERROTA', 'Peso-galo',
     'Jason Herzog', 'Decisão Unânime', '25 minutes', 5),

    ('Islam Makhachev', 'VITORIA', 'Peso-leve',
     'Daniel Movahedi', 'Finalização (Kimura)', '2 minutes 25 seconds', 3),

    ('Dan Hooker', 'DERROTA', 'Peso-leve',
     'Daniel Movahedi', 'Finalização (Kimura)', '2 minutes 25 seconds', 3),

    ('Alexander Volkov', 'VITORIA', 'Peso-pesado',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Marcin Tybura', 'DERROTA', 'Peso-pesado',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Khamzat Chimaev', 'VITORIA', 'Peso-meio-médio',
     'Jason Herzog', 'Finalização (Mata-leão)', '3 minutes 16 seconds', 3),

    ('Li Jingliang', 'DERROTA', 'Peso-meio-médio',
     'Jason Herzog', 'Finalização (Mata-leão)', '3 minutes 16 seconds', 3),

    ('Magomed Ankalaev', 'VITORIA', 'Peso-meio-pesado',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Volkan Oezdemir', 'DERROTA', 'Peso-meio-pesado',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Amanda Ribas', 'VITORIA', 'Peso-palha feminino',
     'Daniel Movahedi', 'Decisão Unânime', '15 minutes', 3),

    ('Virna Jandiroba', 'DERROTA', 'Peso-palha feminino',
     'Daniel Movahedi', 'Decisão Unânime', '15 minutes', 3),

    ('Zubaira Tukhugov', 'VITORIA', 'Peso-pena',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Ricardo Ramos', 'DERROTA', 'Peso-pena',
     'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),

    ('Albert Duraev', 'VITORIA', 'Peso-médio',
     'Jason Herzog', 'Decisão Unânime', '15 minutes', 3),

    ('Roman Kopylov', 'DERROTA', 'Peso-médio',
     'Jason Herzog', 'Decisão Unânime', '15 minutes', 3),

    ('Elizeu Zaleski dos Santos', 'VITORIA', 'Peso-meio-médio',
     'Vyacheslav Kiselev', 'Decisão Unânime', '15 minutes', 3),

    ('Benoit Saint Denis', 'DERROTA', 'Peso-meio-médio',
     'Vyacheslav Kiselev', 'Decisão Unânime', '15 minutes', 3),

    ('Michal Oleksiejczuk', 'VITORIA', 'Peso-meio-pesado',
     'Daniel Movahedi', 'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3),

    ('Shamil Gamzatov', 'DERROTA', 'Peso-meio-pesado',
     'Daniel Movahedi', 'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3),

    ('Lerone Murphy', 'VITORIA', 'Peso-pena',
     'Marc Goddard', 'Nocaute (Joelhada)', '5 minutes 14 seconds', 3),

    ('Makwan Amirkhani', 'DERROTA', 'Peso-pena',
     'Marc Goddard', 'Nocaute (Joelhada)', '5 minutes 14 seconds', 3),

    ('Andre Petroski', 'VITORIA', 'Peso-médio',
     'Jason Herzog', 'Finalização (Katagatame)', '14 minutes 46 seconds', 3),

    ('Yaozong Hu', 'DERROTA', 'Peso-médio',
     'Jason Herzog', 'Finalização (Katagatame)', '14 minutes 46 seconds', 3),

    ('Tagir Ulanbekov', 'VITORIA', 'Peso-mosca',
     'Daniel Movahedi', 'Decisão Dividida', '15 minutes', 3),

    ('Allan Nascimento', 'DERROTA', 'Peso-mosca',
     'Daniel Movahedi', 'Decisão Dividida', '15 minutes', 3)

) AS dados(
    nome_lutador,
    resultado,
    categoria,
    arbitro,
    metodo,
    duracao,
    num_rounds
)

JOIN lutador lu
    ON LOWER(lu.nome) = LOWER(dados.nome_lutador)

JOIN evento e
    ON e.nome = 'UFC 267: Blachowicz vs. Teixeira'
    AND e.data_evento = DATE '2021-10-30'

JOIN categoria c
    ON c.nome = dados.categoria

JOIN arbitro a
    ON a.nome = dados.arbitro

JOIN luta l
    ON l.id_evento = e.id_evento
    AND l.id_categoria = c.id_categoria
    AND l.id_arbitro = a.id_arbitro
    AND l.metodo_finalizacao = dados.metodo
    AND l.duracao = dados.duracao::INTERVAL
    AND l.num_rounds = dados.num_rounds

WHERE NOT EXISTS (
    SELECT 1
    FROM participacao p
    WHERE p.id_luta = l.id_luta
      AND p.id_lutador = lu.id_lutador
);

