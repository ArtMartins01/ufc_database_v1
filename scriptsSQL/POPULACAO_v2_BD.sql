BEGIN;

-- ------------------------------------------------------------
-- 1. PAÍSES
-- Inclui os países necessários aos lutadores, árbitros e eventos.
-- ------------------------------------------------------------
INSERT INTO pais (nome, sigla)
SELECT dados.nome, dados.sigla
FROM (VALUES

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
    ('Emirados Árabes Unidos', 'ARE'),
    ('Suíça', 'CHE'),
    ('França', 'FRA'),
    ('Armênia', 'ARM'),
    ('Irlanda', 'IRL'),
    ('Equador', 'ECU'),
    ('Austrália', 'AUS'),
    ('África do Sul', 'ZAF'),
    ('Azerbaijão', 'AZE'),
    ('Cazaquistão', 'KAZ'),
    ('Itália', 'ITA'),
    ('Países Baixos', 'NLD'),
    ('Argentina', 'ARG'),
    ('Cuba', 'CUB')

) AS dados(nome, sigla)
WHERE NOT EXISTS (
    SELECT 1
    FROM pais p
    WHERE UPPER(p.sigla) = UPPER(dados.sigla)
);

-- ------------------------------------------------------------
-- 2. CATEGORIAS
-- Divisões com limite de peso conhecido.
-- ------------------------------------------------------------
INSERT INTO categoria (nome, peso_limite, descricao)
SELECT dados.nome, dados.peso_limite, dados.descricao
FROM (VALUES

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
    ('Peso-pesado', 120.2, 'Divisão até 265 lb (aprox. 120,2 kg).')

) AS dados(nome, peso_limite, descricao)
WHERE NOT EXISTS (
    SELECT 1 FROM categoria c
    WHERE LOWER(c.nome) = LOWER(dados.nome)
);

-- ------------------------------------------------------------
-- 3. LUTADORES DO PRIMEIRO LOTE
-- A fonte fornece altura/envergadura em polegadas e peso em libras.
-- As conversões são feitas no INSERT: polegadas * 2,54; libras * 0,45359237.
-- A sigla é usada apenas para localizar o id_pais. A tabela LUTADOR recebe id_pais.
-- ------------------------------------------------------------
INSERT INTO lutador
(nome, altura, peso, envergadura, apelido, id_pais, data_nascimento)
SELECT
    dados.nome,
    CASE WHEN dados.altura_in IS NULL THEN NULL ELSE ROUND(dados.altura_in * 2.54, 2) END,
    CASE WHEN dados.peso_lb IS NULL THEN NULL ELSE ROUND(dados.peso_lb * 0.45359237, 2) END,
    CASE WHEN dados.envergadura_in IS NULL THEN NULL ELSE ROUND(dados.envergadura_in * 2.54, 2) END,
    dados.apelido,
    p.id_pais,
    dados.data_nascimento
