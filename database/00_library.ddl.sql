-- Creacion de tipo compuesto para direccion
CREATE TYPE t_address AS (
    address_street VARCHAR(50),
    address_number VARCHAR(50)
);

-- Creacion de tabla de libros
CREATE TABLE book (
    book_id SERIAL PRIMARY KEY,
    book_name VARCHAR(100) NOT NULL,
    book_publish_year INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    book_avalaible BOOLEAN NOT NULL DEFAULT TRUE
);

-- Creacion de tabla de usuarios
CREATE TABLE tuser (
    user_id SERIAL PRIMARY KEY,
    user_first_name VARCHAR(50) NOT NULL,
    user_last_name VARCHAR(50) NOT NULL,
    user_email VARCHAR(100) NOT NULL,
    user_address t_address NOT NULL,
    user_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Creacion de tabla de prestamos
CREATE TABLE borrow (
    borrow_id SERIAL,
    user_id INT NOT NULL REFERENCES tuser(user_id) ON DELETE RESTRICT,
    book_id INT NOT NULL REFERENCES book(book_id) ON DELETE RESTRICT,
    borrow_date TIMESTAMP NOT NULL,
    due_date TIMESTAMP NOT NULL,
    UNIQUE (user_id, book_id, borrow_date),
    PRIMARY KEY (borrow_id)
);