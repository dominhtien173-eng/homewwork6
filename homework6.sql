DROP DATABASE cinema_management;
CREATE DATABASE cinema_management;
USE cinema_management;

CREATE TABLE movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    age_limit INT,
    duration INT,
    status VARCHAR(50) DEFAULT 'showing'
);

CREATE TABLE screening_room (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100),
    status VARCHAR(50) DEFAULT 'available'
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    phone VARCHAR(20) UNIQUE
);

CREATE TABLE showtime (
    showtime_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    room_id INT,
    show_date DATETIME,
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES screening_room(room_id) ON DELETE CASCADE
);

CREATE TABLE ticket (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    showtime_id INT,
    seat_number VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (showtime_id) REFERENCES showtime(showtime_id) ON DELETE CASCADE
);

INSERT INTO movie (title, age_limit, duration) VALUES
('Avengers: Endgame', 13, 180),
('Fast & Furious 9', 16, 145),
('The Nun', 18, 120),
('Doraemon Movie', 0, 100);

INSERT INTO screening_room (room_name, status) VALUES
('Room 1', 'available'),
('Room 2', 'available'),
('Room 3', 'maintenance');

INSERT INTO customer (name, phone) VALUES
('Nguyen Van A', '0987654321'),
('Tran Thi B', '0912345678');

INSERT INTO showtime (movie_id, room_id, show_date) VALUES
(1, 1, '2026-05-02 10:00:00'),
(2, 1, '2026-05-02 14:00:00'),
(3, 2, '2026-05-02 18:00:00'),
(4, 3, '2026-05-02 20:00:00');

INSERT INTO ticket (customer_id, showtime_id, seat_number) VALUES
(1, 1, 'A1'),
(1, 2, 'A2'),
(2, 3, 'B1'),
(2, 4, 'B2');