FROM (VALUES

    ('Shamil Abdurakhimov', 'Abrek', 75, 254, 76, 'RUS', DATE '1981-09-02'),
    ('Ricardo Abreu', 'Demente', 71, 184, 73, 'BRA', DATE '1984-04-27'),
    ('Klidson Abreu', 'White Bear', 74, 205, NULL, 'BRA', DATE '1992-12-24'),
    ('Juan Adams', 'The Kraken', 77, 265, 81, 'USA', DATE '1992-01-16'),
    ('Israel Adesanya', 'The Last Stylebender', 76, 185, 80, 'NGR', DATE '1989-07-22'),
    ('Kevin Aguilar', 'Angel of Death', 67, 145, 72, 'USA', DATE '1988-09-07'),
    ('Omari Akhmedov', 'Wolverine', 72, 185, 73, 'RUS', DATE '1987-10-12'),
    ('Yoshihiro Akiyama', 'Sexyama', 70, 169, 73.5, 'JPN', DATE '1975-07-29'),
    ('Rostem Akman', NULL, 70, 170, 72, 'SWE', DATE '1991-12-19'),
    ('Heili Alateng', 'The Mongolian Knight', 65, 135, 66.5, 'CHN', DATE '1991-12-14'),
    ('Junior Albini', 'Baby', 75, 264, 74, 'BRA', DATE '1991-03-15'),
    ('Iuri Alcantara', 'Marajo', 69, 135, 71, 'BRA', DATE '1980-08-04'),
    ('Hector Aldana', 'El Charro', 71, 170, 72.5, 'MEX', DATE '1988-08-17'),
    ('Jose Aldo', NULL, 67, 135, 70, 'BRA', DATE '1986-09-09'),
    ('Abdul Razak Alhassan', NULL, 70, 170, 73, 'GHA', DATE '1985-08-11'),
    ('Sultan Aliev', NULL, 71, 170, 74.5, 'RUS', DATE '1984-09-17'),
    ('John Allan', NULL, 73, 205, 75, 'BRA', DATE '1993-02-22'),
    ('Brendan Allen', 'All In', 74, 185, 77, 'USA', DATE '1995-12-28'),
    ('Arnold Allen', 'Almighty', 68, 145, 70, 'ENG', DATE '1994-01-22'),
    ('Thomas Almeida', 'Thominhas', 67, 145, 70, 'BRA', DATE '1991-07-31'),
    ('Eddie Alvarez', 'The Underground King', 69, 155, 69, 'USA', DATE '1984-11-04'),
    ('Joel Alvarez', 'El Fenomeno', 74, 155, NULL, 'ESP', DATE '1993-03-02'),
    ('Warlley Alves', NULL, 71, 170, 72, 'BRA', DATE '1991-01-04'),
    ('Makwan Amirkhani', NULL, 70, 145, 72, 'FIN', DATE '1988-11-08'),
    ('Eryk Anders', NULL, 73, 185, 75, 'USA', DATE '1987-04-21'),
    ('Corey Anderson', NULL, 75, 205, 79, 'USA', DATE '1989-09-22'),
    ('Magomed Ankalaev', NULL, 75, 205, 75, 'RUS', DATE '1992-02-06'),
    ('Gadzhimurad Antigulov', NULL, 71, 205, 70.5, 'RUS', DATE '1987-02-09'),
    ('Julio Arce', NULL, 67, 145, 70, 'USA', DATE '1989-10-27'),
    ('Andrei Arlovski', 'The Pit Bull', 75, 240, 77, 'BLR', DATE '1979-02-04'),
    ('Austin Arnett', 'Golden Boy', 72, 145, 72, 'USA', DATE '1991-10-22'),
    ('Joseph Benavidez', NULL, 64, 125, 65, 'USA', DATE '1984-07-31'),
    ('Gabriel Benitez', 'Moggly', 68, 145, 71, 'MEX', DATE '1988-06-15'),
    ('Ryan Benoit', 'Baby Face', 65, 125, 68.5, 'USA', DATE '1989-08-25'),
    ('Dennis Bermudez', 'The Menace', 66, 155, 66, 'USA', DATE '1986-12-13'),
    ('Manny Bermudez', 'The Bermudez Triangle', 70, 145, 71.5, 'USA', DATE '1994-07-16'),
    ('Matt Bessette', 'The Mangler', 70, 145, 70.5, 'USA', DATE '1984-12-28'),
    ('Magomed Bibulatov', 'Chaborz', 65, 125, 66.5, 'RUS', DATE '1988-08-22'),
    ('Jan Blachowicz', NULL, 74, 205, 78, 'POL', DATE '1983-02-24'),
    ('Curtis Blaydes', 'Razor', 76, 265, 80, 'USA', DATE '1991-02-18'),
    ('Tim Boetsch', 'The Barbarian', 72, 185, 74, 'USA', DATE '1981-01-28'),
    ('Rogerio Bontorin', NULL, 65, 125, 67, 'BRA', DATE '1992-04-25'),
    ('Ray Borg', 'The Tazmexican Devil', 64, 135, 63, 'USA', DATE '1993-08-04'),
    ('Tanner Boser', 'The Bulldozer', 74, 265, 75.5, 'CAN', DATE '1991-08-02'),
    ('Sean Brady', NULL, 70, 170, 73.5, 'USA', DATE '1992-11-23'),
    ('David Branch', NULL, 73, 185, 78, 'USA', DATE '1981-09-26'),
    ('Martin Bravo', 'El Toro', 68, 145, 71.5, 'MEX', DATE '1993-09-21'),
    ('Jarred Brooks', 'The Monkey God', 63, 125, 62, 'USA', DATE '1993-05-02'),
    ('Randy Brown', 'Rudeboy', 75, 170, 78, 'JAM', DATE '1990-07-08'),
    ('Matt Brown', 'The Immortal', 72, 170, 75, 'USA', DATE '1982-01-05'),
    ('Derek Brunson', NULL, 73, 185, 77, 'USA', DATE '1984-01-04'),
    ('Wuliji Buren', 'Beast Master', 69, 135, 69, 'CHN', DATE '1989-03-01'),
    ('Papy Abedi', 'Makambo', 71, 185, 74, 'SWE', DATE '1978-06-30'),
    ('Thiago Alves', 'Pitbull', 69, 170, 70, 'BRA', DATE '1983-10-03'),
    ('Zubaira Tukhugov', 'Warrior', 68, 145, 68, 'RUS', DATE '1991-01-15'),
    ('Jessica Aguilar', 'Jag', 63, 115, 63, 'USA', DATE '1982-05-08'),
    ('Jodie Esquibel', NULL, 63, 115, 64, 'USA', DATE '1986-05-07'),
    ('Chris Leben', 'The Crippler', 71, 185, 74, 'USA', DATE '1980-07-21'),
    ('Alejandro Perez', 'Turbo', 66, 135, 67, 'MEX', DATE '1989-09-02'),
    ('Kenny Florian', 'KenFlo', 70, 145, 74, 'USA', DATE '1976-05-26'),
    ('Diego Sanchez', 'Nightmare', 70, 170, 72, 'USA', DATE '1981-12-31'),
    ('John Alessio', NULL, NULL, NULL, NULL, 'CAN', DATE '1979-07-05'),
    ('Jordan Rinaldi', NULL, 70, 155, 72, 'USA', DATE '1987-09-25'),
    ('Glover Teixeira', NULL, 74, 205, 76, 'BRA', DATE '1979-10-28'),
    ('Justin Gaethje', 'The Highlight', 71, 155, 70, 'USA', DATE '1988-11-14'),
    ('Ilia Topuria', 'El Matador', 67, 155, 69, 'ESP', DATE '1997-01-21'),
    ('Arman Tsarukyan', 'Ahalkalakets', 67, 155, 72.5, 'ARM', DATE '1996-10-11'),
    ('Charles Oliveira', 'Do Bronx', 70, 155, 74, 'BRA', DATE '1989-10-17'),
    ('Max Holloway', 'Blessed', 71, 155, 69, 'USA', DATE '1991-12-04'),
    ('Paddy Pimblett', 'The Baddy', 70, 155, 73, 'ENG', DATE '1995-01-03'),
    ('Renato Moicano', 'Money Moicano', 71, 155, 72, 'BRA', DATE '1989-05-21'),
    ('Mateusz Gamrot', 'Gamer', 70, 155, 70.5, 'POL', DATE '1990-12-11'),
    ('Carlos Prates', 'The Nightmare', 73, 170, 78, 'BRA', DATE '1993-08-17'),
    ('Ian Machado Garry', 'The Future', 75, 170, 74.5, 'IRL', DATE '1997-11-17'),
    ('Michael Morales', NULL, 72, 170, 79, 'ECU', DATE '1999-06-24'),
    ('Jack Della Maddalena', NULL, 71, 170, 73, 'AUS', DATE '1996-09-10'),
    ('Gabriel Bonfim', 'Marretinha', 73, 170, 72.5, 'BRA', DATE '1997-08-20'),
    ('Belal Muhammad', 'Remember the Name', 71, 170, 72, 'USA', DATE '1988-07-09'),
    ('Leon Edwards', 'Rocky', 74, 170, 74, 'ENG', DATE '1991-08-25'),
    ('Kamaru Usman', 'The Nigerian Nightmare', 72, 170, 76, 'NGR', DATE '1987-05-11'),
    ('Sean Strickland', 'Tarzan', 73, 185, 76, 'USA', DATE '1991-02-27'),
    ('Dricus Du Plessis', 'Stillknocks', 73, 185, 76, 'ZAF', DATE '1994-01-14'),
    ('Nassourdine Imavov', 'The Sniper', 75, 185, 75, 'FRA', DATE '1995-03-01'),
    ('Caio Borralho', 'The Natural', 73, 185, 75, 'BRA', DATE '1993-01-16'),
    ('Joe Pyfer', 'Bodybagz', 74, 185, 75, 'USA', DATE '1996-09-17'),
    ('Gregory Rodrigues', 'Robocop', 75, 185, 75, 'BRA', DATE '1992-02-17'),
    ('Anthony Hernandez', 'Fluffy', 72, 185, 75, 'USA', DATE '1993-10-18'),
    ('Bo Nickal', NULL, 73, 185, 76, 'USA', DATE '1996-01-14'),
    ('Rafael Fiziev', 'Ataman', 68, 155, 71.5, 'AZE', DATE '1993-03-05'),
    ('Beneil Dariush', NULL, 70, 155, 72, 'USA', DATE '1989-05-06'),
    ('Michael Chandler', 'Iron', 68, 155, 71.5, 'USA', DATE '1986-04-24'),
    ('Grant Dawson', 'KGD', 70, 155, 72, 'USA', DATE '1994-02-20'),
    ('Mauricio Ruffy', 'One Shot', 71, 155, 75, 'BRA', DATE '1996-06-17'),
    ('Jalin Turner', 'The Tarantula', 75, 155, 77, 'USA', DATE '1995-05-18'),
    ('Shavkat Rakhmonov', 'Nomad', 73, 170, 77, 'KAZ', DATE '1994-10-23'),
    ('Joaquin Buckley', 'New Mansa', 70, 170, 76, 'USA', DATE '1994-04-27'),
    ('Gilbert Burns', 'Durinho', 70, 170, 71, 'BRA', DATE '1986-07-20'),
    ('Colby Covington', 'Chaos', 71, 170, 72, 'USA', DATE '1988-02-22'),
    ('Geoff Neal', 'Handz of Steel', 71, 170, 75, 'USA', DATE '1990-08-24'),
    ('Michael Page', 'Venom', 75, 170, 79, 'ENG', DATE '1987-04-07'),
    ('Robert Whittaker', 'The Reaper', 72, 185, 73, 'AUS', DATE '1990-12-20'),
    ('Jared Cannonier', 'The Killa Gorilla', 71, 185, 77.5, 'USA', DATE '1984-03-16'),
    ('Paulo Costa', 'Borrachinha', 73, 185, 72, 'BRA', DATE '1991-04-21'),
    ('Marvin Vettori', 'The Italian Dream', 72, 185, 74, 'ITA', DATE '1993-09-20'),
    ('Reinier de Ridder', 'RDR', 76, 185, 78, 'NLD', DATE '1990-09-07'),
    ('Shara Magomedov', 'Bullet', 74, 185, 73, 'RUS', DATE '1994-05-16'),
    ('Dustin Poirier', 'The Diamond', 69, 155, 72, 'USA', DATE '1989-01-19'),
    ('Tony Ferguson', 'El Cucuy', 71, 155, 76.5, 'USA', DATE '1984-02-12'),
    ('Khabib Nurmagomedov', 'The Eagle', 70, 155, 70, 'RUS', DATE '1988-09-20'),
    ('Conor McGregor', 'The Notorious', 69, 155, 74, 'IRL', DATE '1988-07-14'),
    ('Rafael dos Anjos', NULL, 68, 155, 70, 'BRA', DATE '1984-10-26'),
    ('Bobby Green', 'King', 70, 155, 71, 'USA', DATE '1986-09-09'),
    ('Drew Dober', NULL, 68, 155, 70, 'USA', DATE '1988-10-19'),
    ('Damir Ismagulov', NULL, 70, 155, 74, 'KAZ', DATE '1991-02-03'),
    ('Stephen Thompson', 'Wonderboy', 72, 170, 75, 'USA', DATE '1983-02-11'),
    ('Jorge Masvidal', 'Gamebred', 71, 170, 74, 'USA', DATE '1984-11-12'),
    ('Vicente Luque', 'The Silent Assassin', 71, 170, 75.5, 'BRA', DATE '1991-11-27'),
    ('Neil Magny', 'The Haitian Sensation', 75, 170, 80, 'USA', DATE '1987-08-03'),
    ('Kevin Holland', 'Trailblazer', 75, 170, 81, 'USA', DATE '1992-11-05'),
    ('Michael Chiesa', 'Maverick', 73, 170, 75.5, 'USA', DATE '1987-12-07'),
    ('Nate Diaz', NULL, 72, 170, 76, 'USA', DATE '1985-04-16'),
    ('Santiago Ponzinibbio', 'Argentine Dagger', 72, 170, 73, 'ARG', DATE '1986-09-26'),
    ('Alex Pereira', 'Poatan', 76, 185, 79, 'BRA', DATE '1987-07-07'),
    ('Kelvin Gastelum', NULL, 69, 185, 71.5, 'USA', DATE '1991-10-24'),
    ('Jack Hermansson', 'The Joker', 73, 185, 77.5, 'SWE', DATE '1988-06-10'),
    ('Darren Till', 'The Gorilla', 72, 185, 74.5, 'ENG', DATE '1992-12-24'),
    ('Uriah Hall', 'Prime Time', 72, 185, 79.5, 'JAM', DATE '1984-07-31'),
    ('Yoel Romero', 'Soldier of God', 70, 185, 73.5, 'CUB', DATE '1977-04-30'),
    ('Chris Weidman', 'The All-American', 74, 185, 78, 'USA', DATE '1984-06-17'),
    ('Ikram Aliskerov', NULL, 72, 185, 76, 'RUS', DATE '1992-12-07'),

    ('Donald Cerrone', NULL, 72, 154, 71, 'USA', DATE '1997-11-26'),
    ('Edson Barboza', NULL, 67, 154, 71, 'BRA', DATE '1997-03-08'),
    ('Anthony Pettis', NULL, 68, 157, 66, 'USA', DATE '1998-08-25'),
    ('Alexander Hernandez', NULL, 67, 154, 67, 'USA', DATE '1997-01-01'),
    ('Diego Ferreira', NULL, 71, 156, 74, 'BRA', DATE '1991-10-07'),
    ('Paul Felder', NULL, 67, 155, 68, 'USA', DATE '1997-10-11'),
    ('Kevin Lee', NULL, 70, 155, 70, 'USA', DATE '1996-12-12'),
    ('Clay Guida', NULL, 72, 154, 73, 'USA', DATE '1993-09-23'),
    ('Jim Miller', NULL, 72, 156, 76, 'USA', DATE '1985-12-10'),
    ('Michael Johnson', NULL, 68, 154, 68, 'USA', DATE '1993-12-18'),
    ('King Green', NULL, 69, 155, 69, 'USA', DATE '1988-01-01'),
    ('Matt Frevola', NULL, 69, 153, 73, 'USA', DATE '1992-02-06'),
    ('Terrance McKinney', NULL, 70, 156, 70, 'USA', DATE '1986-02-20'),
    ('Nasrat Haqparast', NULL, 68, 154, 69, 'AFG', DATE '1992-04-25'),
    ('Brad Riddell', NULL, 72, 153, 72, 'NZL', DATE '1989-10-24'),
    ('Jamie Mullarkey', NULL, 68, 154, 72, 'AUS', DATE '1991-07-02'),
    ('Thiago Moises', NULL, 70, 155, 72, 'BRA', DATE '1988-01-10'),
    ('Joel Alvarez', NULL, 71, 157, 74, 'ESP', DATE '1998-04-19'),
    ('Guram Kutateladze', NULL, 69, 155, 67, 'GEO', DATE '1989-12-17'),
    ('Jai Herbert', NULL, 67, 155, 67, 'ENG', DATE '1999-01-17'),
    ('Marc Diakiese', NULL, 72, 153, 73, 'ENG', DATE '1993-06-09'),
    ('Fares Ziam', NULL, 72, 154, 72, 'FRA', DATE '1999-02-03'),
    ('Ludovit Klein', NULL, 70, 154, 73, 'SVK', DATE '1992-04-03'),
    ('Drakkar Klose', NULL, 68, 154, 69, 'USA', DATE '1992-03-26'),
    ('Mike Davis', NULL, 67, 157, 71, 'USA', DATE '1993-09-25'),
    ('Ignacio Bahamondes', NULL, 68, 154, 70, 'CHL', DATE '1988-12-26'),
    ('Chris Gruetzemacher', NULL, 69, 153, 70, 'USA', DATE '1986-08-20'),
    ('Roosevelt Roberts', NULL, 70, 154, 73, 'USA', DATE '1993-05-17'),
    ('Scott Holtzman', NULL, 70, 154, 72, 'USA', DATE '1998-06-27'),
    ('Francisco Trinaldo', NULL, 69, 154, 70, 'BRA', DATE '1994-06-16'),
    ('Jared Gordon', NULL, 69, 154, 72, 'USA', DATE '1997-03-18'),
    ('Joe Solecki', NULL, 68, 153, 66, 'USA', DATE '1995-04-12'),
    ('Austin Hubbard', NULL, 67, 153, 67, 'USA', DATE '1986-12-06'),
    ('Luis Pena', NULL, 68, 154, 66, 'USA', DATE '1997-12-25'),
    ('Devonte Smith', NULL, 67, 153, 65, 'USA', DATE '1989-06-15'),
    ('Davi Ramos', NULL, 72, 156, 70, 'BRA', DATE '1995-12-25'),
    ('Ottman Azaitar', NULL, 72, 154, 75, 'MAR', DATE '1990-01-21'),
    ('Khama Worthy', NULL, 68, 153, 67, 'USA', DATE '2000-02-05'),
    ('Lando Vannata', NULL, 69, 155, 70, 'USA', DATE '1988-05-09'),
    ('Zubaira Tukhugov', NULL, 72, 157, 73, 'RUS', DATE '1997-11-26'),
    ('Damir Hadzovic', NULL, 70, 157, 69, 'BIH', DATE '1994-04-06'),
    ('Joaquim Silva', NULL, 72, 153, 75, 'BRA', DATE '1996-05-22'),
    ('Vinc Pichel', NULL, 71, 154, 70, 'USA', DATE '1988-05-08'),
    ('Kurt Holobaugh', NULL, 72, 156, 74, 'USA', DATE '1991-10-13'),
    ('Mateusz Rebecki', NULL, 69, 157, 72, 'POL', DATE '1986-08-02'),
    ('Esteban Ribovics', NULL, 67, 157, 71, 'ARG', DATE '1985-01-15'),
    ('Manuel Torres', NULL, 71, 157, 75, 'MEX', DATE '1994-04-07'),
    ('Rafael Alves', NULL, 72, 154, 70, 'BRA', DATE '1993-11-22'),
    ('Tofiq Musayev', NULL, 72, 155, 76, 'AZE', DATE '1992-04-14'),
    ('Tom Nolan', NULL, 72, 154, 76, 'AUS', DATE '2000-05-08'),
    ('Quillan Salkilld', NULL, 68, 154, 72, 'AUS', DATE '2000-11-27'),
    ('Axel Sola', NULL, 68, 156, 66, 'FRA', DATE '1985-10-01'),
    ('Chris Duncan', NULL, 71, 155, 75, 'SCO', DATE '1991-05-10'),
    ('Bolaji Oki', NULL, 68, 156, 66, 'BEL', DATE '1990-04-26'),
    ('Kody Steele', NULL, 69, 154, 67, 'USA', DATE '1990-01-13'),
    ('Nikolas Motta', NULL, 70, 157, 73, 'BRA', DATE '1988-08-07'),
    ('Mark Madsen', NULL, 71, 156, 69, 'DNK', DATE '1997-10-01'),
    ('Chris Padilla', NULL, 67, 154, 68, 'USA', DATE '1985-10-23'),
    ('Daniel Zellhuber', NULL, 72, 156, 70, 'MEX', DATE '1988-10-24'),
    ('Elves Brener', NULL, 70, 156, 69, 'BRA', DATE '1988-04-24'),
    ('Kaue Fernandes', NULL, 68, 156, 70, 'BRA', DATE '1987-09-17'),
    ('Anshul Jubli', NULL, 68, 157, 66, 'IND', DATE '1996-04-10'),
    ('Charlie Campbell', NULL, 67, 153, 66, 'USA', DATE '1989-01-12'),
    ('Gauge Young', NULL, 69, 157, 72, 'USA', DATE '1993-01-22'),
    ('Jordan Leavitt', NULL, 70, 153, 73, 'USA', DATE '2001-01-19'),
    ('Erik Gonzalez', NULL, 67, 155, 67, 'USA', DATE '1991-02-03'),
    ('Frank Camacho', NULL, 67, 156, 65, 'GUM', DATE '1986-09-17'),
    ('Tyron Woodley', NULL, 74, 170, 76, 'USA', DATE '1995-01-08'),
    ('Robbie Lawler', NULL, 70, 171, 74, 'USA', DATE '1997-01-16'),
    ('Demian Maia', NULL, 73, 171, 71, 'BRA', DATE '1994-06-20'),
    ('Carlos Condit', NULL, 74, 171, 76, 'USA', DATE '2000-10-03'),
    ('Matt Brown', NULL, 74, 171, 75, 'USA', DATE '1986-07-24'),
    ('Tim Means', NULL, 75, 169, 73, 'USA', DATE '1986-05-04'),
    ('Alex Morono', NULL, 74, 169, 73, 'USA', DATE '1999-05-10'),
    ('Randy Brown', NULL, 74, 172, 73, 'JAM', DATE '1994-02-20'),
    ('Niko Price', NULL, 69, 172, 71, 'USA', DATE '1985-10-04'),
    ('Daniel Rodriguez', NULL, 74, 171, 78, 'USA', DATE '1990-02-12'),
    ('Bryan Barberena', NULL, 70, 172, 74, 'USA', DATE '1989-07-07'),
    ('Max Griffin', NULL, 71, 168, 71, 'USA', DATE '1985-07-27'),
    ('Sean Brady', NULL, 72, 170, 71, 'USA', DATE '2001-08-10'),
    ('Jake Matthews', NULL, 72, 171, 74, 'AUS', DATE '1990-07-23'),
    ('Dhiego Lima', NULL, 69, 169, 70, 'BRA', DATE '1999-01-18'),
    ('Mickey Gall', NULL, 74, 170, 72, 'USA', DATE '1997-10-28'),
    ('Warlley Alves', NULL, 71, 171, 74, 'BRA', DATE '1991-03-20'),
    ('Gunnar Nelson', NULL, 72, 170, 71, 'ISL', DATE '1991-04-27'),
    ('Takashi Sato', NULL, 73, 172, 73, 'JPN', DATE '1992-06-25'),
    ('Laureano Staropoli', NULL, 72, 171, 73, 'ARG', DATE '1999-07-07'),
    ('Ramiz Brahimaj', NULL, 75, 171, 76, 'USA', DATE '1987-10-13'),
    ('Miguel Baeza', NULL, 74, 171, 73, 'USA', DATE '1992-04-13'),
    ('Jeremiah Wells', NULL, 71, 169, 69, 'USA', DATE '1999-02-01'),
    ('Matthew Semelsberger', NULL, 70, 168, 73, 'USA', DATE '1986-07-27'),
    ('Court McGee', NULL, 75, 169, 76, 'USA', DATE '1998-11-28'),
    ('Muslim Salikhov', NULL, 75, 170, 76, 'RUS', DATE '1998-10-19'),
    ('Alex Oliveira', NULL, 72, 172, 72, 'BRA', DATE '1996-06-23'),
    ('Michel Pereira', NULL, 72, 171, 75, 'BRA', DATE '1987-06-11'),
    ('Andre Fialho', NULL, 73, 172, 77, 'PRT', DATE '1990-11-16'),
    ('Khaos Williams', NULL, 74, 169, 73, 'USA', DATE '1995-12-18'),
    ('Phil Rowe', NULL, 73, 170, 73, 'USA', DATE '2001-06-15'),
    ('Jared Gooden', NULL, 72, 171, 70, 'USA', DATE '1988-11-26'),
    ('Jason Witt', NULL, 74, 170, 75, 'USA', DATE '1988-06-02'),
    ('Orion Cosce', NULL, 71, 171, 70, 'USA', DATE '1985-09-26'),
    ('Rinat Fakhretdinov', NULL, 71, 170, 72, 'RUS', DATE '1995-10-23'),
    ('Song Kenan', NULL, 75, 169, 79, 'CHN', DATE '1992-07-07'),
    ('Abubakar Nurmagomedov', NULL, 72, 170, 74, 'RUS', DATE '1986-04-13'),
    ('Carlston Harris', NULL, 70, 169, 74, 'GUY', DATE '1989-02-19'),
    ('Uros Medic', NULL, 74, 172, 72, 'SRB', DATE '2001-02-21'),
    ('Sam Patterson', NULL, 70, 171, 70, 'ENG', DATE '1991-02-09'),
    ('Mike Malott', NULL, 70, 171, 73, 'CAN', DATE '1990-01-10'),
    ('Yusaku Kinoshita', NULL, 71, 170, 75, 'JPN', DATE '2000-01-01'),
    ('Themba Gorimbo', NULL, 70, 169, 68, 'ZWE', DATE '1991-05-27'),
    ('Ange Loosa', NULL, 73, 170, 71, 'COD', DATE '1987-03-23'),
    ('Gabriel Green', NULL, 69, 169, 68, 'USA', DATE '1998-05-06'),
    ('Ramazan Emeev', NULL, 75, 169, 74, 'RUS', DATE '1997-01-27'),
    ('Abdul Razak Alhassan', NULL, 71, 172, 70, 'GHA', DATE '1996-05-28'),
    ('Yaroslav Amosov', NULL, 69, 169, 71, 'UKR', DATE '1987-12-27'),
    ('Jacobe Smith', NULL, 69, 171, 67, 'USA', DATE '1993-02-16'),
    ('Israel Adesanya', NULL, 75, 186, 79, 'NZL', DATE '1999-09-05'),
    ('Brendan Allen', NULL, 74, 185, 77, 'USA', DATE '2000-04-05'),
    ('Brad Tavares', NULL, 70, 186, 73, 'USA', DATE '1999-03-15'),
    ('Gerald Meerschaert', NULL, 75, 187, 75, 'USA', DATE '1988-08-08'),
    ('Derek Brunson', NULL, 72, 187, 70, 'USA', DATE '1993-08-10'),
    ('Chris Curtis', NULL, 75, 186, 74, 'USA', DATE '1989-01-20'),
    ('Andre Muniz', NULL, 75, 186, 77, 'BRA', DATE '1998-12-05'),
    ('Edmen Shahbazyan', NULL, 72, 183, 71, 'USA', DATE '2001-10-21'),
    ('Eryk Anders', NULL, 75, 186, 78, 'USA', DATE '2000-11-22'),
    ('Darren Stewart', NULL, 75, 186, 74, 'ENG', DATE '1989-01-06'),
    ('Omari Akhmedov', NULL, 72, 185, 70, 'RUS', DATE '1990-03-21'),
    ('Makhmud Muradov', NULL, 75, 187, 76, 'UZB', DATE '1987-05-25'),
    ('Roman Dolidze', NULL, 73, 183, 77, 'GEO', DATE '1993-01-05'),
    ('Abus Magomedov', NULL, 75, 184, 74, 'DEU', DATE '1999-03-28'),
    ('Marc-Andre Barriault', NULL, 72, 187, 71, 'CAN', DATE '1996-04-26'),
    ('Bruno Silva', NULL, 73, 186, 72, 'BRA', DATE '1994-07-02'),
    ('Jordan Wright', NULL, 75, 185, 76, 'USA', DATE '1999-02-09'),
    ('Punahele Soriano', NULL, 70, 186, 74, 'USA', DATE '1989-07-02'),
    ('Jacob Malkoun', NULL, 73, 185, 71, 'AUS', DATE '1988-10-15'),
    ('Jun Yong Park', NULL, 73, 185, 76, 'KOR', DATE '1991-06-15'),
    ('Dusko Todorovic', NULL, 71, 184, 69, 'SRB', DATE '1992-05-12'),
    ('Alessio Di Chirico', NULL, 71, 186, 73, 'ITA', DATE '2001-03-04'),
    ('Sam Alvey', NULL, 72, 186, 74, 'USA', DATE '1993-09-20'),
    ('Phil Hawes', NULL, 76, 187, 76, 'USA', DATE '1997-07-25'),
    ('Kyle Daukaus', NULL, 76, 184, 78, 'USA', DATE '1997-09-06'),
    ('Andrew Sanchez', NULL, 70, 186, 69, 'USA', DATE '1995-04-03'),
    ('Tom Breese', NULL, 70, 184, 68, 'ENG', DATE '1985-05-21'),
    ('Cody Brundage', NULL, 70, 184, 71, 'USA', DATE '1989-07-12'),
    ('Tresean Gore', NULL, 71, 183, 74, 'USA', DATE '1991-03-12'),
    ('Julian Marquez', NULL, 76, 185, 76, 'USA', DATE '1985-03-17'),
    ('Ismail Naurdiev', NULL, 70, 183, 71, 'AUT', DATE '1987-05-03'),
    ('Rodolfo Vieira', NULL, 72, 186, 71, 'BRA', DATE '2001-02-10'),
    ('Christian Leroy Duncan', NULL, 73, 187, 74, 'ENG', DATE '1987-05-19'),
    ('Zachary Reese', NULL, 76, 185, 74, 'USA', DATE '1987-12-05'),
    ('Robert Bryczek', NULL, 75, 184, 75, 'POL', DATE '1991-01-04'),
    ('Sedriques Dumas', NULL, 72, 187, 76, 'USA', DATE '1993-08-18'),
    ('Josh Fremd', NULL, 75, 183, 79, 'USA', DATE '1986-04-16'),
    ('Denis Tiuliulin', NULL, 76, 185, 74, 'RUS', DATE '1997-05-05'),
    ('Brunno Ferreira', NULL, 73, 186, 77, 'BRA', DATE '1985-04-13')

) AS dados(nome, apelido, altura_in, peso_lb, envergadura_in, pais_sigla, data_nascimento)
JOIN pais p
    ON UPPER(p.sigla) = UPPER(dados.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM lutador l
    WHERE LOWER(l.nome) = LOWER(dados.nome)
);

