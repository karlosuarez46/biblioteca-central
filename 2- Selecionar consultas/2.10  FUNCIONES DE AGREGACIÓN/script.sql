


-- =====================================================
-- SECCIÓN 10: FUNCIONES DE AGREGACIÓN
-- =====================================================

-- 10.1 Calcular el total de copias disponibles para cada categoría
SELECT 
    '=== 10.1 Copias disponibles por categoría ===' AS Consulta;

SELECT 
    bc.CategoryName,
    SUM(b.AvailableCopies) AS TotalCopiasDisponibles
FROM BookCategories bc
LEFT JOIN Books b ON bc.CategoryID = b.CategoryID
GROUP BY bc.CategoryID, bc.CategoryName;

-- 10.2 Encontrar el número total de libros prestados por cada usuario
SELECT 
    '=== 10.2 Libros prestados por usuario ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    COUNT(l.LoanID) AS TotalLibrosPrestados
FROM Users u
LEFT JOIN Loans l ON u.UserID = l.UserID
GROUP BY u.UserID, u.FirstName, u.LastName;