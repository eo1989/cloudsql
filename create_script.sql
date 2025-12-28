CREATE TABLE people (
  id      SERIAL  PRIMARY KEY,
  name    TEXT    NOT NULL,
  age     INT,
  job     TEXT
);

CREATE TABLE items (
  id          SERIAL     PRIMARY KEY,
  name        TEXT       NOT NULL,
  description TEXT,
  price       NUMERIC(10,2) NOT NULL,
  owner_id    INT        NOT NULL
    REFERENCES people(id) ON DELETE CASCADE
);

INSERT INTO people (name, age, job) VALUES
  ('Alice Johnson', 30, 'Software Engineer'),
  ('Bob Smith',     42, 'Accountant'),
  ('Carol Davis',   25, 'Graphic Designer'),
  ('David Brown',   36, 'Prject Manager'),
  ('Eva Miller',    29, 'Data Analyst');

INSERT INTO items (names, description, price, owner_id) VALUES
  ('Laptop',        '15-inch developer laptop',            1500.00, 1),
  ('Headphones',    'Noise-cancelling over-ear headphones', 250.00, 1),
  ('Office Chair',  'Ergonomic mesh office chair',          350.00, 2),
  ('Tablet',        '10-inch drawing tablet',               450.00, 3),
  ('Notebook',      'Project planning notebook',             12.50, 4),
  ('Coffee Mug',    'Ceramic mug with company logo',          9.99, 5),
  ('External SSD',  '1TB USB-C portable SSD',               100.00, 5);