-- ------------------------------------------------------------
-- 4. LUTADORES ADICIONAIS DO LOTE UFC 267
-- Primeiro são inseridos nome e país; os atributos físicos são completados
-- no item 6. A sigla serve somente para localizar a FK id_pais.
-- ------------------------------------------------------------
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
    ('Allan Nascimento', 'BRA'),
    ('Justin Gaethje', 'USA'),
    ('Ilia Topuria', 'ESP'),
    ('Arman Tsarukyan', 'ARM'),
    ('Charles Oliveira', 'BRA'),
    ('Max Holloway', 'USA'),
    ('Paddy Pimblett', 'ENG'),
    ('Renato Moicano', 'BRA'),
    ('Mateusz Gamrot', 'POL'),
    ('Carlos Prates', 'BRA'),
    ('Ian Machado Garry', 'IRL'),
    ('Michael Morales', 'ECU'),
    ('Jack Della Maddalena', 'AUS'),
    ('Gabriel Bonfim', 'BRA'),
    ('Belal Muhammad', 'USA'),
    ('Leon Edwards', 'ENG'),
    ('Kamaru Usman', 'NGR'),
    ('Sean Strickland', 'USA'),
    ('Dricus Du Plessis', 'ZAF'),
    ('Nassourdine Imavov', 'FRA'),
    ('Caio Borralho', 'BRA'),
    ('Joe Pyfer', 'USA'),
    ('Gregory Rodrigues', 'BRA'),
    ('Anthony Hernandez', 'USA'),
    ('Bo Nickal', 'USA'),
    ('Rafael Fiziev', 'AZE'),
    ('Beneil Dariush', 'USA'),
    ('Michael Chandler', 'USA'),
    ('Grant Dawson', 'USA'),
    ('Mauricio Ruffy', 'BRA'),
    ('Jalin Turner', 'USA'),
    ('Shavkat Rakhmonov', 'KAZ'),
    ('Joaquin Buckley', 'USA'),
    ('Gilbert Burns', 'BRA'),
    ('Colby Covington', 'USA'),
    ('Geoff Neal', 'USA'),
    ('Michael Page', 'ENG'),
    ('Robert Whittaker', 'AUS'),
    ('Jared Cannonier', 'USA'),
    ('Paulo Costa', 'BRA'),
    ('Marvin Vettori', 'ITA'),
    ('Reinier de Ridder', 'NLD'),
    ('Shara Magomedov', 'RUS'),
    ('Dustin Poirier', 'USA'),
    ('Tony Ferguson', 'USA'),
    ('Khabib Nurmagomedov', 'RUS'),
    ('Conor McGregor', 'IRL'),
    ('Rafael dos Anjos', 'BRA'),
    ('Bobby Green', 'USA'),
    ('Drew Dober', 'USA'),
    ('Damir Ismagulov', 'KAZ'),
    ('Stephen Thompson', 'USA'),
    ('Jorge Masvidal', 'USA'),
    ('Vicente Luque', 'BRA'),
    ('Neil Magny', 'USA'),
    ('Kevin Holland', 'USA'),
    ('Michael Chiesa', 'USA'),
    ('Nate Diaz', 'USA'),
    ('Santiago Ponzinibbio', 'ARG'),
    ('Alex Pereira', 'BRA'),
    ('Kelvin Gastelum', 'USA'),
    ('Jack Hermansson', 'SWE'),
    ('Darren Till', 'ENG'),
    ('Uriah Hall', 'JAM'),
    ('Yoel Romero', 'CUB'),
    ('Chris Weidman', 'USA'),
    ('Ikram Aliskerov', 'RUS'),

    ('Donald Cerrone', 'USA'),
    ('Edson Barboza', 'BRA'),
    ('Anthony Pettis', 'USA'),
    ('Alexander Hernandez', 'USA'),
    ('Diego Ferreira', 'BRA'),
    ('Paul Felder', 'USA'),
    ('Kevin Lee', 'USA'),
    ('Clay Guida', 'USA'),
    ('Jim Miller', 'USA'),
    ('Michael Johnson', 'USA'),
    ('King Green', 'USA'),
    ('Matt Frevola', 'USA'),
    ('Terrance McKinney', 'USA'),
    ('Nasrat Haqparast', 'AFG'),
    ('Brad Riddell', 'NZL'),
    ('Jamie Mullarkey', 'AUS'),
    ('Thiago Moises', 'BRA'),
    ('Joel Alvarez', 'ESP'),
    ('Guram Kutateladze', 'GEO'),
    ('Jai Herbert', 'ENG'),
    ('Marc Diakiese', 'ENG'),
    ('Fares Ziam', 'FRA'),
    ('Ludovit Klein', 'SVK'),
    ('Drakkar Klose', 'USA'),
    ('Mike Davis', 'USA'),
    ('Ignacio Bahamondes', 'CHL'),
    ('Chris Gruetzemacher', 'USA'),
    ('Roosevelt Roberts', 'USA'),
    ('Scott Holtzman', 'USA'),
    ('Francisco Trinaldo', 'BRA'),
    ('Jared Gordon', 'USA'),
    ('Joe Solecki', 'USA'),
    ('Austin Hubbard', 'USA'),
    ('Luis Pena', 'USA'),
    ('Devonte Smith', 'USA'),
    ('Davi Ramos', 'BRA'),
    ('Ottman Azaitar', 'MAR'),
    ('Khama Worthy', 'USA'),
    ('Lando Vannata', 'USA'),
    ('Zubaira Tukhugov', 'RUS'),
    ('Damir Hadzovic', 'BIH'),
    ('Joaquim Silva', 'BRA'),
    ('Vinc Pichel', 'USA'),
    ('Kurt Holobaugh', 'USA'),
    ('Mateusz Rebecki', 'POL'),
    ('Esteban Ribovics', 'ARG'),
    ('Manuel Torres', 'MEX'),
    ('Rafael Alves', 'BRA'),
    ('Tofiq Musayev', 'AZE'),
    ('Tom Nolan', 'AUS'),
    ('Quillan Salkilld', 'AUS'),
    ('Axel Sola', 'FRA'),
    ('Chris Duncan', 'SCO'),
    ('Bolaji Oki', 'BEL'),
    ('Kody Steele', 'USA'),
    ('Nikolas Motta', 'BRA'),
    ('Mark Madsen', 'DNK'),
    ('Chris Padilla', 'USA'),
    ('Daniel Zellhuber', 'MEX'),
    ('Elves Brener', 'BRA'),
    ('Kaue Fernandes', 'BRA'),
    ('Anshul Jubli', 'IND'),
    ('Charlie Campbell', 'USA'),
    ('Gauge Young', 'USA'),
    ('Jordan Leavitt', 'USA'),
    ('Erik Gonzalez', 'USA'),
    ('Frank Camacho', 'GUM'),
    ('Tyron Woodley', 'USA'),
    ('Robbie Lawler', 'USA'),
    ('Demian Maia', 'BRA'),
    ('Carlos Condit', 'USA'),
    ('Matt Brown', 'USA'),
    ('Tim Means', 'USA'),
    ('Alex Morono', 'USA'),
    ('Randy Brown', 'JAM'),
    ('Niko Price', 'USA'),
    ('Daniel Rodriguez', 'USA'),
    ('Bryan Barberena', 'USA'),
    ('Max Griffin', 'USA'),
    ('Sean Brady', 'USA'),
    ('Jake Matthews', 'AUS'),
    ('Dhiego Lima', 'BRA'),
    ('Mickey Gall', 'USA'),
    ('Warlley Alves', 'BRA'),
    ('Gunnar Nelson', 'ISL'),
    ('Takashi Sato', 'JPN'),
    ('Laureano Staropoli', 'ARG'),
    ('Ramiz Brahimaj', 'USA'),
    ('Miguel Baeza', 'USA'),
    ('Jeremiah Wells', 'USA'),
    ('Matthew Semelsberger', 'USA'),
    ('Court McGee', 'USA'),
    ('Muslim Salikhov', 'RUS'),
    ('Alex Oliveira', 'BRA'),
    ('Michel Pereira', 'BRA'),
    ('Andre Fialho', 'PRT'),
    ('Khaos Williams', 'USA'),
    ('Phil Rowe', 'USA'),
    ('Jared Gooden', 'USA'),
    ('Jason Witt', 'USA'),
    ('Orion Cosce', 'USA'),
    ('Rinat Fakhretdinov', 'RUS'),
    ('Song Kenan', 'CHN'),
    ('Abubakar Nurmagomedov', 'RUS'),
    ('Carlston Harris', 'GUY'),
    ('Uros Medic', 'SRB'),
    ('Sam Patterson', 'ENG'),
    ('Mike Malott', 'CAN'),
    ('Yusaku Kinoshita', 'JPN'),
    ('Themba Gorimbo', 'ZWE'),
    ('Ange Loosa', 'COD'),
    ('Gabriel Green', 'USA'),
    ('Ramazan Emeev', 'RUS'),
    ('Abdul Razak Alhassan', 'GHA'),
    ('Yaroslav Amosov', 'UKR'),
    ('Jacobe Smith', 'USA'),
    ('Israel Adesanya', 'NZL'),
    ('Brendan Allen', 'USA'),
    ('Brad Tavares', 'USA'),
    ('Gerald Meerschaert', 'USA'),
    ('Derek Brunson', 'USA'),
    ('Chris Curtis', 'USA'),
    ('Andre Muniz', 'BRA'),
    ('Edmen Shahbazyan', 'USA'),
    ('Eryk Anders', 'USA'),
    ('Darren Stewart', 'ENG'),
    ('Omari Akhmedov', 'RUS'),
    ('Makhmud Muradov', 'UZB'),
    ('Roman Dolidze', 'GEO'),
    ('Abus Magomedov', 'DEU'),
    ('Marc-Andre Barriault', 'CAN'),
    ('Bruno Silva', 'BRA'),
    ('Jordan Wright', 'USA'),
    ('Punahele Soriano', 'USA'),
    ('Jacob Malkoun', 'AUS'),
    ('Jun Yong Park', 'KOR'),
    ('Dusko Todorovic', 'SRB'),
    ('Alessio Di Chirico', 'ITA'),
    ('Sam Alvey', 'USA'),
    ('Phil Hawes', 'USA'),
    ('Kyle Daukaus', 'USA'),
    ('Andrew Sanchez', 'USA'),
    ('Tom Breese', 'ENG'),
    ('Cody Brundage', 'USA'),
    ('Tresean Gore', 'USA'),
    ('Julian Marquez', 'USA'),
    ('Ismail Naurdiev', 'AUT'),
    ('Rodolfo Vieira', 'BRA'),
    ('Christian Leroy Duncan', 'ENG'),
    ('Zachary Reese', 'USA'),
    ('Robert Bryczek', 'POL'),
    ('Sedriques Dumas', 'USA'),
    ('Josh Fremd', 'USA'),
    ('Denis Tiuliulin', 'RUS'),
    ('Brunno Ferreira', 'BRA'),
    ('Abdul Razak Alhassan', 'GHA'),
    ('Michel Pereira', 'BRA')
    
) AS dados(nome, sigla_pais)
JOIN pais p
    ON UPPER(p.sigla) = UPPER(dados.sigla_pais)
