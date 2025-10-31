INSERT INTO customers (first_name, last_name, email)
SELECT
  initcap(md5(random()::text)) AS first_name,
  initcap(md5(random()::text)) AS last_name,
  md5(random()::text) || '@example.com' AS email
FROM generate_series(1, 10000);

INSERT INTO customers (first_name, last_name, email)
SELECT
  initcap((array['Ali','Sara','Ahmed','Ayesha','Bilal','Zain','Fatima','Hassan','Maryam','Usman'])[floor(random()*10)+1]) AS first_name,
  initcap((array['Khan','Raza','Qureshi','Ahmed','Malik','Nawaz','Shaikh','Chaudhry','Butt','Iqbal'])[floor(random()*10)+1]) AS last_name,
  lower(md5(random()::text)) || '@example.com' AS email
FROM generate_series(1, 10000);