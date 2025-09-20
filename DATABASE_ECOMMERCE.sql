create database ecommerce;
use ecommerce;

-- =========================
-- CLIENTES
-- =========================
create table clients(
    idClient int auto_increment primary key,
    Fname varchar(50),
    Minit char(3),
    Lname varchar(50),
    Address varchar(100),
    customer_type enum('individual', 'legalEntity') not null,
    TFN char(11) unique,   -- Tax File Number (equivalente ao CPF)
    ABN char(14) unique,   -- Australian Business Number (equivalente ao CNPJ)
    constraint chk_client_type check (
        (customer_type = 'individual' and TFN is not null and ABN is null) or
        (customer_type = 'legalEntity' and ABN is not null and TFN is null)
    )
);

-- =========================
-- PRODUTOS
-- =========================
create table product(
    idProduct int auto_increment primary key,
    Pname varchar(50) not null,
    classification_kids boolean default false,
    category enum('Electronic', 'Clothes', 'Toys', 'Furniture') not null,
    rate float default 0,
    size varchar(10)
);

-- =========================
-- PAGAMENTOS
-- =========================
create table payments(
    idPayment int auto_increment primary key,
    idClient int not null,
    typePayment enum('Bank transfer', 'Credit card') not null,
    limitAvailable float,
    cardNumber char(16),
    constraint fk_payments_client foreign key (idClient) references clients(idClient)
);

-- =========================
-- PEDIDOS
-- =========================
create table orders(
    idOrder int auto_increment primary key,
    idOrderClient int not null,
    orderStatus enum('Cancelled', 'Confirmed', 'Processing') default 'Processing',
    orderDescription varchar(255),
    shippment float default 10,
    paymentcash bool default false,
    constraint fk_orders_client foreign key (idOrderClient) references clients(idClient)
);

-- Relacionamento Pedido ↔ Pagamento (N:N)
create table orderPayments(
    idOrder int,
    idPayment int,
    primary key(idOrder, idPayment),
    constraint fk_orderpayment_order foreign key (idOrder) references orders(idOrder),
    constraint fk_orderpayment_payment foreign key (idPayment) references payments(idPayment)
);

-- =========================
-- ESTOQUE
-- =========================
create table productStorage(
    idProdStorage int auto_increment primary key,
    storageLocation varchar(255),
    quantity int default 0
);

-- =========================
-- FORNECEDORES
-- =========================
create table supplier(
    idSupplier int auto_increment primary key,
    SocialName varchar(255) not null,
    ABN char(14) not null,
    contact char(11) not null,
    constraint unique_supplier unique (ABN)
);

-- =========================
-- VENDEDORES
-- =========================
create table seller(
    idSeller int auto_increment primary key,
    SocialName varchar(255) not null,
    AbstName varchar(255),
    ABN char(14),
    TFN char(11), 
    location varchar(255),
    contact char(11) not null,
    constraint unique_abn_seller unique (ABN),
    constraint unique_tfn_seller unique (TFN)
);

-- =========================
-- PRODUTO ↔ VENDEDORES
-- =========================
create table productSeller(
    idPseller int,
    idPproduct int,
    quantity int default 1,
    primary key(idPseller, idPproduct),
    constraint fk_product_seller foreign key (idPseller) references seller(idSeller),
    constraint fk_product_product foreign key (idPproduct) references product(idProduct)
);

-- =========================
-- PRODUTO ↔ FORNECEDORES
-- =========================
create table productSupplier(
    idPsSupplier int,
    idPsProduct int,
    quantity int not null,
    primary key(idPsSupplier, idPsProduct),
    constraint fk_product_supplier_supplier foreign key (idPsSupplier) references supplier(idSupplier),
    constraint fk_product_supplier_product foreign key (idPsProduct) references product(idProduct)
);

-- =========================
-- PRODUTO ↔ PEDIDOS
-- =========================
create table productOrder(
    idPOproduct int,
    idPOorder int,
    poQuantity int default 1,
    poStatus enum('Available', 'Out of stock') default 'Available',
    primary key(idPOproduct, idPOorder),
    constraint fk_productorder_product foreign key (idPOproduct) references product(idProduct),
    constraint fk_productorder_order foreign key (idPOorder) references orders(idOrder)
);

-- =========================
-- PRODUTO ↔ LOCAL DE ESTOQUE
-- =========================
create table storageLocation(
    idLproduct int,
    idLstorage int,
    location varchar(255) not null,
    primary key(idLproduct, idLstorage),
    constraint fk_storage_location_product foreign key (idLproduct) references product(idProduct),
    constraint fk_storage_location_storage foreign key (idLstorage) references productStorage(idProdStorage)
);

CREATE TABLE delivery (
    idDelivery INT AUTO_INCREMENT PRIMARY KEY,
    trackingCode VARCHAR(50) NOT NULL,   
    deliveryStatus ENUM('Pending', 'Shipped', 'In Transit', 'Delivered', 'Returned', 'Cancelled') NOT NULL,
    estimatedDate DATE,                  
    deliveryDate DATE,                   
    carrierName VARCHAR(100),            
    idOrder INT NOT NULL,                
    FOREIGN KEY (idOrder) REFERENCES orders(idOrder)
);

