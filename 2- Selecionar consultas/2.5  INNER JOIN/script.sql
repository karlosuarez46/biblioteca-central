

-- =====================================================
-- SECCIÓN 5: INNER JOIN
-- =====================================================

-- 5.1 Mostrar un listado de los nombres de usuarios y 
-- los títulos de los libros que han sido prestados
SELECT 
    '=== 5.1 Usuarios y libros prestados ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    b.Title
FROM Users u
INNER JOIN Loans l ON u.UserID = l.UserID
INNER JOIN Books b ON l.BookID = b.BookID;

-- 5.2 Mostrar los nombres de usuarios y los títulos 
-- de los libros que han reservado
SELECT 
    '=== 5.2 Usuarios y libros reservados ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    b.Title,
    r.ReservationDate
FROM Users u
INNER JOIN Reservations r ON u.UserID = r.UserID
INNER JOIN Books b ON r.BookID = b.BookID;