WHERE NOT EXISTS (
    SELECT 1 FROM lutador l
    WHERE LOWER(l.nome) = LOWER(dados.nome)
);

-- ------------------------------------------------------------
-- 5. COMPLEMENTAR ATRIBUTOS DOS 23 LUTADORES ADICIONAIS
-- COALESCE preserva qualquer dado que já esteja preenchido no banco.
-- Medidas em centímetros e quilogramas.
-- ------------------------------------------------------------
UPDATE lutador AS l
SET
    altura = COALESCE(l.altura, dados.altura),
    peso = COALESCE(l.peso, dados.peso),
    envergadura = COALESCE(l.envergadura, dados.envergadura),
    apelido = COALESCE(l.apelido, dados.apelido),
    data_nascimento = COALESCE(l.data_nascimento, dados.data_nascimento)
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
     'Puro Osso', DATE '1991-09-11'),
    ('Justin Gaethje', 180.34, 70.31, 177.80,
     'The Highlight', DATE '1988-11-14'),
    ('Ilia Topuria', 170.18, 70.31, 175.26,
     'El Matador', DATE '1997-01-21'),
    ('Arman Tsarukyan', 170.18, 70.31, 184.15,
     'Ahalkalakets', DATE '1996-10-11'),
    ('Charles Oliveira', 177.80, 70.31, 187.96,
     'Do Bronx', DATE '1989-10-17'),
    ('Max Holloway', 180.34, 70.31, 175.26,
     'Blessed', DATE '1991-12-04'),
    ('Paddy Pimblett', 177.80, 70.31, 185.42,
     'The Baddy', DATE '1995-01-03'),
    ('Renato Moicano', 180.34, 70.31, 182.88,
     'Money Moicano', DATE '1989-05-21'),
    ('Mateusz Gamrot', 177.80, 70.31, 179.07,
     'Gamer', DATE '1990-12-11'),
    ('Carlos Prates', 185.42, 77.11, 198.12,
     'The Nightmare', DATE '1993-08-17'),
    ('Ian Machado Garry', 190.50, 77.11, 189.23,
     'The Future', DATE '1997-11-17'),
    ('Michael Morales', 182.88, 77.11, 200.66,
     NULL, DATE '1999-06-24'),
    ('Jack Della Maddalena', 180.34, 77.11, 185.42,
     NULL, DATE '1996-09-10'),
    ('Gabriel Bonfim', 185.42, 77.11, 184.15,
     'Marretinha', DATE '1997-08-20'),
    ('Belal Muhammad', 180.34, 77.11, 182.88,
     'Remember the Name', DATE '1988-07-09'),
    ('Leon Edwards', 187.96, 77.11, 187.96,
     'Rocky', DATE '1991-08-25'),
    ('Kamaru Usman', 182.88, 77.11, 193.04,
     'The Nigerian Nightmare', DATE '1987-05-11'),
    ('Sean Strickland', 185.42, 83.91, 193.04,
     'Tarzan', DATE '1991-02-27'),
    ('Dricus Du Plessis', 185.42, 83.91, 193.04,
     'Stillknocks', DATE '1994-01-14'),
    ('Nassourdine Imavov', 190.50, 83.91, 190.50,
     'The Sniper', DATE '1995-03-01'),
    ('Caio Borralho', 185.42, 83.91, 190.50,
     'The Natural', DATE '1993-01-16'),
    ('Joe Pyfer', 187.96, 83.91, 190.50,
     'Bodybagz', DATE '1996-09-17'),
    ('Gregory Rodrigues', 190.50, 83.91, 190.50,
     'Robocop', DATE '1992-02-17'),
    ('Anthony Hernandez', 182.88, 83.91, 190.50,
     'Fluffy', DATE '1993-10-18'),
    ('Bo Nickal', 185.42, 83.91, 193.04,
     NULL, DATE '1996-01-14'),
    ('Rafael Fiziev', 172.72, 70.31, 181.61,
     'Ataman', DATE '1993-03-05'),
    ('Beneil Dariush', 177.80, 70.31, 182.88,
     NULL, DATE '1989-05-06'),
    ('Michael Chandler', 172.72, 70.31, 181.61,
     'Iron', DATE '1986-04-24'),
    ('Grant Dawson', 177.80, 70.31, 182.88,
     'KGD', DATE '1994-02-20'),
    ('Mauricio Ruffy', 180.34, 70.31, 190.50,
     'One Shot', DATE '1996-06-17'),
    ('Jalin Turner', 190.50, 70.31, 195.58,
     'The Tarantula', DATE '1995-05-18'),
    ('Shavkat Rakhmonov', 185.42, 77.11, 195.58,
     'Nomad', DATE '1994-10-23'),
    ('Joaquin Buckley', 177.80, 77.11, 193.04,
     'New Mansa', DATE '1994-04-27'),
    ('Gilbert Burns', 177.80, 77.11, 180.34,
     'Durinho', DATE '1986-07-20'),
    ('Colby Covington', 180.34, 77.11, 182.88,
     'Chaos', DATE '1988-02-22'),
    ('Geoff Neal', 180.34, 77.11, 190.50,
     'Handz of Steel', DATE '1990-08-24'),
    ('Michael Page', 190.50, 77.11, 200.66,
     'Venom', DATE '1987-04-07'),
    ('Robert Whittaker', 182.88, 83.91, 185.42,
     'The Reaper', DATE '1990-12-20'),
    ('Jared Cannonier', 180.34, 83.91, 196.85,
     'The Killa Gorilla', DATE '1984-03-16'),
    ('Paulo Costa', 185.42, 83.91, 182.88,
     'Borrachinha', DATE '1991-04-21'),
    ('Marvin Vettori', 182.88, 83.91, 187.96,
     'The Italian Dream', DATE '1993-09-20'),
    ('Reinier de Ridder', 193.04, 83.91, 198.12,
     'RDR', DATE '1990-09-07'),
    ('Shara Magomedov', 187.96, 83.91, 185.42,
     'Bullet', DATE '1994-05-16'),
    ('Dustin Poirier', 175.26, 70.31, 182.88,
     'The Diamond', DATE '1989-01-19'),
    ('Tony Ferguson', 180.34, 70.31, 194.31,
     'El Cucuy', DATE '1984-02-12'),
    ('Khabib Nurmagomedov', 177.80, 70.31, 177.80,
     'The Eagle', DATE '1988-09-20'),
    ('Conor McGregor', 175.26, 70.31, 187.96,
     'The Notorious', DATE '1988-07-14'),
    ('Rafael dos Anjos', 172.72, 70.31, 177.80,
     NULL, DATE '1984-10-26'),
    ('Bobby Green', 177.80, 70.31, 180.34,
     'King', DATE '1986-09-09'),
    ('Drew Dober', 172.72, 70.31, 177.80,
     NULL, DATE '1988-10-19'),
    ('Damir Ismagulov', 177.80, 70.31, 187.96,
     NULL, DATE '1991-02-03'),
    ('Stephen Thompson', 182.88, 77.11, 190.50,
     'Wonderboy', DATE '1983-02-11'),
    ('Jorge Masvidal', 180.34, 77.11, 187.96,
     'Gamebred', DATE '1984-11-12'),
    ('Vicente Luque', 180.34, 77.11, 191.77,
     'The Silent Assassin', DATE '1991-11-27'),
    ('Neil Magny', 190.50, 77.11, 203.20,
     'The Haitian Sensation', DATE '1987-08-03'),
    ('Kevin Holland', 190.50, 77.11, 205.74,
     'Trailblazer', DATE '1992-11-05'),
    ('Michael Chiesa', 185.42, 77.11, 191.77,
     'Maverick', DATE '1987-12-07'),
    ('Nate Diaz', 182.88, 77.11, 193.04,
     NULL, DATE '1985-04-16'),
    ('Santiago Ponzinibbio', 182.88, 77.11, 185.42,
     'Argentine Dagger', DATE '1986-09-26'),
    ('Alex Pereira', 193.04, 83.91, 200.66,
     'Poatan', DATE '1987-07-07'),
    ('Kelvin Gastelum', 175.26, 83.91, 181.61,
     NULL, DATE '1991-10-24'),
    ('Jack Hermansson', 185.42, 83.91, 196.85,
     'The Joker', DATE '1988-06-10'),
    ('Darren Till', 182.88, 83.91, 189.23,
     'The Gorilla', DATE '1992-12-24'),
    ('Uriah Hall', 182.88, 83.91, 201.93,
     'Prime Time', DATE '1984-07-31'),
    ('Yoel Romero', 177.80, 83.91, 186.69,
     'Soldier of God', DATE '1977-04-30'),
    ('Chris Weidman', 187.96, 83.91, 198.12,
     'The All-American', DATE '1984-06-17'),
    ('Ikram Aliskerov', 182.88, 83.91, 193.04,
     NULL, DATE '1992-12-07'),

    ('Donald Cerrone', 182.88, 69.85, 180.34, NULL::VARCHAR, DATE '1997-11-26'),
    ('Edson Barboza', 170.18, 69.85, 180.34, NULL::VARCHAR, DATE '1997-03-08'),
    ('Anthony Pettis', 172.72, 71.21, 167.64, NULL::VARCHAR, DATE '1998-08-25'),
    ('Alexander Hernandez', 170.18, 69.85, 170.18, NULL::VARCHAR, DATE '1997-01-01'),
    ('Diego Ferreira', 180.34, 70.76, 187.96, NULL::VARCHAR, DATE '1991-10-07'),
    ('Paul Felder', 170.18, 70.31, 172.72, NULL::VARCHAR, DATE '1997-10-11'),
    ('Kevin Lee', 177.80, 70.31, 177.80, NULL::VARCHAR, DATE '1996-12-12'),
    ('Clay Guida', 182.88, 69.85, 185.42, NULL::VARCHAR, DATE '1993-09-23'),
    ('Jim Miller', 182.88, 70.76, 193.04, NULL::VARCHAR, DATE '1985-12-10'),
    ('Michael Johnson', 172.72, 69.85, 172.72, NULL::VARCHAR, DATE '1993-12-18'),
    ('King Green', 175.26, 70.31, 175.26, NULL::VARCHAR, DATE '1988-01-01'),
    ('Matt Frevola', 175.26, 69.40, 185.42, NULL::VARCHAR, DATE '1992-02-06'),
    ('Terrance McKinney', 177.80, 70.76, 177.80, NULL::VARCHAR, DATE '1986-02-20'),
    ('Nasrat Haqparast', 172.72, 69.85, 175.26, NULL::VARCHAR, DATE '1992-04-25'),
    ('Brad Riddell', 182.88, 69.40, 182.88, NULL::VARCHAR, DATE '1989-10-24'),
    ('Jamie Mullarkey', 172.72, 69.85, 182.88, NULL::VARCHAR, DATE '1991-07-02'),
    ('Thiago Moises', 177.80, 70.31, 182.88, NULL::VARCHAR, DATE '1988-01-10'),
    ('Joel Alvarez', 180.34, 71.21, 187.96, NULL::VARCHAR, DATE '1998-04-19'),
    ('Guram Kutateladze', 175.26, 70.31, 170.18, NULL::VARCHAR, DATE '1989-12-17'),
    ('Jai Herbert', 170.18, 70.31, 170.18, NULL::VARCHAR, DATE '1999-01-17'),
    ('Marc Diakiese', 182.88, 69.40, 185.42, NULL::VARCHAR, DATE '1993-06-09'),
    ('Fares Ziam', 182.88, 69.85, 182.88, NULL::VARCHAR, DATE '1999-02-03'),
    ('Ludovit Klein', 177.80, 69.85, 185.42, NULL::VARCHAR, DATE '1992-04-03'),
    ('Drakkar Klose', 172.72, 69.85, 175.26, NULL::VARCHAR, DATE '1992-03-26'),
    ('Mike Davis', 170.18, 71.21, 180.34, NULL::VARCHAR, DATE '1993-09-25'),
    ('Ignacio Bahamondes', 172.72, 69.85, 177.80, NULL::VARCHAR, DATE '1988-12-26'),
    ('Chris Gruetzemacher', 175.26, 69.40, 177.80, NULL::VARCHAR, DATE '1986-08-20'),
    ('Roosevelt Roberts', 177.80, 69.85, 185.42, NULL::VARCHAR, DATE '1993-05-17'),
    ('Scott Holtzman', 177.80, 69.85, 182.88, NULL::VARCHAR, DATE '1998-06-27'),
    ('Francisco Trinaldo', 175.26, 69.85, 177.80, NULL::VARCHAR, DATE '1994-06-16'),
    ('Jared Gordon', 175.26, 69.85, 182.88, NULL::VARCHAR, DATE '1997-03-18'),
    ('Joe Solecki', 172.72, 69.40, 167.64, NULL::VARCHAR, DATE '1995-04-12'),
    ('Austin Hubbard', 170.18, 69.40, 170.18, NULL::VARCHAR, DATE '1986-12-06'),
    ('Luis Pena', 172.72, 69.85, 167.64, NULL::VARCHAR, DATE '1997-12-25'),
    ('Devonte Smith', 170.18, 69.40, 165.10, NULL::VARCHAR, DATE '1989-06-15'),
    ('Davi Ramos', 182.88, 70.76, 177.80, NULL::VARCHAR, DATE '1995-12-25'),
    ('Ottman Azaitar', 182.88, 69.85, 190.50, NULL::VARCHAR, DATE '1990-01-21'),
    ('Khama Worthy', 172.72, 69.40, 170.18, NULL::VARCHAR, DATE '2000-02-05'),
    ('Lando Vannata', 175.26, 70.31, 177.80, NULL::VARCHAR, DATE '1988-05-09'),
    ('Zubaira Tukhugov', 182.88, 71.21, 185.42, NULL::VARCHAR, DATE '1997-11-26'),
    ('Damir Hadzovic', 177.80, 71.21, 175.26, NULL::VARCHAR, DATE '1994-04-06'),
    ('Joaquim Silva', 182.88, 69.40, 190.50, NULL::VARCHAR, DATE '1996-05-22'),
    ('Vinc Pichel', 180.34, 69.85, 177.80, NULL::VARCHAR, DATE '1988-05-08'),
    ('Kurt Holobaugh', 182.88, 70.76, 187.96, NULL::VARCHAR, DATE '1991-10-13'),
    ('Mateusz Rebecki', 175.26, 71.21, 182.88, NULL::VARCHAR, DATE '1986-08-02'),
    ('Esteban Ribovics', 170.18, 71.21, 180.34, NULL::VARCHAR, DATE '1985-01-15'),
    ('Manuel Torres', 180.34, 71.21, 190.50, NULL::VARCHAR, DATE '1994-04-07'),
    ('Rafael Alves', 182.88, 69.85, 177.80, NULL::VARCHAR, DATE '1993-11-22'),
    ('Tofiq Musayev', 182.88, 70.31, 193.04, NULL::VARCHAR, DATE '1992-04-14'),
    ('Tom Nolan', 182.88, 69.85, 193.04, NULL::VARCHAR, DATE '2000-05-08'),
    ('Quillan Salkilld', 172.72, 69.85, 182.88, NULL::VARCHAR, DATE '2000-11-27'),
    ('Axel Sola', 172.72, 70.76, 167.64, NULL::VARCHAR, DATE '1985-10-01'),
    ('Chris Duncan', 180.34, 70.31, 190.50, NULL::VARCHAR, DATE '1991-05-10'),
    ('Bolaji Oki', 172.72, 70.76, 167.64, NULL::VARCHAR, DATE '1990-04-26'),
    ('Kody Steele', 175.26, 69.85, 170.18, NULL::VARCHAR, DATE '1990-01-13'),
    ('Nikolas Motta', 177.80, 71.21, 185.42, NULL::VARCHAR, DATE '1988-08-07'),
    ('Mark Madsen', 180.34, 70.76, 175.26, NULL::VARCHAR, DATE '1997-10-01'),
    ('Chris Padilla', 170.18, 69.85, 172.72, NULL::VARCHAR, DATE '1985-10-23'),
    ('Daniel Zellhuber', 182.88, 70.76, 177.80, NULL::VARCHAR, DATE '1988-10-24'),
    ('Elves Brener', 177.80, 70.76, 175.26, NULL::VARCHAR, DATE '1988-04-24'),
    ('Kaue Fernandes', 172.72, 70.76, 177.80, NULL::VARCHAR, DATE '1987-09-17'),
    ('Anshul Jubli', 172.72, 71.21, 167.64, NULL::VARCHAR, DATE '1996-04-10'),
    ('Charlie Campbell', 170.18, 69.40, 167.64, NULL::VARCHAR, DATE '1989-01-12'),
    ('Gauge Young', 175.26, 71.21, 182.88, NULL::VARCHAR, DATE '1993-01-22'),
    ('Jordan Leavitt', 177.80, 69.40, 185.42, NULL::VARCHAR, DATE '2001-01-19'),
    ('Erik Gonzalez', 170.18, 70.31, 170.18, NULL::VARCHAR, DATE '1991-02-03'),
    ('Frank Camacho', 170.18, 70.76, 165.10, NULL::VARCHAR, DATE '1986-09-17'),
    ('Tyron Woodley', 187.96, 77.11, 193.04, NULL::VARCHAR, DATE '1995-01-08'),
    ('Robbie Lawler', 177.80, 77.56, 187.96, NULL::VARCHAR, DATE '1997-01-16'),
    ('Demian Maia', 185.42, 77.56, 180.34, NULL::VARCHAR, DATE '1994-06-20'),
    ('Carlos Condit', 187.96, 77.56, 193.04, NULL::VARCHAR, DATE '2000-10-03'),
    ('Matt Brown', 187.96, 77.56, 190.50, NULL::VARCHAR, DATE '1986-07-24'),
    ('Tim Means', 190.50, 76.66, 185.42, NULL::VARCHAR, DATE '1986-05-04'),
    ('Alex Morono', 187.96, 76.66, 185.42, NULL::VARCHAR, DATE '1999-05-10'),
    ('Randy Brown', 187.96, 78.02, 185.42, NULL::VARCHAR, DATE '1994-02-20'),
    ('Niko Price', 175.26, 78.02, 180.34, NULL::VARCHAR, DATE '1985-10-04'),
    ('Daniel Rodriguez', 187.96, 77.56, 198.12, NULL::VARCHAR, DATE '1990-02-12'),
    ('Bryan Barberena', 177.80, 78.02, 187.96, NULL::VARCHAR, DATE '1989-07-07'),
    ('Max Griffin', 180.34, 76.20, 180.34, NULL::VARCHAR, DATE '1985-07-27'),
    ('Sean Brady', 182.88, 77.11, 180.34, NULL::VARCHAR, DATE '2001-08-10'),
    ('Jake Matthews', 182.88, 77.56, 187.96, NULL::VARCHAR, DATE '1990-07-23'),
    ('Dhiego Lima', 175.26, 76.66, 177.80, NULL::VARCHAR, DATE '1999-01-18'),
    ('Mickey Gall', 187.96, 77.11, 182.88, NULL::VARCHAR, DATE '1997-10-28'),
    ('Warlley Alves', 180.34, 77.56, 187.96, NULL::VARCHAR, DATE '1991-03-20'),
    ('Gunnar Nelson', 182.88, 77.11, 180.34, NULL::VARCHAR, DATE '1991-04-27'),
    ('Takashi Sato', 185.42, 78.02, 185.42, NULL::VARCHAR, DATE '1992-06-25'),
    ('Laureano Staropoli', 182.88, 77.56, 185.42, NULL::VARCHAR, DATE '1999-07-07'),
    ('Ramiz Brahimaj', 190.50, 77.56, 193.04, NULL::VARCHAR, DATE '1987-10-13'),
    ('Miguel Baeza', 187.96, 77.56, 185.42, NULL::VARCHAR, DATE '1992-04-13'),
    ('Jeremiah Wells', 180.34, 76.66, 175.26, NULL::VARCHAR, DATE '1999-02-01'),
    ('Matthew Semelsberger', 177.80, 76.20, 185.42, NULL::VARCHAR, DATE '1986-07-27'),
    ('Court McGee', 190.50, 76.66, 193.04, NULL::VARCHAR, DATE '1998-11-28'),
    ('Muslim Salikhov', 190.50, 77.11, 193.04, NULL::VARCHAR, DATE '1998-10-19'),
    ('Alex Oliveira', 182.88, 78.02, 182.88, NULL::VARCHAR, DATE '1996-06-23'),
    ('Michel Pereira', 182.88, 77.56, 190.50, NULL::VARCHAR, DATE '1987-06-11'),
    ('Andre Fialho', 185.42, 78.02, 195.58, NULL::VARCHAR, DATE '1990-11-16'),
    ('Khaos Williams', 187.96, 76.66, 185.42, NULL::VARCHAR, DATE '1995-12-18'),
    ('Phil Rowe', 185.42, 77.11, 185.42, NULL::VARCHAR, DATE '2001-06-15'),
    ('Jared Gooden', 182.88, 77.56, 177.80, NULL::VARCHAR, DATE '1988-11-26'),
    ('Jason Witt', 187.96, 77.11, 190.50, NULL::VARCHAR, DATE '1988-06-02'),
    ('Orion Cosce', 180.34, 77.56, 177.80, NULL::VARCHAR, DATE '1985-09-26'),
    ('Rinat Fakhretdinov', 180.34, 77.11, 182.88, NULL::VARCHAR, DATE '1995-10-23'),
    ('Song Kenan', 190.50, 76.66, 200.66, NULL::VARCHAR, DATE '1992-07-07'),
    ('Abubakar Nurmagomedov', 182.88, 77.11, 187.96, NULL::VARCHAR, DATE '1986-04-13'),
    ('Carlston Harris', 177.80, 76.66, 187.96, NULL::VARCHAR, DATE '1989-02-19'),
    ('Uros Medic', 187.96, 78.02, 182.88, NULL::VARCHAR, DATE '2001-02-21'),
    ('Sam Patterson', 177.80, 77.56, 177.80, NULL::VARCHAR, DATE '1991-02-09'),
    ('Mike Malott', 177.80, 77.56, 185.42, NULL::VARCHAR, DATE '1990-01-10'),
    ('Yusaku Kinoshita', 180.34, 77.11, 190.50, NULL::VARCHAR, DATE '2000-01-01'),
    ('Themba Gorimbo', 177.80, 76.66, 172.72, NULL::VARCHAR, DATE '1991-05-27'),
    ('Ange Loosa', 185.42, 77.11, 180.34, NULL::VARCHAR, DATE '1987-03-23'),
    ('Gabriel Green', 175.26, 76.66, 172.72, NULL::VARCHAR, DATE '1998-05-06'),
    ('Ramazan Emeev', 190.50, 76.66, 187.96, NULL::VARCHAR, DATE '1997-01-27'),
    ('Abdul Razak Alhassan', 180.34, 78.02, 177.80, NULL::VARCHAR, DATE '1996-05-28'),
    ('Yaroslav Amosov', 175.26, 76.66, 180.34, NULL::VARCHAR, DATE '1987-12-27'),
    ('Jacobe Smith', 175.26, 77.56, 170.18, NULL::VARCHAR, DATE '1993-02-16'),
    ('Israel Adesanya', 190.50, 84.37, 200.66, NULL::VARCHAR, DATE '1999-09-05'),
    ('Brendan Allen', 187.96, 83.91, 195.58, NULL::VARCHAR, DATE '2000-04-05'),
    ('Brad Tavares', 177.80, 84.37, 185.42, NULL::VARCHAR, DATE '1999-03-15'),
    ('Gerald Meerschaert', 190.50, 84.82, 190.50, NULL::VARCHAR, DATE '1988-08-08'),
    ('Derek Brunson', 182.88, 84.82, 177.80, NULL::VARCHAR, DATE '1993-08-10'),
    ('Chris Curtis', 190.50, 84.37, 187.96, NULL::VARCHAR, DATE '1989-01-20'),
    ('Andre Muniz', 190.50, 84.37, 195.58, NULL::VARCHAR, DATE '1998-12-05'),
    ('Edmen Shahbazyan', 182.88, 83.01, 180.34, NULL::VARCHAR, DATE '2001-10-21'),
    ('Eryk Anders', 190.50, 84.37, 198.12, NULL::VARCHAR, DATE '2000-11-22'),
    ('Darren Stewart', 190.50, 84.37, 187.96, NULL::VARCHAR, DATE '1989-01-06'),
    ('Omari Akhmedov', 182.88, 83.91, 177.80, NULL::VARCHAR, DATE '1990-03-21'),
    ('Makhmud Muradov', 190.50, 84.82, 193.04, NULL::VARCHAR, DATE '1987-05-25'),
    ('Roman Dolidze', 185.42, 83.01, 195.58, NULL::VARCHAR, DATE '1993-01-05'),
    ('Abus Magomedov', 190.50, 83.46, 187.96, NULL::VARCHAR, DATE '1999-03-28'),
    ('Marc-Andre Barriault', 182.88, 84.82, 180.34, NULL::VARCHAR, DATE '1996-04-26'),
    ('Bruno Silva', 185.42, 84.37, 182.88, NULL::VARCHAR, DATE '1994-07-02'),
    ('Jordan Wright', 190.50, 83.91, 193.04, NULL::VARCHAR, DATE '1999-02-09'),
    ('Punahele Soriano', 177.80, 84.37, 187.96, NULL::VARCHAR, DATE '1989-07-02'),
    ('Jacob Malkoun', 185.42, 83.91, 180.34, NULL::VARCHAR, DATE '1988-10-15'),
    ('Jun Yong Park', 185.42, 83.91, 193.04, NULL::VARCHAR, DATE '1991-06-15'),
    ('Dusko Todorovic', 180.34, 83.46, 175.26, NULL::VARCHAR, DATE '1992-05-12'),
    ('Alessio Di Chirico', 180.34, 84.37, 185.42, NULL::VARCHAR, DATE '2001-03-04'),
    ('Sam Alvey', 182.88, 84.37, 187.96, NULL::VARCHAR, DATE '1993-09-20'),
    ('Phil Hawes', 193.04, 84.82, 193.04, NULL::VARCHAR, DATE '1997-07-25'),
    ('Kyle Daukaus', 193.04, 83.46, 198.12, NULL::VARCHAR, DATE '1997-09-06'),
    ('Andrew Sanchez', 177.80, 84.37, 175.26, NULL::VARCHAR, DATE '1995-04-03'),
    ('Tom Breese', 177.80, 83.46, 172.72, NULL::VARCHAR, DATE '1985-05-21'),
    ('Cody Brundage', 177.80, 83.46, 180.34, NULL::VARCHAR, DATE '1989-07-12'),
    ('Tresean Gore', 180.34, 83.01, 187.96, NULL::VARCHAR, DATE '1991-03-12'),
    ('Julian Marquez', 193.04, 83.91, 193.04, NULL::VARCHAR, DATE '1985-03-17'),
    ('Ismail Naurdiev', 177.80, 83.01, 180.34, NULL::VARCHAR, DATE '1987-05-03'),
    ('Rodolfo Vieira', 182.88, 84.37, 180.34, NULL::VARCHAR, DATE '2001-02-10'),
    ('Christian Leroy Duncan', 185.42, 84.82, 187.96, NULL::VARCHAR, DATE '1987-05-19'),
    ('Zachary Reese', 193.04, 83.91, 187.96, NULL::VARCHAR, DATE '1987-12-05'),
    ('Robert Bryczek', 190.50, 83.46, 190.50, NULL::VARCHAR, DATE '1991-01-04'),
    ('Sedriques Dumas', 182.88, 84.82, 193.04, NULL::VARCHAR, DATE '1993-08-18'),
    ('Josh Fremd', 190.50, 83.01, 200.66, NULL::VARCHAR, DATE '1986-04-16'),
    ('Denis Tiuliulin', 193.04, 83.91, 187.96, NULL::VARCHAR, DATE '1997-05-05'),
    ('Brunno Ferreira', 185.42, 84.37, 195.58, NULL::VARCHAR, DATE '1985-04-13')

) AS dados(nome, altura, peso, envergadura, apelido, data_nascimento)
WHERE LOWER(l.nome) = LOWER(dados.nome);

