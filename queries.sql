-- create database
CREATE DATABASE eventhive;


-- create table users
CREATE TABLE users (
  id serial PRIMARY KEY,
  name varchar(70) NOT NULL,
  email varchar(80) NOT NULL UNIQUE,
  password varchar(255) NOT NULL,
  role varchar(12) NOT NULL DEFAULT 'attendee' CHECK (role IN ('attendee', 'organizer')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);


-- create table events
CREATE TABLE events (
  id serial PRIMARY KEY,
  title text NOT NULL,
  description text NOT NULL,
  category varchar(80) NOT NULL,
  date timestamptz NOT NULL,
  location text NOT NULL,
  total_seats smallint NOT NULL CHECK (total_seats > 0),
  available_seats smallint NOT NULL,
  price decimal(10, 2) NOT NULL CHECK (price >= 0),
  organizer_id int NOT NULL REFERENCES users (id),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CHECK (available_seats BETWEEN 0 AND total_seats)
);


-- create table bookings
CREATE TABLE bookings (
  id serial PRIMARY KEY,
  event_id int NOT NULL REFERENCES events (id),
  attendee_id int NOT NULL REFERENCES users (id),
  tickets_booked smallint NOT NULL CHECK (tickets_booked >= 1),
  total_price decimal(10, 2) NOT NULL,
  status varchar(12) NOT NULL DEFAULT 'confirmed' CHECK (status IN ('confirmed', 'cancelled')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);


-- insert users data 
INSERT INTO
  users (id, name, email, password, role)
VALUES
  (
    1,
    'Farah Ahmed',
    'farah@example.com',
    'dummy_hash_1',
    'organizer'
  ),
  (
    2,
    'Sami Khan',
    'sami@example.com',
    'dummy_hash_2',
    'organizer'
  ),
  (
    3,
    'Nadia Islam',
    'nadia@example.com',
    'dummy_hash_3',
    'attendee'
  ),
  (
    4,
    'Arif Rahman',
    'arif@example.com',
    'dummy_hash_4',
    'attendee'
  ),
  (
    5,
    'Jui Roy',
    'jui@example.com',
    'dummy_hash_5',
    'attendee'
  );


-- insert events data
INSERT INTO
  events (
    id,
    title,
    description,
    category,
    date,
    location,
    total_seats,
    available_seats,
    price,
    organizer_id
  )
VALUES
  (
    101,
    'SQL Bootcamp',
    'Hands-on SQL basics for beginners',
    'tech',
    '2027-02-12 10:00:00+06',
    'Dhaka',
    12,
    6,
    500.00,
    1
  ),
  (
    102,
    'Acoustic Night',
    'An evening of live acoustic music',
    'music',
    '2027-02-08 18:00:00+06',
    'Dhaka',
    10,
    5,
    800.00,
    2
  ),
  (
    103,
    'Git Workshop',
    'Learn Git and GitHub step by step',
    'tech',
    '2027-02-01 09:00:00+06',
    'Online',
    20,
    20,
    0.00,
    1
  ),
  (
    104,
    'SQL Bootcamp',
    'SQL practice with real examples',
    'tech',
    '2027-02-20 10:00:00+06',
    'Chattogram',
    6,
    0,
    350.00,
    2
  ),
  (
    105,
    'Design Lab',
    'Practical design workshop',
    'workshop',
    '2027-02-18 15:00:00+06',
    'Khulna',
    25,
    25,
    350.00,
    1
  ),
  (
    106,
    'Cloud Basics',
    'Introduction to cloud computing',
    'tech',
    '2027-01-31 14:00:00+06',
    'Online',
    15,
    15,
    250.00,
    2
  ),
  (
    107,
    'Photo Walk',
    'Outdoor photography walk',
    'workshop',
    '2027-02-14 08:00:00+06',
    'Sylhet',
    10,
    5,
    600.00,
    2
  );


-- insert bookings data
INSERT INTO
  bookings (
    id,
    event_id,
    attendee_id,
    tickets_booked,
    total_price,
    status
  )
VALUES
  (1, 101, 3, 2, 1000.00, 'confirmed'),
  (2, 102, 4, 4, 3200.00, 'confirmed'),
  (3, 101, 2, 1, 500.00, 'confirmed'),
  (4, 104, 3, 1, 300.00, 'confirmed'),
  (5, 102, 3, 1, 800.00, 'cancelled'),
  (6, 101, 5, 3, 1500.00, 'confirmed'),
  (7, 104, 4, 2, 600.00, 'confirmed'),
  (8, 102, 1, 1, 800.00, 'confirmed'),
  (9, 104, 5, 1, 350.00, 'confirmed'),
  (10, 106, 4, 2, 500.00, 'cancelled'),
  (11, 104, 3, 2, 700.00, 'confirmed'),
  (12, 101, 4, 2, 1000.00, 'cancelled'),
  (13, 107, 3, 2, 1200.00, 'confirmed'),
  (14, 107, 5, 2, 1200.00, 'confirmed'),
  (15, 107, 1, 1, 600.00, 'confirmed');


------- query-1-------
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id event_id,
  e.title AS event_title,
  b.tickets_booked AS tickets_booked,
  b.total_price total_price,
  b.status status
FROM
  events AS e
  INNER JOIN bookings AS b ON b.event_id = e.id
  INNER JOIN users AS u ON u.id = b.attendee_id
ORDER BY
  booking_id ASC


  -- query-2 --
SELECT
  events.id AS event_id,
  events.title AS title,
  events.category category
FROM
  events
WHERE
  NOT EXISTS (
    SELECT
      *
    FROM
      bookings
    WHERE
      events.id = bookings.event_id
  )
ORDER BY
  events.id

  -- query-3---
SELECT
  events.id AS event_id,
  events.title AS title,
  events.available_seats AS available_seats,
  events.price AS price
FROM
  events
WHERE
  events.available_seats >= 1
  AND events.category = 'tech'
  AND events.date >= '2027-02-01 09:00:00+06'
ORDER BY
  events.date ASC,
  events.id ASC;



-- query-4--
SELECT
  events.id AS event_id,
  events.title AS title,
  count(*) AS confirmed_bookings,
  sum(bookings.tickets_booked) AS tickets_sold,
  sum(bookings.total_price) AS revenue
FROM
  events
  JOIN bookings ON events.id = bookings.event_id
WHERE
  bookings.status = 'confirmed'
GROUP BY
  events.id,
  events.title
HAVING
  count(*) > 2
ORDER BY
  revenue DESC,
  events.id ASC;
