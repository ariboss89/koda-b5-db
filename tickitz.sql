CREATE TABLE users (
  Id serial PRIMARY KEY,
  first_name VARCHAR(255),
  last_name VARCHAR(255),
  email VARCHAR(255),
  password TEXT,
  role VARCHAR(255),
  created_at timestamp,
  updated_at timestamp,
  deleted_at timestamp
);

--ALTER TABLE users ALTER COLUMN password TYPE TEXT;

CREATE TABLE genres (
  Id serial PRIMARY KEY,
  name VARCHAR(255),
  created_at timestamp,
  updated_at timestamp
);

CREATE TYPE status_movie AS ENUM('now_showing','upcoming');
CREATE TABLE movies (
  Id serial PRIMARY KEY,
  title VARCHAR(255),
  synopsis text,
  poster_url VARCHAR(255),
  background_url VARCHAR(255),
  release_date date,
  duration int,
  status status_movie,
  rating float,
  created_at timestamp,
  updated_at timestamp
);

ALTER TABLE movies ADD COLUMN deleted_at TIMESTAMP;

CREATE TABLE movie_genres (
  Id serial PRIMARY KEY,
  movie_id int,
  genre_id int,
  created_at timestamp,
  updated_at timestamp
);

ALTER TABLE movie_genres ADD FOREIGN KEY (movie_id) REFERENCES movies ("Id");

ALTER TABLE movie_genres RENAME COLUMN movie_id TO Id;
ALTER TABLE movie_genres ADD COLUMN movie_id int;

CREATE TABLE cinemas (
  Id serial PRIMARY KEY,
  name VARCHAR(255),
  location VARCHAR(255),
  city VARCHAR(255)
);

ALTER TABLE cinemas ADD COLUMN city VARCHAR(255);

CREATE TABLE schedules (
  Id serial PRIMARY KEY,
  show_date date,
  show_time time,
  price float,
  movie_id int,
  cinema_id int
);

CREATE TABLE seats (
  Id serial PRIMARY KEY,
  seat_number VARCHAR(10),
  isBooked bool,
  schedule_id int,
  cinema_id int,
  movie_id int
);

CREATE TYPE status_order AS ENUM('pending','paid', 'cancelled');
CREATE TABLE orders (
  Id serial PRIMARY KEY,
  sub_total float,
  total_price float,
  tax float,
  status status_order NOT NULL CHECK (status IN ('pending','paid','cancelled')) DEFAULT 'pending',
  created_at timestamp,
  user_id int,
  cinema_id int,
  payment_id int,
  schedule_id int
);

ALTER TABLE orders
ALTER COLUMN status VARCHAR(20) NOT NULL CHECK (status IN ('pending','paid','cancelled')) DEFAULT 'pending',

CREATE TABLE dt_orders (
  Id serial PRIMARY KEY,
  order_id int,
  seat_id int,
  movies_id int,
  price float
);

CREATE TABLE history (
  Id serial PRIMARY KEY,
  order_id int,
  review TEXT,
  created_at timestamp
);

CREATE TABLE payments (
  Id serial PRIMARY KEY,
  payment_method VARCHAR(100)
);

ALTER TABLE history ADD FOREIGN KEY (Id) REFERENCES orders (Id);

ALTER TABLE seats ADD FOREIGN KEY (schedule_id) REFERENCES schedules (Id);

ALTER TABLE orders ADD FOREIGN KEY (user_id) REFERENCES users (Id);

ALTER TABLE orders ADD FOREIGN KEY (cinema_id) REFERENCES cinemas (Id);

ALTER TABLE orders ADD FOREIGN KEY (payment_id) REFERENCES payments (Id);

ALTER TABLE dt_orders ADD FOREIGN KEY (order_id) REFERENCES orders (Id);

ALTER TABLE dt_orders ADD FOREIGN KEY (movies_id) REFERENCES movies (Id);

ALTER TABLE dt_orders ADD FOREIGN KEY (seat_id) REFERENCES seats (Id);

ALTER TABLE movie_genres ADD FOREIGN KEY (genre_id) REFERENCES genres (Id);

ALTER TABLE movie_genres ADD FOREIGN KEY (movie_id) REFERENCES movies (Id);

ALTER TABLE schedules ADD FOREIGN KEY (movie_id) REFERENCES movies (Id);

ALTER TABLE schedules ADD FOREIGN KEY (cinema_id) REFERENCES cinemas (Id);

ALTER TABLE schedules ADD COLUMN studio_id INT;

ALTER TABLE schedules ADD FOREIGN KEY (studio_id) REFERENCES studios (Id);

ALTER TABLE seats ADD FOREIGN KEY (cinema_id) REFERENCES cinemas (Id);

ALTER TABLE seats ADD FOREIGN KEY (movie_id) REFERENCES movies (Id);

ALTER TABLE movie_genres ADD FOREIGN KEY (Id) REFERENCES genres (Id);

ALTER TABLE movie_genres ADD FOREIGN KEY (movie_id) REFERENCES movies (Id);

-- ALTER TABLE movie_genres DROP CONSTRAINT movie_genres_movie_id_fkey;

-- ALTER TABLE movie_genres ADD FOREIGN KEY (movie_id) REFERENCES movies(Id);

CREATE TABLE studios (
  Id serial PRIMARY KEY,
  studio_name VARCHAR(255),
  created_at timestamp DEFAULT NOW(),
  updated_at timestamp,
  deleted_at timestamp,
  cinema_id int
);

ALTER TABLE studios ADD FOREIGN KEY (cinema_id) REFERENCES cinemas (id);

CREATE TABLE directors(
  Id serial PRIMARY KEY,
  name VARCHAR(255),
  created_at TIMESTAMP,
  movie_id int
);

ALTER TABLE directors ADD FOREIGN KEY (movie_id) REFERENCES movies (id);

CREATE TABLE actors(
  Id serial PRIMARY KEY,
  name VARCHAR(255),
  created_at TIMESTAMP,
  movie_id int
);

ALTER TABLE directors ADD FOREIGN KEY (movie_id) REFERENCES movies (id);

ALTER TABLE history ADD FOREIGN KEY (order_id) REFERENCES orders (id);

ALTER TABLE history DROP CONSTRAINT history_id_fkey;

-- ALTER table schedules ADD COLUMN studio_id INT;

-- ALTER TABLE schedules ADD FOREIGN KEY (studio_id) REFERENCES studios(id);

-- ALTER TABLE schedules RENAME COLUMN studio TO studio_id;
-- ALTER TABLE seats DROP COLUMN cinema_id;

-- ALTER TABLE seats DROP CONSTRAINT seats_movie_id_fkey;