-- ------------------------------------------------------------
-- 6. EVENTOS
-- ------------------------------------------------------------
INSERT INTO evento (nome, data_evento, arena, id_pais, cidade)
SELECT dados.nome, dados.data_evento, dados.arena, p.id_pais, dados.cidade
FROM (VALUES

    ('UFC 138: Leben vs Munoz', DATE '2011-11-05', NULL, 'Birmingham', 'GBR'),
    ('UFC Fight Night: Felder vs. Hooker', DATE '2020-02-22', NULL, 'Auckland', 'NZL'),
    ('UFC Fight Night: Dos Santos vs. Ivanov', DATE '2018-07-14', NULL, 'Boise', 'USA'),
    ('UFC 116: Lesnar vs Carwin', DATE '2010-07-03', NULL, 'Las Vegas', 'USA'),
    ('UFC Fight Night: Swanson vs. Ortega', DATE '2017-12-09', NULL, 'Fresno', 'USA'),
    ('UFC 136: Edgar vs. Maynard 3', DATE '2011-10-08', NULL, 'Houston', 'USA'),
    ('UFC 60: Hughes vs Gracie', DATE '2006-05-27', NULL, 'Los Angeles', 'USA'),
    ('UFC Fight Night: Till vs. Masvidal', DATE '2019-03-16', NULL, 'London', 'GBR'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Etihad Arena', 'Abu Dhabi', 'ARE')

) AS dados(nome, data_evento, arena, cidade, pais_sigla)
JOIN pais p
    ON UPPER(p.sigla) = UPPER(dados.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM evento e
    WHERE LOWER(e.nome) = LOWER(dados.nome)
      AND e.data_evento = dados.data_evento
);

-- ------------------------------------------------------------
-- 7. ÁRBITROS
-- Inclui os árbitros do primeiro lote e os três árbitros do UFC 267.
-- ------------------------------------------------------------
INSERT INTO arbitro (nome, id_pais, data_nascimento)
SELECT dados.nome, p.id_pais, dados.data_nascimento
FROM (VALUES

    ('Dan Miragliotta', 'USA', NULL),
    ('Marc Goddard', 'GBR', NULL),
    ('Herb Dean', 'USA', DATE '1970-09-30'),
    ('Josh Rosenthal', 'USA', NULL),
    ('Steve Mazzagatti', 'USA', NULL),
    ('Leon Roberts', 'GBR', DATE '1974-05-11'),
    ('Jason Herzog', 'USA', NULL),
    ('Daniel Movahedi', 'ENG', NULL),
    ('Vyacheslav Kiselev', 'RUS', NULL),

    ('Camila Albuquerque', 'BRA', NULL::DATE),
    ('Mike Beltran', 'USA', NULL::DATE),
    ('Bill Bookwalter', 'USA', NULL::DATE),
    ('Lukasz Bosacki', 'POL', NULL::DATE),
    ('Michael Cardoso', 'BRA', NULL::DATE),
    ('Larry Carter', 'USA', NULL::DATE),
    ('Julio Catarino', 'BRA', NULL::DATE),
    ('Joe Coca', 'USA', NULL::DATE),
    ('Mark Craig', 'USA', NULL::DATE),
    ('Herb Dean', 'USA', DATE '1970-09-30'),
    ('Marc Goddard', 'GBR', NULL::DATE),
    ('Eduardo Hardy', 'BRA', NULL::DATE),
    ('Kerry Hatley', 'USA', NULL::DATE),
    ('Jason Herzog', 'USA', NULL::DATE),
    ('Scott Howard', 'USA', NULL::DATE),
    ('Mike King', 'USA', NULL::DATE),
    ('Kevin MacDonald', 'CAN', NULL::DATE),
    ('Osiris Maia', 'BRA', NULL::DATE),
    ('Dan Miragliotta', 'USA', NULL::DATE),
    ('Rich Mitchell', 'USA', NULL::DATE),
    ('Jacob Montalvo', 'USA', NULL::DATE),
    ('Daniel Movahedi', 'GBR', NULL::DATE),
    ('Anders Ohlsson', 'SWE', NULL::DATE),
    ('Keith Peterson', 'USA', NULL::DATE),
    ('Jeff Rexroad', 'USA', NULL::DATE),
    ('Leon Roberts', 'GBR', DATE '1974-05-11'),
    ('Robert Romero', 'USA', NULL::DATE),
    ('Kevin Sataki', 'USA', NULL::DATE),
    ('John Sharp', 'USA', NULL::DATE),
    ('Mark Smith', 'USA', NULL::DATE),
    ('Wayne Spinola', 'USA', NULL::DATE),
    ('Neil Swailes', 'GBR', NULL::DATE),
    ('Chris Tognoni', 'USA', NULL::DATE),
    ('Jerin Valel', 'USA', NULL::DATE)


) AS dados(nome, pais_sigla, data_nascimento)
JOIN pais p
    ON UPPER(p.sigla) = UPPER(dados.pais_sigla)
WHERE NOT EXISTS (
    SELECT 1 FROM arbitro a
    WHERE LOWER(a.nome) = LOWER(dados.nome)
);

-- ------------------------------------------------------------
-- 8. TÍTULOS
-- Cinturões das divisões oficiais do UFC.
-- ------------------------------------------------------------
INSERT INTO titulo (nome, descricao)
SELECT dados.nome, dados.descricao
FROM (VALUES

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
    ('Cinturão UFC - Peso-pesado masculino', 'Título da divisão masculina peso-pesado.')

) AS dados(nome, descricao)
WHERE NOT EXISTS (
    SELECT 1 FROM titulo t
    WHERE LOWER(t.nome) = LOWER(dados.nome)
);

-- ------------------------------------------------------------
-- 9. HISTÓRICO LUTADOR-CATEGORIA (relacionamento COMPETE)
-- Registra os pares informados no lote e também as categorias das lutas.
-- Não cria atributo de categoria em LUTADOR.
-- ------------------------------------------------------------
INSERT INTO lutador_categoria (id_lutador, id_categoria)
SELECT l.id_lutador, c.id_categoria
FROM (VALUES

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
    ('Glover Teixeira', 'Peso-meio-pesado'),
    ('Justin Gaethje', 'Peso-leve'),
    ('Ilia Topuria', 'Peso-leve'),
    ('Arman Tsarukyan', 'Peso-leve'),
    ('Charles Oliveira', 'Peso-leve'),
    ('Max Holloway', 'Peso-leve'),
    ('Paddy Pimblett', 'Peso-leve'),
    ('Renato Moicano', 'Peso-leve'),
    ('Mateusz Gamrot', 'Peso-leve'),
    ('Dan Hooker', 'Peso-leve'),
    ('Benoit Saint Denis', 'Peso-leve'),
    ('Islam Makhachev', 'Peso-meio-médio'),
    ('Carlos Prates', 'Peso-meio-médio'),
    ('Ian Machado Garry', 'Peso-meio-médio'),
    ('Michael Morales', 'Peso-meio-médio'),
    ('Jack Della Maddalena', 'Peso-meio-médio'),
    ('Gabriel Bonfim', 'Peso-meio-médio'),
    ('Belal Muhammad', 'Peso-meio-médio'),
    ('Leon Edwards', 'Peso-meio-médio'),
    ('Kamaru Usman', 'Peso-meio-médio'),
    ('Sean Strickland', 'Peso-médio'),
    ('Khamzat Chimaev', 'Peso-médio'),
    ('Dricus Du Plessis', 'Peso-médio'),
    ('Nassourdine Imavov', 'Peso-médio'),
    ('Caio Borralho', 'Peso-médio'),
    ('Joe Pyfer', 'Peso-médio'),
    ('Gregory Rodrigues', 'Peso-médio'),
    ('Anthony Hernandez', 'Peso-médio'),
    ('Bo Nickal', 'Peso-médio'),
    ('Roman Kopylov', 'Peso-médio'),
    ('Rafael Fiziev', 'Peso-leve'),
    ('Beneil Dariush', 'Peso-leve'),
    ('Michael Chandler', 'Peso-leve'),
    ('Grant Dawson', 'Peso-leve'),
    ('Mauricio Ruffy', 'Peso-leve'),
    ('Jalin Turner', 'Peso-leve'),
    ('Shavkat Rakhmonov', 'Peso-meio-médio'),
    ('Joaquin Buckley', 'Peso-meio-médio'),
    ('Gilbert Burns', 'Peso-meio-médio'),
    ('Colby Covington', 'Peso-meio-médio'),
    ('Geoff Neal', 'Peso-meio-médio'),
    ('Michael Page', 'Peso-meio-médio'),
    ('Robert Whittaker', 'Peso-médio'),
    ('Jared Cannonier', 'Peso-médio'),
    ('Paulo Costa', 'Peso-médio'),
    ('Marvin Vettori', 'Peso-médio'),
    ('Reinier de Ridder', 'Peso-médio'),
    ('Shara Magomedov', 'Peso-médio'),
    ('Dustin Poirier', 'Peso-leve'),
    ('Tony Ferguson', 'Peso-leve'),
    ('Khabib Nurmagomedov', 'Peso-leve'),
    ('Conor McGregor', 'Peso-leve'),
    ('Rafael dos Anjos', 'Peso-leve'),
    ('Bobby Green', 'Peso-leve'),
    ('Drew Dober', 'Peso-leve'),
    ('Damir Ismagulov', 'Peso-leve'),
    ('Stephen Thompson', 'Peso-meio-médio'),
    ('Jorge Masvidal', 'Peso-meio-médio'),
    ('Vicente Luque', 'Peso-meio-médio'),
    ('Neil Magny', 'Peso-meio-médio'),
    ('Kevin Holland', 'Peso-meio-médio'),
    ('Michael Chiesa', 'Peso-meio-médio'),
    ('Nate Diaz', 'Peso-meio-médio'),
    ('Santiago Ponzinibbio', 'Peso-meio-médio'),
    ('Alex Pereira', 'Peso-médio'),
    ('Kelvin Gastelum', 'Peso-médio'),
    ('Jack Hermansson', 'Peso-médio'),
    ('Darren Till', 'Peso-médio'),
    ('Uriah Hall', 'Peso-médio'),
    ('Yoel Romero', 'Peso-médio'),
    ('Chris Weidman', 'Peso-médio'),
    ('Ikram Aliskerov', 'Peso-médio'),

    ('Donald Cerrone', 'Peso-leve'),
    ('Edson Barboza', 'Peso-leve'),
    ('Anthony Pettis', 'Peso-leve'),
    ('Alexander Hernandez', 'Peso-leve'),
    ('Diego Ferreira', 'Peso-leve'),
    ('Paul Felder', 'Peso-leve'),
    ('Kevin Lee', 'Peso-leve'),
    ('Clay Guida', 'Peso-leve'),
    ('Jim Miller', 'Peso-leve'),
    ('Michael Johnson', 'Peso-leve'),
    ('King Green', 'Peso-leve'),
    ('Matt Frevola', 'Peso-leve'),
    ('Terrance McKinney', 'Peso-leve'),
    ('Nasrat Haqparast', 'Peso-leve'),
    ('Brad Riddell', 'Peso-leve'),
    ('Jamie Mullarkey', 'Peso-leve'),
    ('Thiago Moises', 'Peso-leve'),
    ('Joel Alvarez', 'Peso-leve'),
    ('Guram Kutateladze', 'Peso-leve'),
    ('Jai Herbert', 'Peso-leve'),
    ('Marc Diakiese', 'Peso-leve'),
    ('Fares Ziam', 'Peso-leve'),
    ('Ludovit Klein', 'Peso-leve'),
    ('Drakkar Klose', 'Peso-leve'),
    ('Mike Davis', 'Peso-leve'),
    ('Ignacio Bahamondes', 'Peso-leve'),
    ('Chris Gruetzemacher', 'Peso-leve'),
    ('Roosevelt Roberts', 'Peso-leve'),
    ('Scott Holtzman', 'Peso-leve'),
    ('Francisco Trinaldo', 'Peso-leve'),
    ('Jared Gordon', 'Peso-leve'),
    ('Joe Solecki', 'Peso-leve'),
    ('Austin Hubbard', 'Peso-leve'),
    ('Luis Pena', 'Peso-leve'),
    ('Devonte Smith', 'Peso-leve'),
    ('Davi Ramos', 'Peso-leve'),
    ('Ottman Azaitar', 'Peso-leve'),
    ('Khama Worthy', 'Peso-leve'),
    ('Lando Vannata', 'Peso-leve'),
    ('Zubaira Tukhugov', 'Peso-leve'),
    ('Damir Hadzovic', 'Peso-leve'),
    ('Joaquim Silva', 'Peso-leve'),
    ('Vinc Pichel', 'Peso-leve'),
    ('Kurt Holobaugh', 'Peso-leve'),
    ('Mateusz Rebecki', 'Peso-leve'),
    ('Esteban Ribovics', 'Peso-leve'),
    ('Manuel Torres', 'Peso-leve'),
    ('Rafael Alves', 'Peso-leve'),
    ('Tofiq Musayev', 'Peso-leve'),
    ('Tom Nolan', 'Peso-leve'),
    ('Quillan Salkilld', 'Peso-leve'),
    ('Axel Sola', 'Peso-leve'),
    ('Chris Duncan', 'Peso-leve'),
    ('Bolaji Oki', 'Peso-leve'),
    ('Kody Steele', 'Peso-leve'),
    ('Nikolas Motta', 'Peso-leve'),
    ('Mark Madsen', 'Peso-leve'),
    ('Chris Padilla', 'Peso-leve'),
    ('Daniel Zellhuber', 'Peso-leve'),
    ('Elves Brener', 'Peso-leve'),
    ('Kaue Fernandes', 'Peso-leve'),
    ('Anshul Jubli', 'Peso-leve'),
    ('Charlie Campbell', 'Peso-leve'),
    ('Gauge Young', 'Peso-leve'),
    ('Jordan Leavitt', 'Peso-leve'),
    ('Erik Gonzalez', 'Peso-leve'),
    ('Frank Camacho', 'Peso-leve'),
    ('Tyron Woodley', 'Peso-meio-médio'),
    ('Robbie Lawler', 'Peso-meio-médio'),
    ('Demian Maia', 'Peso-meio-médio'),
    ('Carlos Condit', 'Peso-meio-médio'),
    ('Matt Brown', 'Peso-meio-médio'),
    ('Tim Means', 'Peso-meio-médio'),
    ('Alex Morono', 'Peso-meio-médio'),
    ('Randy Brown', 'Peso-meio-médio'),
    ('Niko Price', 'Peso-meio-médio'),
    ('Daniel Rodriguez', 'Peso-meio-médio'),
    ('Bryan Barberena', 'Peso-meio-médio'),
    ('Max Griffin', 'Peso-meio-médio'),
    ('Sean Brady', 'Peso-meio-médio'),
    ('Jake Matthews', 'Peso-meio-médio'),
    ('Dhiego Lima', 'Peso-meio-médio'),
    ('Mickey Gall', 'Peso-meio-médio'),
    ('Warlley Alves', 'Peso-meio-médio'),
    ('Gunnar Nelson', 'Peso-meio-médio'),
    ('Takashi Sato', 'Peso-meio-médio'),
    ('Laureano Staropoli', 'Peso-meio-médio'),
    ('Ramiz Brahimaj', 'Peso-meio-médio'),
    ('Miguel Baeza', 'Peso-meio-médio'),
    ('Jeremiah Wells', 'Peso-meio-médio'),
    ('Matthew Semelsberger', 'Peso-meio-médio'),
    ('Court McGee', 'Peso-meio-médio'),
    ('Muslim Salikhov', 'Peso-meio-médio'),
    ('Alex Oliveira', 'Peso-meio-médio'),
    ('Michel Pereira', 'Peso-meio-médio'),
    ('Andre Fialho', 'Peso-meio-médio'),
    ('Khaos Williams', 'Peso-meio-médio'),
    ('Phil Rowe', 'Peso-meio-médio'),
    ('Jared Gooden', 'Peso-meio-médio'),
    ('Jason Witt', 'Peso-meio-médio'),
    ('Orion Cosce', 'Peso-meio-médio'),
    ('Rinat Fakhretdinov', 'Peso-meio-médio'),
    ('Song Kenan', 'Peso-meio-médio'),
    ('Abubakar Nurmagomedov', 'Peso-meio-médio'),
    ('Carlston Harris', 'Peso-meio-médio'),
    ('Uros Medic', 'Peso-meio-médio'),
    ('Sam Patterson', 'Peso-meio-médio'),
    ('Mike Malott', 'Peso-meio-médio'),
    ('Yusaku Kinoshita', 'Peso-meio-médio'),
    ('Themba Gorimbo', 'Peso-meio-médio'),
    ('Ange Loosa', 'Peso-meio-médio'),
    ('Gabriel Green', 'Peso-meio-médio'),
    ('Ramazan Emeev', 'Peso-meio-médio'),
    ('Abdul Razak Alhassan', 'Peso-meio-médio'),
    ('Yaroslav Amosov', 'Peso-meio-médio'),
    ('Jacobe Smith', 'Peso-meio-médio'),
    ('Israel Adesanya', 'Peso-médio'),
    ('Brendan Allen', 'Peso-médio'),
    ('Brad Tavares', 'Peso-médio'),
    ('Gerald Meerschaert', 'Peso-médio'),
    ('Derek Brunson', 'Peso-médio'),
    ('Chris Curtis', 'Peso-médio'),
    ('Andre Muniz', 'Peso-médio'),
    ('Edmen Shahbazyan', 'Peso-médio'),
    ('Eryk Anders', 'Peso-médio'),
    ('Darren Stewart', 'Peso-médio'),
    ('Omari Akhmedov', 'Peso-médio'),
    ('Makhmud Muradov', 'Peso-médio'),
    ('Roman Dolidze', 'Peso-médio'),
    ('Abus Magomedov', 'Peso-médio'),
    ('Marc-Andre Barriault', 'Peso-médio'),
    ('Bruno Silva', 'Peso-médio'),
    ('Jordan Wright', 'Peso-médio'),
    ('Punahele Soriano', 'Peso-médio'),
    ('Jacob Malkoun', 'Peso-médio'),
    ('Jun Yong Park', 'Peso-médio'),
    ('Dusko Todorovic', 'Peso-médio'),
    ('Alessio Di Chirico', 'Peso-médio'),
    ('Sam Alvey', 'Peso-médio'),
    ('Phil Hawes', 'Peso-médio'),
    ('Kyle Daukaus', 'Peso-médio'),
    ('Andrew Sanchez', 'Peso-médio'),
    ('Tom Breese', 'Peso-médio'),
    ('Cody Brundage', 'Peso-médio'),
    ('Tresean Gore', 'Peso-médio'),
    ('Julian Marquez', 'Peso-médio'),
    ('Ismail Naurdiev', 'Peso-médio'),
    ('Rodolfo Vieira', 'Peso-médio'),
    ('Christian Leroy Duncan', 'Peso-médio'),
    ('Zachary Reese', 'Peso-médio'),
    ('Robert Bryczek', 'Peso-médio'),
    ('Sedriques Dumas', 'Peso-médio'),
    ('Josh Fremd', 'Peso-médio'),
    ('Denis Tiuliulin', 'Peso-médio'),
    ('Brunno Ferreira', 'Peso-médio')

) AS dados(nome_lutador, categoria_nome)
JOIN lutador l
    ON LOWER(l.nome) = LOWER(dados.nome_lutador)
JOIN categoria c
    ON LOWER(c.nome) = LOWER(dados.categoria_nome)
WHERE NOT EXISTS (
    SELECT 1 FROM lutador_categoria lc
    WHERE lc.id_lutador = l.id_lutador
      AND lc.id_categoria = c.id_categoria
);

-- ------------------------------------------------------------
-- 10. LUTAS
-- Primeiro lote de nove lutas e lote adicional de treze combates associados
-- ao evento UFC 267, conforme os dados fornecidos no script original.
-- Os IDs são gerados automaticamente pelo banco.
-- ------------------------------------------------------------
INSERT INTO luta
(metodo_finalizacao, duracao, num_rounds, data_luta, peso_combinado,
 id_evento, id_categoria, id_arbitro)
SELECT
    dados.metodo,
    dados.duracao::INTERVAL,
    dados.num_rounds,
    dados.data_luta,
    NULL,
    e.id_evento,
    c.id_categoria,
    a.id_arbitro
FROM (VALUES

    ('UFC 138: Leben vs Munoz', DATE '2011-11-05', 'Papy Abedi', 'Thiago Alves', 'Peso-meio-médio', 'Dan Miragliotta', 'Finalização', '00:03:32', 3),
    ('UFC Fight Night: Felder vs. Hooker', DATE '2020-02-22', 'Kevin Aguilar', 'Zubaira Tukhugov', 'Peso-pena', 'Marc Goddard', 'KO/TKO', '00:03:21', 3),
    ('UFC Fight Night: Dos Santos vs. Ivanov', DATE '2018-07-14', 'Jessica Aguilar', 'Jodie Esquibel', 'Peso-palha feminino', 'Herb Dean', 'Decisão Unânime', '00:15:00', 3),
    ('UFC 116: Lesnar vs Carwin', DATE '2010-07-03', 'Chris Leben', 'Yoshihiro Akiyama', 'Peso-médio', 'Herb Dean', 'Finalização', '00:14:40', 3),
    ('UFC Fight Night: Swanson vs. Ortega', DATE '2017-12-09', 'Iuri Alcantara', 'Alejandro Perez', 'Peso-galo', 'Josh Rosenthal', 'Decisão Unânime', '00:15:00', 3),
    ('UFC 136: Edgar vs. Maynard 3', DATE '2011-10-08', 'Jose Aldo', 'Kenny Florian', 'Peso-pena', 'Dan Miragliotta', 'Decisão Unânime', '00:25:00', 5),
    ('UFC 60: Hughes vs Gracie', DATE '2006-05-27', 'Diego Sanchez', 'John Alessio', 'Peso-meio-médio', 'Steve Mazzagatti', 'Decisão Unânime', '00:15:00', 3),
    ('UFC Fight Night: Till vs. Masvidal', DATE '2019-03-16', 'Arnold Allen', 'Jordan Rinaldi', 'Peso-pena', 'Leon Roberts', 'Decisão Unânime', '00:15:00', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Glover Teixeira', 'Jan Blachowicz', 'Peso-meio-pesado', 'Marc Goddard', 'Finalização', '00:08:02', 5),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Petr Yan', 'Cory Sandhagen', 'Peso-galo', 'Jason Herzog', 'Decisão Unânime', '25 minutes', 5),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Islam Makhachev', 'Dan Hooker', 'Peso-leve', 'Daniel Movahedi', 'Finalização (Kimura)', '2 minutes 25 seconds', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Alexander Volkov', 'Marcin Tybura', 'Peso-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Khamzat Chimaev', 'Li Jingliang', 'Peso-meio-médio', 'Jason Herzog', 'Finalização (Mata-leão)', '3 minutes 16 seconds', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Magomed Ankalaev', 'Volkan Oezdemir', 'Peso-meio-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Amanda Ribas', 'Virna Jandiroba', 'Peso-palha feminino', 'Daniel Movahedi', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Zubaira Tukhugov', 'Ricardo Ramos', 'Peso-pena', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Albert Duraev', 'Roman Kopylov', 'Peso-médio', 'Jason Herzog', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Elizeu Zaleski dos Santos', 'Benoit Saint Denis', 'Peso-meio-médio', 'Vyacheslav Kiselev', 'Decisão Unânime', '15 minutes', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Michal Oleksiejczuk', 'Shamil Gamzatov', 'Peso-meio-pesado', 'Daniel Movahedi', 'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Lerone Murphy', 'Makwan Amirkhani', 'Peso-pena', 'Marc Goddard', 'Nocaute (Joelhada)', '5 minutes 14 seconds', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Andre Petroski', 'Yaozong Hu', 'Peso-médio', 'Jason Herzog', 'Finalização (Katagatame)', '14 minutes 46 seconds', 3),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Tagir Ulanbekov', 'Allan Nascimento', 'Peso-mosca', 'Daniel Movahedi', 'Decisão Dividida', '15 minutes', 3)

) AS dados(evento_nome, data_luta, lutador_1, lutador_2, categoria_nome,
           arbitro_nome, metodo, duracao, num_rounds)
