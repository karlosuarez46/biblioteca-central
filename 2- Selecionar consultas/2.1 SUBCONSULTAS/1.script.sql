

-- =====================================================
-- SECCIÓN 1: SUBCONSULTAS
-- =====================================================

-- 1.1 Obtener los nombres y apellidos de los usuarios 
-- que han reservado un libro de la categoría "Fiction"
SELECT FirstName, LastName
FROM Users
WHERE UserID IN (
    SELECT r.UserID 
    FROM Reservations r
    INNER JOIN Books b ON r.BookID = b.BookID
    INNER JOIN BookCategories bc ON b.CategoryID = bc.CategoryID
    WHERE bc.CategoryName = 'Fiction'
)



-- 1.2 Mostrar el título y autor de los libros que están prestados

SELECT Title, Author
FROM Books
WHERE BookID IN (
    SELECT BookID 
    FROM Loans 
    WHERE ReturnDate IS NULL
);