-- =========================
-- CLIENTES (10)
-- =========================
INSERT INTO clients (Fname, Minit, Lname, customer_type, TFN, ABN, Address)
VALUES
('John','A','Smith','individual','12345678901',NULL,'123 Main St'),
('Alice','B','Johnson','individual','10987654321',NULL,'456 Elm St'),
('Bob','C','Brown','individual','23456789012',NULL,'789 Oak St'),
('Mary','D','Davis','individual','34567890123',NULL,'101 Pine St'),
('James','E','Miller','individual','45678901234',NULL,'202 Maple St'),
('Patricia','F','Wilson','individual','56789012345',NULL,'303 Birch St'),
('Michael','G','Moore','individual','67890123456',NULL,'404 Cedar St'),
('Linda','H','Taylor','individual','78901234567',NULL,'505 Spruce St'),
('David','I','Anderson','individual','89012345678',NULL,'606 Cherry St'),
('Barbara','J','Thomas','individual','90123456789',NULL,'707 Walnut St');

-- =========================
-- PRODUTOS (10)
-- =========================
INSERT INTO product (Pname, classification_kids, category, rate, size)
VALUES
('Laptop', FALSE,'Electronic',1500,NULL),
('Smartphone',FALSE,'Electronic',800,NULL),
('Tablet',FALSE,'Electronic',400,NULL),
('Desktop PC',FALSE,'Electronic',1200,NULL),
('Headphones',FALSE,'Electronic',150,NULL),
('T-shirt',FALSE,'Clothes',25,'M'),
('Jeans',FALSE,'Clothes',50,'L'),
('Toy Car',TRUE,'Toys',15,NULL),
('Board Game',TRUE,'Toys',35,NULL),
('Chair',FALSE,'Furniture',150,NULL);

-- =========================
-- PRODUCT STORAGE (10)
-- =========================
INSERT INTO productStorage (storageLocation, quantity)
VALUES
('Warehouse A',100),
('Warehouse B',120),
('Warehouse C',80),
('Warehouse D',50),
('Warehouse E',90),
('Warehouse F',60),
('Warehouse G',110),
('Warehouse H',70),
('Warehouse I',130),
('Warehouse J',40);

-- =========================
-- ORDERS (10)
-- =========================
INSERT INTO orders (idOrderClient, orderStatus, orderDescription)
VALUES
(1,'Confirmed','Laptop'),
(2,'Processing','Tablet'),
(3,'Cancelled','Jeans'),
(4,'Confirmed','Desktop PC'),
(5,'Processing','Smartphone and Headphones'),
(6,'Confirmed','Board Game'),
(7,'Processing','Toy Car'),
(8,'Confirmed','T-shirt'),
(9,'Processing','Chair'),
(10,'Confirmed','Laptop and Tablet');

-- =========================
-- PRODUCTORDER (10)
-- =========================
INSERT INTO productOrder (idPOproduct, idPOorder, poQuantity, poStatus)
VALUES
(1,1,1,'Available'),
(3,2,1,'Available'),
(7,3,1,'Available'),
(4,4,1,'Available'),
(2,5,1,'Available'),
(5,5,1,'Available'),
(9,6,1,'Available'),
(8,7,1,'Available'),
(6,8,2,'Available'),
(10,9,1,'Available');

-- =========================
-- STORAGE LOCATION (10)
-- =========================
INSERT INTO storageLocation (idLproduct, idLstorage, location)
VALUES
(1,1,'Shelf 1'),
(2,2,'Shelf 2'),
(3,3,'Shelf 3'),
(4,4,'Shelf 4'),
(5,5,'Shelf 5'),
(6,6,'Shelf 6'),
(7,7,'Shelf 7'),
(8,8,'Shelf 8'),
(9,9,'Shelf 9'),
(10,10,'Shelf 10');

-- =========================
-- FORNECEDORES (10)
-- =========================
INSERT INTO supplier (SocialName, ABN, contact)
VALUES
('Supplier A','11111111111111','0412345678'),
('Supplier B','22222222222222','0423456789'),
('Supplier C','33333333333333','0434567890'),
('Supplier D','44444444444444','0445678901'),
('Supplier E','55555555555555','0456789012'),
('Supplier F','66666666666666','0467890123'),
('Supplier G','77777777777777','0478901234'),
('Supplier H','88888888888888','0489012345'),
('Supplier I','99999999999999','0490123456'),
('Supplier J','10101010101010','0411123456');

-- =========================
-- VENDEDORES (10)
-- =========================
INSERT INTO seller (SocialName, AbstName, ABN, TFN, location, contact)
VALUES
('Seller A','SA','11111111111111','12345678901','Melbourne','0412340001'),
('Seller B','SB','22222222222222','12345678902','Sydney','0412340002'),
('Seller C','SC','33333333333333','12345678903','Brisbane','0412340003'),
('Seller D','SD','44444444444444','12345678904','Perth','0412340004'),
('Seller E','SE','55555555555555','12345678905','Adelaide','0412340005'),
('Seller F','SF','66666666666666','12345678906','Hobart','0412340006'),
('Seller G','SG','77777777777777','12345678907','Darwin','0412340007'),
('Seller H','SH','88888888888888','12345678908','Canberra','0412340008'),
('Seller I','SI','99999999999999','12345678909','Gold Coast','0412340009'),
('Seller J','SJ','10101010101010','12345678910','Newcastle','0412340010');

