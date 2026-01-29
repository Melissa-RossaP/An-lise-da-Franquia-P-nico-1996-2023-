
--Pânico: Melhores filmes baseado nas avaliações!

DROP TABLE IF EXISTS Avaliacoes;
DROP TABLE IF EXISTS FilmeAtores;
DROP TABLE IF EXISTS Atores;
DROP TABLE IF EXISTS Filmes;


CREATE TABLE Filmes (
 id INTEGER PRIMARY KEY,
 titulo TEXT,
 ano INTEGER,
 nota_rotten REAL,
 nota_Imdb REAL
);

CREATE TABLE Atores(
 id TEXT PRIMARY KEY,
 nome TEXT
);

CREATE TABLE FilmeAtores (
 id INTEGER PRIMARY KEY,
 filme_id INTEGER,
 ator_id TEXT,
 FOREIGN KEY(filme_id) REFERENCES Filmes(id),
 FOREIGN KEY(ator_id) REFERENCES Atores(id)
);

CREATE TABLE Avaliacoes (
    id INTEGER PRIMARY KEY,
    filme_id INTEGER,
    fonte TEXT,
    nota REAL,
    tipo TEXT,
    FOREIGN KEY(filme_id) REFERENCES Filmes(id)
);


INSERT INTO Filmes VALUES (1, 'Pânico', 1996, 78, 7.3);
INSERT INTO Filmes VALUES (2, 'Pânico 2', 1997, 83, 6.9);
INSERT INTO Filmes VALUES (3, 'Pânico 3', 2000, 41, 5.7);
INSERT INTO Filmes VALUES (4, 'Pânico 4', 2011, 60, 6.2);
INSERT INTO Filmes VALUES (5, 'Pânico (reboot)', 2022, 76, 6.3);
INSERT INTO Filmes VALUES (6, 'Pânico VI', 2023, 77, 6.6);


INSERT INTO Atores VALUES ('A1', 'Neve Campbell');
INSERT INTO Atores VALUES ('A2', 'Courteney Cox');
INSERT INTO Atores VALUES ('A3', 'David Arquette');
INSERT INTO Atores VALUES ('A4', 'Jada Pinkett Smith');
INSERT INTO Atores VALUES ('A5', 'Heather Graham');
INSERT INTO Atores VALUES ('A6', 'Sarah Michelle Gellar');
INSERT INTO Atores VALUES ('A7', 'Melissa Barrera');
INSERT INTO Atores VALUES ('A8', 'Jenna Ortega');


INSERT INTO FilmeAtores VALUES (1, 1, 'A1');
INSERT INTO FilmeAtores VALUES (2, 1, 'A2');
INSERT INTO FilmeAtores VALUES (3, 1, 'A3');
INSERT INTO FilmeAtores VALUES (4, 2, 'A1');
INSERT INTO FilmeAtores VALUES (5, 2, 'A2');
INSERT INTO FilmeAtores VALUES (6, 2, 'A3');
INSERT INTO FilmeAtores VALUES (7, 2, 'A4');
INSERT INTO FilmeAtores VALUES (8, 3, 'A1');
INSERT INTO FilmeAtores VALUES (9, 3, 'A2');
INSERT INTO FilmeAtores VALUES (10, 3, 'A3');
INSERT INTO FilmeAtores VALUES (11, 4, 'A1');
INSERT INTO FilmeAtores VALUES (12, 4, 'A2');
INSERT INTO FilmeAtores VALUES (13, 4, 'A3');
INSERT INTO FilmeAtores VALUES (14, 5, 'A7');
INSERT INTO FilmeAtores VALUES (15, 5, 'A8');
INSERT INTO FilmeAtores VALUES (16, 6, 'A7');
INSERT INTO FilmeAtores VALUES (17, 6, 'A8');


INSERT INTO Avaliacoes VALUES (1, 1, 'RottenTomatoes', 78, 'critica');
INSERT INTO Avaliacoes VALUES (2, 1, 'IMDb', 7.3, 'publico');
INSERT INTO Avaliacoes VALUES (3, 2, 'RottenTomatoes', 83, 'critica');
INSERT INTO Avaliacoes VALUES (4, 2, 'IMDb', 6.9, 'publico');
INSERT INTO Avaliacoes VALUES (5, 3, 'RottenTomatoes', 41, 'critica');
INSERT INTO Avaliacoes VALUES (6, 3, 'IMDb', 5.7, 'publico');
INSERT INTO Avaliacoes VALUES (7, 4, 'RottenTomatoes', 60, 'critica');
INSERT INTO Avaliacoes VALUES (8, 4, 'IMDb', 6.2, 'publico');
INSERT INTO Avaliacoes VALUES (9, 5, 'RottenTomatoes', 76, 'critica');
INSERT INTO Avaliacoes VALUES (10, 5, 'IMDb', 6.3, 'publico');
INSERT INTO Avaliacoes VALUES (11, 6, 'RottenTomatoes', 77, 'critica');
INSERT INTO Avaliacoes VALUES (12, 6, 'IMDb', 6.6, 'publico');


SELECT 
    F.titulo,
    ((F.nota_rotten + F.nota_imdb*10)/2) AS nota_media,
    Atores.nome AS ator_principal,
    (SELECT AVG(nota) FROM Avaliacoes 
     WHERE filme_id = F.id AND tipo='critica') AS nota_critica,
    (SELECT AVG(nota) FROM Avaliacoes 
     WHERE filme_id = F.id AND tipo='publico') AS nota_publico
FROM Filmes F
JOIN FilmeAtores FA ON F.id = FA.filme_id
JOIN Atores ON FA.ator_id = Atores.id
WHERE FA.id IN (
    SELECT MIN(id) FROM FilmeAtores FA2
    WHERE FA2.filme_id = F.id
)
ORDER BY nota_media DESC;
