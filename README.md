# EventHive Database

EventHive is a simple event booking system. Organizers create events and users book tickets for them. In this assignment I designed (ERD) the database in PostgreSQL and wrote 4 queries to get reports from it.

## Links

- ERD: https://drawsql.app/teams/zahid6999/diagrams/eventhivedatabasetabledesign
- Viva video: https://drive.google.com/drive/folders/1EGwukbmn-0AMr3kQgg44uoYiUQ9-0qLR?usp=sharing
- Github :  GitHub repository: https://github.com/Zahid6999/DatabaseSQL-EventHive-Assignment-3


## Files

- `schema.sql` creates the database and tables, and inserts the sample data
- `queries.sql` has my 4 queries

## Tables

- **users** keeps the account info. A user is an attendee or an organizer. The default is attendee.
- **events** keeps the event details like date, location, seats and price.
- **bookings** keeps who booked which event, how many tickets, the total price and the status.

## How the tables are connected

- One organizer can have many events, but each event has only one organizer. (`events.organizer_id` → `users.id`)
- One user can make many bookings, but each booking belongs to one user. (`bookings.attendee_id` → `users.id`)
- One event can have many bookings, but each booking is for one event. (`bookings.event_id` → `events.id`)

These three are 1:N. Users and events also have an M:N relationship for attendance, because a user can go to many events and an event can have many users. The `bookings` table connects them.

## Queries

1. **Booking history:** shows all bookings with the attendee name and event title. I joined all three tables with `INNER JOIN`.
2. **Events with no booking:** shows events that never got any booking. I used `NOT EXISTS`. An event with only cancelled bookings is not shown, because it still has a booking history.
3. **Available tech events:** shows tech events that still have seats and start on or after 1 February 2027, 9:00 AM Dhaka time.
4. **Sales and revenue:** shows events with more than 2 confirmed bookings, with tickets sold and total revenue. I used `GROUP BY` and `HAVING`.

## How I did it

First I drew the ERD in drawSQL and connected the tables. Then I created the database => tables in order: users, events, bookings. The order matters because of the foreign keys. After that I added the sample data and solved the queries one by one.

One mistake I made in Query 1 was joining users with `organizer_id`. It was giving the organizer's name, not the person who booked. Then I changed it to `attendee_id`.

## How to run

1. Create the `eventhive` database and connect to it.
2. Run the rest of `schema.sql`.
3. Run the queries from `queries.sql` one by one.
