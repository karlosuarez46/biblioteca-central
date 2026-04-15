

-- =====================================================
-- SECCIÓN 8: FUNCIONES ESPECIALIZADAS
-- =====================================================

-- 8.1 Mostrar un listado de los títulos de los libros en mayúsculas

SELECT UPPER(Title) AS TituloMayusculas
FROM Books;


-- 8.2 Mostrar los nombres de los usuarios concatenados 
-- en un solo campo (Nombre Completo)

SELECT CONCAT(FirstName, ' ', LastName) AS NombreCompleto
FROM Users;