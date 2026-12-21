
-- query-1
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
  booking_id ASC;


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
  events.id;

  -- query-3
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



-- query-4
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
