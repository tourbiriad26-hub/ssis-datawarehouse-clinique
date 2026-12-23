--Creation de l'entrepôtg
CREATE DATABASE DW_CLINIQUE;
GO
USE DW_CLINIQUE;


-- Tables de dimensions
CREATE TABLE Dim_Localisation (
    id_localisation int IDENTITY(1,1) PRIMARY KEY,
    ville NVARCHAR(35),
    departement NVARCHAR(2)
);

CREATE TABLE Dim_Temps (
    id_temps int IDENTITY(1,1) PRIMARY KEY,
    Trimestre int,
    Semestre int,
    Annee int
);

CREATE TABLE Dim_animal (
    id_animal int IDENTITY(1,1) PRIMARY KEY,
    AniType NVARCHAR(50),
    AniRace NVARCHAR(50)
);

-- Table de faits
CREATE TABLE Fait_Animal (
    id_localisation INT REFERENCES Dim_Localisation(id_localisation),
    id_animal int REFERENCES Dim_animal(id_animal),
    id_temps int REFERENCES Dim_Temps(id_temps),
    nb_visite INT,
    nb_client INT,
    nb_animal INT,
    CA_clinique Numeric(10,2),
    CA_med Numeric(10,2),
    CA_trai Numeric(10,2),
    PRIMARY KEY (id_localisation,id_animal,id_temps)
);