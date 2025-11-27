CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR NOT NULL,
    email VARCHAR UNIQUE NOT NULL,
    password VARCHAR NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Cars (
    id SERIAL PRIMARY KEY,
    model VARCHAR NOT NULL,
    year INT NOT NULL,
    price_per_day NUMERIC(10, 2) NOT NULL,
    availability BOOLEAN DEFAULT TRUE,
    owner_id INT REFERENCES Users(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Users (full_name, email, password) VALUES
('Ali Abdullayev', 'aliabdullayev@example.com', 'parol123'),
('Kamola Xushvaqtova', 'xushvaqtova@example.com', '12345parol'),
('Zafar Tashkentov', 'zafar_tashkentov@example.com', 'mypassword'),
('Mashhura Iskandarova', 'iskandarova@example.com', 'parolqaytar'),
('Dilmurodbek Qodirov', 'qodirov@example.com', 'parol2021'),
('Umidbek Tuxtayev', 'umidbektuxtayev@example.com', 'secret1234');

INSERT INTO Cars (model, year, price_per_day, availability, owner_id) VALUES
('Chevrolet UzGen', 2020, 30.00, TRUE, 1), 
('Ravon R2', 2018, 25.00, TRUE, 2),       
('Daewoo Nexia', 2015, 20.00, TRUE, 3),  
('Lacetti', 2016, 22.00, TRUE, NULL),      
('Samarqand', 2021, 35.00, TRUE, 4),   
('Damas', 2019, 18.00, TRUE, NULL);        

SELECT 
    u.full_name AS user_name,
    c.model AS car_model,
    c.year AS car_year,
    c.price_per_day,
    c.availability
FROM Users u
INNER JOIN Cars c ON u.id = c.owner_id
ORDER BY u.full_name;

SELECT 
    u.full_name AS user_name,
    c.model AS car_model,
    c.year AS car_year,
    c.price_per_day,
    c.availability
FROM Users u
RIGHT JOIN Cars c ON u.id = c.owner_id
ORDER BY c.model;

SELECT model,year,
SUM(price_per_day) AS total_price,
COUNT(*) AS car_count
FROM Cars
GROUP BY model,year
ORDER BY model,year;