


-- =====================================================
-- SECCIÓN 7: RIGHT JOIN
-- =====================================================

-- 7.1 Listar todos los libros junto con los nombres de 
-- los usuarios que los han reservado, incluyendo libros sin reservas
SELECT 
    '=== 7.1 Libros con usuarios que reservaron (RIGHT JOIN) ===' AS Consulta;

SELECT 
    b.Title,
    u.FirstName,
    u.LastName
FROM Reservations r
RIGHT JOIN Books b ON r.BookID = b.BookID
LEFT JOIN Users u ON r.UserID = u.UserID;

-- 7.2 Lista todos los usuarios junto con los títulos de 
-- los libros prestados, incluyendo usuarios sin préstamos
SELECT 
    '=== 7.2 Usuarios con libros prestados (RIGHT JOIN) ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    b.Title
FROM Loans l
RIGHT JOIN Users u ON l.UserID = u.UserID
LEFT JOIN Books b ON l.BookID = b.BookID;