

-- =====================================================
-- SECCIÓN 6: LEFT JOIN
-- =====================================================

-- 6.1 Listar todos los libros junto con el nombre del 
-- usuario que los reservó, si es que existe una reserva
SELECT 
    '=== 6.1 Todos los libros con usuario que reservó ===' AS Consulta;

SELECT 
    b.Title,
    u.FirstName,
    u.LastName
FROM Books b
LEFT JOIN Reservations r ON b.BookID = r.BookID
LEFT JOIN Users u ON r.UserID = u.UserID;

-- 6.2 Listar todos los usuarios junto con el título del 
-- libro prestado, si existe un préstamo
SELECT 
    '=== 6.2 Todos los usuarios con libro prestado ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    b.Title
FROM Users u
LEFT JOIN Loans l ON u.UserID = l.UserID
LEFT JOIN Books b ON l.BookID = b.BookID;