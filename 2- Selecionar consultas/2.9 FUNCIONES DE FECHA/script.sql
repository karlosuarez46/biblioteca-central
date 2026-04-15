

-- =====================================================
-- SECCIÓN 9: FUNCIONES DE FECHA
-- =====================================================

-- 9.1 Calcular el número de días que han pasado desde 
-- que se reservó cada libro
SELECT 
    '=== 9.1 Días transcurridos desde reserva ===' AS Consulta;

SELECT 
    r.ReservationID,
    b.Title,
    u.FirstName,
    u.LastName,
    r.ReservationDate,
    DATEDIFF(CURDATE(), r.ReservationDate) AS DiasTranscurridos
FROM Reservations r
INNER JOIN Books b ON r.BookID = b.BookID
INNER JOIN Users u ON r.UserID = u.UserID;

-- 9.2 Mostrar los préstamos que están pendientes de 
-- devolución (ReturnDate es NULL)
SELECT 
    '=== 9.2 Préstamos pendientes de devolución ===' AS Consulta;

SELECT 
    l.LoanID,
    u.FirstName,
    u.LastName,
    b.Title,
    l.LoanDate,
    l.ReturnDate
FROM Loans l
INNER JOIN Users u ON l.UserID = u.UserID
INNER JOIN Books b ON l.BookID = b.BookID
WHERE l.ReturnDate IS NULL;