JOIN evento e
    ON LOWER(e.nome) = LOWER(dados.evento_nome)
   AND e.data_evento = dados.data_luta
JOIN categoria c
    ON LOWER(c.nome) = LOWER(dados.categoria_nome)
JOIN arbitro a
    ON LOWER(a.nome) = LOWER(dados.arbitro_nome)
JOIN lutador l1
    ON LOWER(l1.nome) = LOWER(dados.lutador_1)
JOIN lutador l2
    ON LOWER(l2.nome) = LOWER(dados.lutador_2)
WHERE NOT EXISTS (
    SELECT 1
    FROM luta existente
    WHERE existente.id_evento = e.id_evento
      AND existente.data_luta = dados.data_luta
      AND existente.id_categoria = c.id_categoria
      AND existente.id_arbitro = a.id_arbitro
      AND existente.metodo_finalizacao IS NOT DISTINCT FROM dados.metodo
      AND existente.duracao IS NOT DISTINCT FROM dados.duracao::INTERVAL
      AND existente.num_rounds = dados.num_rounds
      -- Se a luta ja possui participantes, eles precisam ser os dois
      -- lutadores informados neste registro. Isso evita confundir combates.
      AND NOT EXISTS (
          SELECT 1
          FROM participacao p_existente
          WHERE p_existente.id_luta = existente.id_luta
            AND p_existente.id_lutador NOT IN (l1.id_lutador, l2.id_lutador)
      )
);

