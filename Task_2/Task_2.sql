CREATE DATABASE IF NOT EXISTS media_db;
USE media_db;

CREATE TABLE media (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    type ENUM('song', 'movie', 'book', 'game'),
    release_year YEAR,
    duration TIME,
    rating DECIMAL(2,1),
    is_available BOOLEAN,
    metadata JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO media (title, type, release_year, duration, rating, is_available, metadata) VALUES
    ('abc', 'song', '2020', '00:03:45', 8.5, TRUE, '{"composer": "Pavel", "genre": "test"}'),
    ('def', 'movie', '2019', '02:15:00', 9.1, FALSE, '{"director": "Pavel", "actors": ["test1", "test2"]}'),
    ('ghi', 'book', '2021', NULL, 7.9, TRUE, '{"author": "Pavel", "pages": 666}'),
    ('jkl', 'game', '2022', '01:30:00', 8.8, TRUE, '{"developer": "studio_test", "platforms": ["pc"]}'),
    ('mno', 'song', '2023', '00:04:20', 7.5, TRUE, '{"composer": "Pavel", "genre": "test"}');