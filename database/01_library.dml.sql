-- Inserción de registros en la tabla `book` (libros)
INSERT INTO book (book_name, book_publish_year) VALUES
('Cien años de soledad', 1967),
('El amor en los tiempos del cólera', 1985),
('1984', 1949),
('La sombra del viento', 2001),
('Don Quijote de la Mancha', 1605);

-- Inserción de registros en la tabla `user` (usuarios)
INSERT INTO tuser (user_first_name, user_last_name, user_email, user_address) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', ROW('Calle Falsa', '123')),
('Ana', 'Gómez', 'ana.gomez@email.com', ROW('Avenida Siempre Viva', '456')),
('Carlos', 'Martínez', 'carlos.martinez@email.com', ROW('Calle Mayor', '789')),
('Laura', 'Fernández', 'laura.fernandez@email.com', ROW('Calle de la Luna', '101')),
('Pedro', 'Rodríguez', 'pedro.rodriguez@email.com', ROW('Paseo de los Olivos', '202'));

-- Inserción de registros en la tabla `borrow` (préstamos)
INSERT INTO borrow (user_id, book_id, borrow_date, due_date) VALUES
(1, 1, NOW(), NOW() + INTERVAL '7 days'),
(2, 3, NOW(), NOW() + INTERVAL '14 days'),
(3, 2, NOW(), NOW() + INTERVAL '10 days'),
(4, 4, NOW(), NOW() + INTERVAL '5 days'),
(5, 5, NOW(), NOW() + INTERVAL '30 days');