-- ------------------------------------------------------------
-- 11. PARTICIPAÇÕES
-- Cada linha associa um lutador a uma luta e registra seu resultado.
-- As 44 participações são informadas diretamente, sem tabela intermediária.
-- ------------------------------------------------------------
INSERT INTO participacao (id_luta, id_lutador, resultado, favorito)
SELECT
    l.id_luta,
    lu.id_lutador,
    dados.resultado,
    FALSE
FROM (VALUES

    ('UFC 138: Leben vs Munoz', DATE '2011-11-05', 'Peso-meio-médio', 'Dan Miragliotta', 'Finalização', '00:03:32', 3, 'Papy Abedi', 'Thiago Alves', 'DERROTA'),
    ('UFC 138: Leben vs Munoz', DATE '2011-11-05', 'Peso-meio-médio', 'Dan Miragliotta', 'Finalização', '00:03:32', 3, 'Thiago Alves', 'Papy Abedi', 'VITORIA'),
    ('UFC Fight Night: Felder vs. Hooker', DATE '2020-02-22', 'Peso-pena', 'Marc Goddard', 'KO/TKO', '00:03:21', 3, 'Kevin Aguilar', 'Zubaira Tukhugov', 'DERROTA'),
    ('UFC Fight Night: Felder vs. Hooker', DATE '2020-02-22', 'Peso-pena', 'Marc Goddard', 'KO/TKO', '00:03:21', 3, 'Zubaira Tukhugov', 'Kevin Aguilar', 'VITORIA'),
    ('UFC Fight Night: Dos Santos vs. Ivanov', DATE '2018-07-14', 'Peso-palha feminino', 'Herb Dean', 'Decisão Unânime', '00:15:00', 3, 'Jessica Aguilar', 'Jodie Esquibel', 'VITORIA'),
    ('UFC Fight Night: Dos Santos vs. Ivanov', DATE '2018-07-14', 'Peso-palha feminino', 'Herb Dean', 'Decisão Unânime', '00:15:00', 3, 'Jodie Esquibel', 'Jessica Aguilar', 'DERROTA'),
    ('UFC 116: Lesnar vs Carwin', DATE '2010-07-03', 'Peso-médio', 'Herb Dean', 'Finalização', '00:14:40', 3, 'Chris Leben', 'Yoshihiro Akiyama', 'VITORIA'),
    ('UFC 116: Lesnar vs Carwin', DATE '2010-07-03', 'Peso-médio', 'Herb Dean', 'Finalização', '00:14:40', 3, 'Yoshihiro Akiyama', 'Chris Leben', 'DERROTA'),
    ('UFC Fight Night: Swanson vs. Ortega', DATE '2017-12-09', 'Peso-galo', 'Josh Rosenthal', 'Decisão Unânime', '00:15:00', 3, 'Iuri Alcantara', 'Alejandro Perez', 'DERROTA'),
    ('UFC Fight Night: Swanson vs. Ortega', DATE '2017-12-09', 'Peso-galo', 'Josh Rosenthal', 'Decisão Unânime', '00:15:00', 3, 'Alejandro Perez', 'Iuri Alcantara', 'VITORIA'),
    ('UFC 136: Edgar vs. Maynard 3', DATE '2011-10-08', 'Peso-pena', 'Dan Miragliotta', 'Decisão Unânime', '00:25:00', 5, 'Jose Aldo', 'Kenny Florian', 'VITORIA'),
    ('UFC 136: Edgar vs. Maynard 3', DATE '2011-10-08', 'Peso-pena', 'Dan Miragliotta', 'Decisão Unânime', '00:25:00', 5, 'Kenny Florian', 'Jose Aldo', 'DERROTA'),
    ('UFC 60: Hughes vs Gracie', DATE '2006-05-27', 'Peso-meio-médio', 'Steve Mazzagatti', 'Decisão Unânime', '00:15:00', 3, 'Diego Sanchez', 'John Alessio', 'VITORIA'),
    ('UFC 60: Hughes vs Gracie', DATE '2006-05-27', 'Peso-meio-médio', 'Steve Mazzagatti', 'Decisão Unânime', '00:15:00', 3, 'John Alessio', 'Diego Sanchez', 'DERROTA'),
    ('UFC Fight Night: Till vs. Masvidal', DATE '2019-03-16', 'Peso-pena', 'Leon Roberts', 'Decisão Unânime', '00:15:00', 3, 'Arnold Allen', 'Jordan Rinaldi', 'VITORIA'),
    ('UFC Fight Night: Till vs. Masvidal', DATE '2019-03-16', 'Peso-pena', 'Leon Roberts', 'Decisão Unânime', '00:15:00', 3, 'Jordan Rinaldi', 'Arnold Allen', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Marc Goddard', 'Finalização', '00:08:02', 5, 'Glover Teixeira', 'Jan Blachowicz', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Marc Goddard', 'Finalização', '00:08:02', 5, 'Jan Blachowicz', 'Glover Teixeira', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-galo', 'Jason Herzog', 'Decisão Unânime', '25 minutes', 5, 'Petr Yan', 'Cory Sandhagen', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-galo', 'Jason Herzog', 'Decisão Unânime', '25 minutes', 5, 'Cory Sandhagen', 'Petr Yan', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-leve', 'Daniel Movahedi', 'Finalização (Kimura)', '2 minutes 25 seconds', 3, 'Islam Makhachev', 'Dan Hooker', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-leve', 'Daniel Movahedi', 'Finalização (Kimura)', '2 minutes 25 seconds', 3, 'Dan Hooker', 'Islam Makhachev', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Alexander Volkov', 'Marcin Tybura', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Marcin Tybura', 'Alexander Volkov', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-médio', 'Jason Herzog', 'Finalização (Mata-leão)', '3 minutes 16 seconds', 3, 'Khamzat Chimaev', 'Li Jingliang', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-médio', 'Jason Herzog', 'Finalização (Mata-leão)', '3 minutes 16 seconds', 3, 'Li Jingliang', 'Khamzat Chimaev', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Magomed Ankalaev', 'Volkan Oezdemir', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Volkan Oezdemir', 'Magomed Ankalaev', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-palha feminino', 'Daniel Movahedi', 'Decisão Unânime', '15 minutes', 3, 'Amanda Ribas', 'Virna Jandiroba', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-palha feminino', 'Daniel Movahedi', 'Decisão Unânime', '15 minutes', 3, 'Virna Jandiroba', 'Amanda Ribas', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pena', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Zubaira Tukhugov', 'Ricardo Ramos', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pena', 'Marc Goddard', 'Decisão Unânime', '15 minutes', 3, 'Ricardo Ramos', 'Zubaira Tukhugov', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-médio', 'Jason Herzog', 'Decisão Unânime', '15 minutes', 3, 'Albert Duraev', 'Roman Kopylov', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-médio', 'Jason Herzog', 'Decisão Unânime', '15 minutes', 3, 'Roman Kopylov', 'Albert Duraev', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-médio', 'Vyacheslav Kiselev', 'Decisão Unânime', '15 minutes', 3, 'Elizeu Zaleski dos Santos', 'Benoit Saint Denis', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-médio', 'Vyacheslav Kiselev', 'Decisão Unânime', '15 minutes', 3, 'Benoit Saint Denis', 'Elizeu Zaleski dos Santos', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Daniel Movahedi', 'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3, 'Michal Oleksiejczuk', 'Shamil Gamzatov', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-meio-pesado', 'Daniel Movahedi', 'Nocaute Técnico (Socos)', '3 minutes 31 seconds', 3, 'Shamil Gamzatov', 'Michal Oleksiejczuk', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pena', 'Marc Goddard', 'Nocaute (Joelhada)', '5 minutes 14 seconds', 3, 'Lerone Murphy', 'Makwan Amirkhani', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-pena', 'Marc Goddard', 'Nocaute (Joelhada)', '5 minutes 14 seconds', 3, 'Makwan Amirkhani', 'Lerone Murphy', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-médio', 'Jason Herzog', 'Finalização (Katagatame)', '14 minutes 46 seconds', 3, 'Andre Petroski', 'Yaozong Hu', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-médio', 'Jason Herzog', 'Finalização (Katagatame)', '14 minutes 46 seconds', 3, 'Yaozong Hu', 'Andre Petroski', 'DERROTA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-mosca', 'Daniel Movahedi', 'Decisão Dividida', '15 minutes', 3, 'Tagir Ulanbekov', 'Allan Nascimento', 'VITORIA'),
    ('UFC 267: Blachowicz vs. Teixeira', DATE '2021-10-30', 'Peso-mosca', 'Daniel Movahedi', 'Decisão Dividida', '15 minutes', 3, 'Allan Nascimento', 'Tagir Ulanbekov', 'DERROTA')

) AS dados(
    evento_nome,
    data_luta,
    categoria_nome,
    arbitro_nome,
    metodo,
    duracao,
    num_rounds,
    nome_lutador,
    nome_adversario,
    resultado
)
JOIN evento e
    ON LOWER(e.nome) = LOWER(dados.evento_nome)
   AND e.data_evento = dados.data_luta
