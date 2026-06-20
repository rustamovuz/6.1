-- ============ car ===================
CREATE DATABASE car;

CREATE TABLE cars (
    id SERIAL PRIMARY KEY,
    brand VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    year INT NOT NULL,
    color VARCHAR(50),
    price DECIMAL(10,2)
);

ALTER TABLE cars ADD COLUMN owner_name VARCHAR(100);

ALTER TABLE cars RENAME owner_name TO owner;

ALTER TABLE cars DROP COLUMN color;

ALTER TABLE cars RENAME TO vehicles;

INSERT INTO vehicles (brand, model, year, price, owner) VALUES
('Toyota', 'Camry', 2020, 25000.00, 'bekzod'),
('BMW', 'm8', 2021, 225000.00, 'firdavs'),
('Mercedes', 'cls', 2022, 135000.00, 'jonibek');

SELECT * FROM vehicles;

UPDATE vehicles SET price = 27000.00 WHERE brand = 'Toyota';

DELETE FROM vehicles WHERE brand = 'BMW';

-- =================== fruit ===============
CREATE DATABASE fruit;

CREATE TABLE fruits (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    color VARCHAR(50),
    weight DECIMAL(5,2),
    country VARCHAR(100),
    price DECIMAL(8,2)
);

ALTER TABLE fruits ADD COLUMN season VARCHAR(50);
ALTER TABLE fruits RENAME COLUMN season TO harvest_season;
ALTER TABLE fruits DROP COLUMN country;
ALTER TABLE fruits RENAME TO fresh_fruits;

INSERT INTO fresh_fruits (name, color, weight, price, harvest_season) VALUES
('Dragon Fruit', 'Red', 0.20, 3.50, 'Autumn'),
('Banana', 'Yellow', 0.15, 1.20, 'Summer'),
('Mango', 'Orange', 0.30, 5.00, 'Summer');

SELECT * FROM fresh_fruits;
UPDATE fresh_fruits SET price = 9.00 WHERE name = 'Mango';
DELETE FROM fresh_fruits WHERE name = 'Banana';

--============== animl ==============
CREATE DATABASE animal;

CREATE TABLE animals (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    species VARCHAR(100),
    age INT,
    habitat VARCHAR(100),
    weight DECIMAL(8,2)
);

ALTER TABLE animals ADD COLUMN trainer VARCHAR(100);
ALTER TABLE animals RENAME COLUMN trainer TO caretaker;
ALTER TABLE animals DROP COLUMN habitat;
ALTER TABLE animals RENAME TO wild_animals;

INSERT INTO wild_animals (name, species, age, weight, caretaker) VALUES
('Jim', 'Lion', 5, 190.00, 'artur'),
('mobo', 'Elephant', 12, 4500.00, 'Nazokat'),
('ZirvA', 'eagle', 3, 160.00, 'Xudayor');

SELECT * FROM wild_animals;
UPDATE wild_animals SET age = 6 WHERE name = 'Jim';
DELETE FROM wild_animals WHERE name = 'Zirva';