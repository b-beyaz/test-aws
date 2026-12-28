CREATE TABLE orders (
  id serial PRIMARY KEY,
  customer text NOT NULL,
  amount numeric(10,2) NOT NULL
);
INSERT INTO orders (customer, amount) VALUES ('ayse', 120.00), ('mehmet', 75.50), ('elif', 310.25);