JOIN categoria c
    ON LOWER(c.nome) = LOWER(dados.categoria_nome)
JOIN arbitro a
    ON LOWER(a.nome) = LOWER(dados.arbitro_nome)
JOIN lutador lu
    ON LOWER(lu.nome) = LOWER(dados.nome_lutador)
JOIN lutador adversario
    ON LOWER(adversario.nome) = LOWER(dados.nome_adversario)
JOIN luta l
    ON l.id_evento = e.id_evento
   AND l.data_luta = dados.data_luta
   AND l.id_categoria = c.id_categoria
   AND l.id_arbitro = a.id_arbitro
   AND l.metodo_finalizacao IS NOT DISTINCT FROM dados.metodo
   AND l.duracao IS NOT DISTINCT FROM dados.duracao::INTERVAL
   AND l.num_rounds = dados.num_rounds
   -- Nao associa participantes a uma luta semelhante que possua outro atleta.
   AND NOT EXISTS (
       SELECT 1
       FROM participacao p_outro
       WHERE p_outro.id_luta = l.id_luta
         AND p_outro.id_lutador NOT IN (lu.id_lutador, adversario.id_lutador)
   )
WHERE NOT EXISTS (
    SELECT 1
    FROM participacao p
    WHERE p.id_luta = l.id_luta
      AND p.id_lutador = lu.id_lutador
);

-- ------------------------------------------------------------


-- 12. RELACIONAMENTO COMPETE DERIVADO DAS NOVE LUTAS DO PRIMEIRO LOTE
INSERT INTO lutador_categoria (id_lutador, id_categoria)
SELECT l.id_lutador, c.id_categoria
FROM (VALUES

    ('Papy Abedi', 'Peso-meio-médio'),
    ('Thiago Alves', 'Peso-meio-médio'),
    ('Kevin Aguilar', 'Peso-pena'),
    ('Zubaira Tukhugov', 'Peso-pena'),
    ('Jessica Aguilar', 'Peso-palha feminino'),
    ('Jodie Esquibel', 'Peso-palha feminino'),
    ('Chris Leben', 'Peso-médio'),
    ('Yoshihiro Akiyama', 'Peso-médio'),
    ('Iuri Alcantara', 'Peso-galo'),
    ('Alejandro Perez', 'Peso-galo'),
    ('Jose Aldo', 'Peso-pena'),
    ('Kenny Florian', 'Peso-pena'),
    ('Diego Sanchez', 'Peso-meio-médio'),
    ('John Alessio', 'Peso-meio-médio'),
    ('Arnold Allen', 'Peso-pena'),
    ('Jordan Rinaldi', 'Peso-pena'),
    ('Glover Teixeira', 'Peso-meio-pesado'),
    ('Jan Blachowicz', 'Peso-meio-pesado')

) AS dados(nome_lutador, categoria_nome)
JOIN lutador l
    ON LOWER(l.nome) = LOWER(dados.nome_lutador)
JOIN categoria c
    ON LOWER(c.nome) = LOWER(dados.categoria_nome)
WHERE NOT EXISTS (
    SELECT 1 FROM lutador_categoria lc
    WHERE lc.id_lutador = l.id_lutador
      AND lc.id_categoria = c.id_categoria
);


-- 13. CONQUISTA DE TÍTULO
-- Reinado de Glover Teixeira: conquista em 30/10/2021 e perda em 11/06/2022.
-- A chave composta (id_lutador, id_titulo) é respeitada.
-- ------------------------------------------------------------
INSERT INTO conquista_de_titulo
(id_lutador, id_titulo, data_perda, data_conquista)
SELECT l.id_lutador, t.id_titulo, DATE '2022-06-11', DATE '2021-10-30'
FROM lutador l
JOIN titulo t
    ON LOWER(t.nome) = LOWER('Cinturão UFC - Peso-meio-pesado masculino')
WHERE LOWER(l.nome) = LOWER('Glover Teixeira')
  AND NOT EXISTS (
      SELECT 1 FROM conquista_de_titulo ct
      WHERE ct.id_lutador = l.id_lutador
        AND ct.id_titulo = t.id_titulo
  );

-- ------------------------------------------------------------
-- 14. ODDS
-- Nenhuma cotação foi inserida no conjunto original, pois não há identificação
-- confiável da casa de apostas para os valores agregados da fonte consultada.
-- ------------------------------------------------------------

COMMIT;

-- ============================================================
-- CONSULTAS DE CONFERÊNCIA (não alteram os dados)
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

-- Conferir categorias associadas a cada lutador.
SELECT
    lu.nome AS lutador,
    c.nome AS categoria
FROM lutador_categoria lc
JOIN lutador lu ON lu.id_lutador = lc.id_lutador
JOIN categoria c ON c.id_categoria = lc.id_categoria
ORDER BY lu.nome, c.nome;

-- Conferir lutas, eventos, árbitros, participantes e resultados.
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
ORDER BY l.data_luta, e.nome, lut.nome;

-- Conferir a quantidade de participantes de cada luta.
SELECT
    l.id_luta,
    e.nome AS evento,
    l.data_luta,
    COUNT(p.id_lutador) AS quantidade_participantes
FROM luta l
JOIN evento e ON e.id_evento = l.id_evento
LEFT JOIN participacao p ON p.id_luta = l.id_luta
GROUP BY l.id_luta, e.nome, l.data_luta
ORDER BY l.data_luta, l.id_luta;
