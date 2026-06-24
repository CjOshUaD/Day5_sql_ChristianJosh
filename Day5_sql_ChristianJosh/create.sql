DROP TABLE IF EXISTS stocks;

CREATE TABLE stocks (
    stocks_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(255),
    quantity INTEGER
);

INSERT INTO stocks (product_name, quantity) VALUES ('Wireless Mouse', 50);
INSERT INTO stocks (product_name, quantity) VALUES ('Mechanical Keyboard', 30);
INSERT INTO stocks (product_name, quantity) VALUES ('27-inch Monitor', 15);
INSERT INTO stocks (product_name, quantity) VALUES ('USB-C Hub', 100);
INSERT INTO stocks (product_name, quantity) VALUES ('Noise Cancelling Headphones', 25);

SELECT *
FROM stocks;


CREATE TABLE stocks (
    stocks_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(255),
    quantity INTEGER
);