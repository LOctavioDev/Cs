CREATE DATABASE DBEXAMEN;
GO
USE DBEXAMEN;
GO

CREATE TABLE Categorias (
    Id INT IDENTITY PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE Libros (
    Id INT IDENTITY PRIMARY KEY,
    Titulo NVARCHAR(50) NOT NULL,
    Autor NVARCHAR(50) NOT NULL,
    Editorial NVARCHAR(50) NOT NULL,
    Idioma NVARCHAR(50) NOT NULL,
    Fecha_Lanzamiento DATETIME,
    CategoriaId INT NULL,
    CONSTRAINT FK_Libros_Categorias FOREIGN KEY (CategoriaId) REFERENCES Categorias(Id)
);
GO

INSERT INTO Categorias (Nombre) VALUES ('Ficcion'), ('Ciencia'), ('Historia');
GO

-- GET ALL
CREATE PROCEDURE sp_Libro_GetAll
AS BEGIN
    SELECT l.Id, l.Titulo, l.Autor, l.Editorial, l.Idioma, l.Fecha_lanzamiento, l.CategoriaId, c.Nombre AS CategoriaNombre 
    FROM Libros l
    INNER JOIN Categorias c ON l.CategoriaId = c.Id
    ORDER BY l.Id DESC;
END;
GO

-- GET BY ID
CREATE PROCEDURE sp_Libro_GetById
    @Id INT
AS BEGIN
    SELECT Id, Titulo, Autor, Editorial, Idioma, Fecha_lanzamiento, CategoriaId 
    FROM Libros 
    WHERE Id = @Id;
END;
GO

-- CREATE
CREATE PROCEDURE sp_Libro_Create
    @Titulo NVARCHAR(50),
    @Autor NVARCHAR(50),
    @Editorial NVARCHAR(50),
    @Idioma NVARCHAR(50),
    @Fecha_lanzamiento DATETIME,
    @CategoriaId INT
AS BEGIN
    INSERT INTO Libros (Titulo, Autor, Editorial, Idioma, Fecha_Lanzamiento, CategoriaId) 
    VALUES (@Titulo, @Autor, @Editorial, @Idioma, @Fecha_lanzamiento, @CategoriaId);
END;
GO

-- UPDATE
CREATE PROCEDURE sp_Libros_Update
    @Id INT,
    @Titulo NVARCHAR(50),
    @Autor NVARCHAR(50),
    @Editorial NVARCHAR(50),
    @Idioma NVARCHAR(50),
    @Fecha_lanzamiento DATETIME,
    @CategoriaId INT
AS BEGIN
    UPDATE Libros
    SET Titulo = @Titulo, Autor = @Autor, Editorial = @Editorial, Idioma = @Idioma, 
        Fecha_Lanzamiento = @Fecha_lanzamiento, CategoriaId = @CategoriaId 
    WHERE Id = @Id;
END;
GO

-- DELETE 
CREATE PROCEDURE sp_Libros_Delete
    @Id INT
AS BEGIN
    DELETE FROM Libros WHERE Id = @Id;
END;
GO

-- CATEGORIAS GET ALL
CREATE PROCEDURE sp_Categorias_GetAll
AS BEGIN
    SELECT Id, Nombre FROM Categorias ORDER BY Nombre;
END;
GO