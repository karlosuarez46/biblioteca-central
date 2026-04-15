

-- =====================================================
-- SECCIÓN 8: FUNCIONES ESPECIALIZADAS
-- =====================================================

-- 8.1 Mostrar un listado de los títulos de los libros en mayúsculas
SELECT 
    '=== 8.1 Títulos en mayúsculas ===' AS Consulta;

SELECT 
    UPPER(Title) AS TituloMayusculas
FROM Books;

-- 8.2 Mostrar los nombres de los usuarios concatenados 
-- en un solo campo (Nombre Completo)
SELECT 
    '=== 8.2 Nombres concatenados ===' AS Consulta;

SELECT 
    CONCAT(FirstName, ' ', LastName) AS NombreCompleto
FROM Users;
