-- =====================================================
-- SECCIÓN 3: EXPRESIONES CONDICIONALES
-- =====================================================

-- 3.1 Mostrar un listado de todos los libros con un estado: 
-- "Disponible" si AvailableCopies > 0, o "Agotado" si no hay copias
SELECT 
    '=== 3.1 Estado de disponibilidad de libros ===' AS Consulta;

SELECT 
    Title,
    Author,
    AvailableCopies,
    CASE 
        WHEN AvailableCopies > 0 THEN 'Disponible'
        ELSE 'Agotado'
    END AS Estado
FROM Books;

-- 3.2 Mostrar los usuarios y clasifícalos como "Activo" 
-- si tienen libros prestados y "Sin actividad" si no
SELECT 
    '=== 3.2 Clasificación de usuarios por actividad ===' AS Consulta;

SELECT 
    u.FirstName,
    u.LastName,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM Loans l 
            WHERE l.UserID = u.UserID AND l.ReturnDate IS NULL
        ) THEN 'Activo'
        ELSE 'Sin actividad'
    END AS EstadoActividad
FROM Users u;