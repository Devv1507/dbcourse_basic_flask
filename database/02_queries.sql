-- listado de libros prestados por el usuario 1
SELECT * FROM book b
JOIN borrow br ON br.book_id = b.book_id
WHERE br.user_id = 1;

-- listado de libros que deben entregarse entre el 26 y el 28 de noviembre
SELECT * FROM book b
JOIN borrow br ON br.book_id = b.book_id
WHERE br.due_date BETWEEN '2025-11-26' AND '2025-11-28';
