CREATE DATABASE IF NOT EXISTS mechanic_workshop;
USE mechanic_workshop;

CREATE TABLE clients (
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(50) NOT NULL,
    Lname VARCHAR(50) NOT NULL,
    Address VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    TFN VARCHAR(11) UNIQUE
);

CREATE TABLE vehicle (
    idVehicle INT AUTO_INCREMENT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year_vehicle INT NOT NULL,
    plate VARCHAR(20) NOT NULL,
    idClient INT NOT NULL,
    CONSTRAINT fk_vehicle_client FOREIGN KEY (idClient) REFERENCES clients(idClient)
);

CREATE TABLE work_order (
    idwork_order INT AUTO_INCREMENT PRIMARY KEY,
    number VARCHAR(30) NOT NULL,
    issue_date DATE NOT NULL,
    value DECIMAL(10,2) NOT NULL,
    status ENUM('Ready', 'Awaiting', 'Working') NOT NULL,
    due_date DATE NOT NULL,
    labor_cost DECIMAL(10,2) NOT NULL,
    idVehicle INT NOT NULL,
    CONSTRAINT fk_id_vehicle FOREIGN KEY (idVehicle) REFERENCES vehicle(idVehicle)
);

CREATE TABLE service (
    idservice INT AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(200) NOT NULL,
    issue_date DATE NOT NULL,
    value DECIMAL(10,2) NOT NULL,
    status ENUM('Ready', 'Awaiting', 'Working') NOT NULL,
    due_date DATE NOT NULL,
    labor_cost DECIMAL(10,2) NOT NULL,
    idVehicle INT NOT NULL,
    CONSTRAINT fk_id_vehicle_service FOREIGN KEY (idVehicle) REFERENCES vehicle(idVehicle)
);

CREATE TABLE mechanic (
    idMechanic INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(50) NOT NULL,
    Lname VARCHAR(50) NOT NULL,
    Address VARCHAR(100),
    specialty VARCHAR(100) NOT NULL,
    idNumber VARCHAR(10) NOT NULL
);

CREATE TABLE mechanical_team (
    idMechanical_team INT AUTO_INCREMENT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL
);

CREATE TABLE customer_authorization (
    idCustomer_authorization INT AUTO_INCREMENT PRIMARY KEY,
    idClient INT NOT NULL,
    idwork_order INT NOT NULL,
    CONSTRAINT fk_idClient FOREIGN KEY (idClient) REFERENCES clients(idClient),
    CONSTRAINT fk_idwork_order FOREIGN KEY (idwork_order) REFERENCES work_order(idwork_order)
);

CREATE TABLE work_order_service (
    idwork_order INT NOT NULL,
    idservice INT NOT NULL,
    PRIMARY KEY (idwork_order, idservice),
    CONSTRAINT fk_idwork_order_service FOREIGN KEY (idwork_order) REFERENCES work_order(idwork_order),
    CONSTRAINT fk_idservice FOREIGN KEY (idservice) REFERENCES service(idservice)
);

CREATE TABLE work_order_mechanical_team (
    idwork_order INT NOT NULL,
    idMechanical_team INT NOT NULL,
    PRIMARY KEY (idwork_order, idMechanical_team),
    CONSTRAINT fk_idwork_order_2 FOREIGN KEY (idwork_order) REFERENCES work_order(idwork_order),
    CONSTRAINT fk_idworkorder_mechanical_team FOREIGN KEY (idMechanical_team) REFERENCES mechanical_team(idMechanical_team)
);

CREATE TABLE mechanical_team_mechanic (
    idMechanic INT NOT NULL,
    idMechanical_team INT NOT NULL,
    PRIMARY KEY (idMechanic, idMechanical_team),
    CONSTRAINT fk_idmechanic_2 FOREIGN KEY (idMechanic) REFERENCES mechanic(idMechanic),
    CONSTRAINT fk_idmechanical_team_mechanic FOREIGN KEY (idMechanical_team) REFERENCES mechanical_team(idMechanical_team)
);

-- =========================
-- CLIENTS
-- =========================
INSERT INTO clients (Fname, Lname, Address, phone, email, TFN) VALUES
('John', 'Doe', '123 Main St', '041234567', 'john.doe@mail.com', '12345678901'),
('Jane', 'Smith', '456 High St', '049876543', 'jane.smith@mail.com', '10987654321');

-- =========================
-- VEHICLE
-- =========================
INSERT INTO vehicle (brand, model, year_vehicle, plate, idClient) VALUES
('Toyota', 'Corolla', 2018, 'ABC1234', 1),
('Ford', 'Ranger', 2020, 'XYZ5678', 2);

-- =========================
-- WORK ORDER
-- =========================
INSERT INTO work_order (number, issue_date, value, status, due_date, labor_cost, idVehicle) VALUES
('WO001', '2025-09-20', 500.00, 'Awaiting', '2025-09-25', 100.00, 1),
('WO002', '2025-09-21', 1200.00, 'Working', '2025-09-28', 200.00, 2);

-- =========================
-- SERVICE
-- =========================
INSERT INTO service (description, issue_date, value, status, due_date, labor_cost, idVehicle) VALUES
('Oil change', '2025-09-20', 80.00, 'Ready', '2025-09-21', 20.00, 1),
('Brake replacement', '2025-09-21', 300.00, 'Working', '2025-09-24', 50.00, 2);

-- =========================
-- MECHANIC
-- =========================
INSERT INTO mechanic (Fname, Lname, Address, specialty, idNumber) VALUES
('Mike', 'Brown', '789 Low St', 'Engine', 'M001'),
('Anna', 'White', '321 Side St', 'Brakes', 'M002');

-- =========================
-- MECHANICAL TEAM
-- =========================
INSERT INTO mechanical_team (team_name) VALUES
('Team A'),
('Team B');

-- =========================
-- ASSOCIATIVE TABLES
INSERT INTO work_order_service (idwork_order, idservice) VALUES
(1, 1),
(2, 2);

INSERT INTO mechanical_team_mechanic (idMechanic, idMechanical_team) VALUES
(1, 1),
(2, 2);

INSERT INTO work_order_mechanical_team (idwork_order, idMechanical_team) VALUES
(1, 1),
(2, 2);

-- Retrieve first name, last name, and email of all clients
SELECT Fname, Lname, email 
FROM clients;

-- List all vehicles manufactured in 2020 or later
SELECT * 
FROM vehicle
WHERE year_vehicle >= 2020;

-- Calculate the total cost of each work order (value + labor cost)
SELECT idwork_order, value, labor_cost, (value + labor_cost) AS total_cost
FROM work_order;

-- Retrieve clients ordered by last name (ascending) 
-- and, if equal, by first name (descending)
SELECT Fname, Lname, TFN
FROM clients
ORDER BY Lname ASC, Fname DESC;

-- Count how many services were performed per vehicle, 
-- returning only those with at least 1 service
SELECT idVehicle, COUNT(*) AS total_services
FROM service
GROUP BY idVehicle
HAVING COUNT(*) > 0;

-- Display clients along with their vehicles and work orders
SELECT c.Fname, c.Lname, v.brand, v.model, w.number AS work_order_number, w.status
FROM clients c
JOIN vehicle v ON c.idClient = v.idClient
JOIN work_order w ON v.idVehicle = w.idVehicle
ORDER BY c.Lname, w.issue_date;
