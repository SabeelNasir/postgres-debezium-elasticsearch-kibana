CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  email VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (first_name, last_name, email)
VALUES
('Ali', 'Khan', 'ali.khan@example.com'),
('Sara', 'Ahmed', 'sara.ahmed@example.com');
