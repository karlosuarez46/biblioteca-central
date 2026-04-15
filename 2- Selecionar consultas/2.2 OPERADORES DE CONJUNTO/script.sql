- =====================================================
-- SECCIÓN 2: OPERADORES DE CONJUNTO
-- =====================================================

-- 2.1 Encontrar los títulos de los libros que han sido 
-- reservados, pero no prestados
SELECT 
    '=== 2.1 Libros reservados pero NO prestados ===' AS Consulta;

SELECT b.Title 
FROM Books b
INNER JOIN Reservations r ON b.BookID = r.BookID
LEFT JOIN Loans l ON b.BookID = l.BookID
WHERE l.BookID IS NULL;

-- 2.2 Encontrar los títulos de los libros que han sido 
-- prestados, pero no reservados
SELECT 
    '=== 2.2 Libros prestados pero NO reservados ===' AS Consulta;

SELECT b.Title 
FROM Books b
INNER JOIN Loans l ON b.BookID = l.BookID
LEFT JOIN Reservations r ON b.BookID = r.BookID
WHERE r.BookID IS NULL;