-- =========================
-- PRODUTO ↔ VENDEDORES (10)
-- =========================
INSERT INTO productSeller (idPseller, idPproduct, quantity)
VALUES
(1,1,10),
(2,2,15),
(3,3,20),
(4,4,5),
(5,5,8),
(6,6,12),
(7,7,7),
(8,8,25),
(9,9,18),
(10,10,10);

-- =========================
-- PRODUTO ↔ FORNECEDORES (10)
-- =========================
INSERT INTO productSupplier (idPsSupplier, idPsProduct, quantity)
VALUES
(1,1,50),
(2,2,60),
(3,3,40),
(4,4,30),
(5,5,70),
(6,6,55),
(7,7,25),
(8,8,35),
(9,9,45),
(10,10,20);

-- =========================
-- PAGAMENTOS (10)
-- =========================
INSERT INTO payments (idClient, typePayment, limitAvailable, cardNumber)
VALUES
(1,'Credit card',5000,'1111222233334444'),
(2,'Bank transfer',10000,NULL),
(3,'Credit card',3000,'2222333344445555'),
(4,'Credit card',7000,'3333444455556666'),
(5,'Bank transfer',20000,NULL),
(6,'Credit card',8000,'4444555566667777'),
(7,'Bank transfer',15000,NULL),
(8,'Credit card',6000,'5555666677778888'),
(9,'Credit card',9000,'6666777788889999'),
(10,'Bank transfer',12000,NULL);

-- =========================
-- PEDIDO ↔ PAGAMENTO (10)
-- =========================
INSERT INTO orderPayments (idOrder, idPayment)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);

-- =========================
-- ENTREGAS (10)
-- =========================
INSERT INTO delivery (trackingCode, deliveryStatus, estimatedDate, deliveryDate, carrierName, idOrder)
VALUES
('TRACK001','Pending','2025-09-25',NULL,'Australia Post',1),
('TRACK002','Shipped','2025-09-26',NULL,'DHL',2),
('TRACK003','In Transit','2025-09-27',NULL,'FedEx',3),
('TRACK004','Delivered','2025-09-20','2025-09-20','Australia Post',4),
('TRACK005','Cancelled','2025-09-28',NULL,'DHL',5),
('TRACK006','Pending','2025-09-29',NULL,'FedEx',6),
('TRACK007','Shipped','2025-09-30',NULL,'Australia Post',7),
('TRACK008','In Transit','2025-10-01',NULL,'DHL',8),
('TRACK009','Delivered','2025-09-21','2025-09-21','FedEx',9),
('TRACK010','Pending','2025-10-02',NULL,'Australia Post',10);

-- List all clients with full name and customer type
SELECT 
    idClient, 
    CONCAT(Fname, ' ', Lname) AS customer, 
    customer_type
FROM clients;

-- List confirmed orders
SELECT idOrder, idOrderClient, orderStatus
FROM orders
WHERE orderStatus = 'Confirmed';

-- Full name of client and total quantity of products per order
SELECT 
    CONCAT(c.Fname, ' ', c.Lname) AS fullName,
    o.idOrder,
    SUM(po.poQuantity) AS totalQuantity
FROM clients c
JOIN orders o ON c.idClient = o.idOrderClient
JOIN productOrder po ON o.idOrder = po.idPOorder
GROUP BY c.idClient, o.idOrder;

-- List product category in alphabetical order
SELECT Pname, category
FROM product
ORDER BY category ASC;

-- Clients with more than 2 products ordered
SELECT 
    CONCAT(c.Fname,' ',c.Lname) AS customer,
    COUNT(po.idPOproduct) AS totalProducts
FROM clients c
JOIN orders o ON c.idClient = o.idOrderClient
JOIN productOrder po ON o.idOrder = po.idPOorder
GROUP BY c.idClient
HAVING COUNT(po.idPOproduct) > 1;

-- Complete order information with client, products, supplier, and delivery
SELECT 
    CONCAT(c.Fname,' ',c.Lname) AS customer,
    o.idOrder,
    p.Pname AS product,
    po.poQuantity,
    s.SocialName AS supplier,
    d.deliveryStatus,
    d.trackingCode
FROM clients c
JOIN orders o ON c.idClient = o.idOrderClient
JOIN productOrder po ON o.idOrder = po.idPOorder
JOIN product p ON po.idPOproduct = p.idProduct
JOIN productSupplier ps ON p.idProduct = ps.idPsProduct
JOIN supplier s ON ps.idPsSupplier = s.idSupplier
JOIN delivery d ON o.idOrder = d.idOrder
ORDER BY o.idOrder, p.Pname;


