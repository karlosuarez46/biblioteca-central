-- =====================================================
-- SECCIÓN 4: ANÁLISIS AGREGADO CON GROUP BY Y HAVING
-- =====================================================

-- 4.1 Encontrar las categorías con más de 3 libros
SELECT 
    '=== 4.1 Categorías con más de 3 libros ===' AS Consulta;

SELECT 
    bc.CategoryName,
    COUNT(b.BookID) AS TotalLibros
FROM BookCategories bc
LEFT JOIN Books b ON bc.CategoryID = b.CategoryID
GROUP BY bc.CategoryID, bc.CategoryName
HAVING COUNT(b.BookID) > 3;

-- 4.2 Mostrar los usuarios que tienen más de 2 libros reservados
SELECT 
    '=== 4.2 Usuarios con más de 2 reservas ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    COUNT(r.ReservationID) AS TotalReservas
FROM Users u
INNER JOIN Reservations r ON u.UserID = r.UserID
GROUP BY u.UserID, u.FirstName, u.LastName
HAVING COUNT(r.ReservationID) > 2;