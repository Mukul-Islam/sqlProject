# EventHive — Event Management Database

## Project Overview

EventHive is a PostgreSQL database design project for an event management platform.

It stores users, events and bookings, and helps organizers understand event activity through practical reports, such as which events have never received a booking, which events are available for booking, and how much revenue popular events have generated.

The project demonstrates relational database design (primary keys, foreign keys, constraints and relationships) together with four core SQL query concepts: INNER JOIN, NOT EXISTS, filtering and grouping.

---

## Design Considerations

- The database has three tables: `users`, `events` and `bookings`.
- A user can have either an `attendee` or an `organizer` role. The default role is `attendee`.
- Both attendees and organizers can book tickets.
- An organizer can only book tickets for events organized by someone else.
- One organizer can organize multiple events, but each event belongs to exactly one organizer.
- One user can make multiple bookings, and one event can receive multiple bookings.
- The `bookings` table connects users and events, resolving their many-to-many relationship.
- A user can book the same event more than once.
- Booking statuses use CHECK constraints to allow only `confirmed` or `cancelled`.
- A confirmed booking reduces the event's available seats by the number of tickets booked.
- Cancelling a booking restores the reserved seats while keeping the booking record in the database.
- Cancelled bookings are excluded from ticket sales and revenue calculations.
- A booking stores its total price at the time of booking. Later event price changes do not affect previous booking totals.
- Event capacity must be positive, and available seats must remain between zero and total capacity.
- Event prices cannot be negative and are stored with two decimal places.
- Every table has automatically populated `created_at` and `updated_at` timestamps.
- SQL keywords are written in UPPERCASE, and table aliases can be used to make queries easier to read.

---

## Database Tables

### Users Table

Stores the accounts of attendees and event organizers.

Attributes:

- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required, hashed)
- `role` (attendee or organizer, default attendee)
- `created_at`, `updated_at`

### Events Table

Stores information about events organized through the platform.

Attributes:

- `id` (Primary Key, auto-generated)
- `title` (required, not unique because different events can share the same title)
- `description` (required)
- `category` (required)
- `date` (required, date and time)
- `location` (required)
- `total_seats` (greater than 0)
- `available_seats` (between 0 and total_seats)
- `price` (0 or more, two decimal places)
- `organizer_id` (Foreign Key referencing Users)
- `created_at`, `updated_at`

### Bookings Table

Stores every ticket booking made by a user for an event.

Attributes:

- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing Events)
- `attendee_id` (Foreign Key referencing Users)
- `tickets_booked` (at least 1)
- `total_price` (0 or more, fixed at booking time)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`, `updated_at`

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User → Events | 1:N | N:1 | One organizer can organize multiple events. Each event belongs to one organizer. |
| User → Bookings | 1:N | N:1 | One user can make multiple bookings. Each booking belongs to one user. |
| Event → Bookings | 1:N | N:1 | One event can receive multiple bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | A user can book multiple events, and an event can have multiple attendees. The bookings table resolves this relationship. |

---

## ERD

**EventHive Database ERD**

[View EventHive ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=Assignmetn_3.drawio&dark=auto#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)

The ERD contains three tables: `users`, `events` and `bookings`, including their primary keys, foreign keys, data types, constraints and relationship cardinalities.

---

## queries.sql Explanation

All four SQL queries are written in the `queries.sql` file, in order, and each query is labelled with a comment.

### Query 1: INNER JOIN

**Requirement:**

Show every booking with the attendee's name and event title, including confirmed and cancelled bookings, ordered by booking ID.

**Explanation:**

The `bookings` table is joined to the `users` table through `attendee_id` and to the `events` table through `event_id`, using `INNER JOIN`.

Every booking is associated with one valid user and one valid event through foreign keys.

Both confirmed and cancelled bookings appear because no status filter is applied. `ORDER BY` sorts the results by booking ID in ascending order.

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never received any booking.

**Explanation:**

For each event, the inner SELECT checks whether any booking exists in the `bookings` table that references that event.

`NOT EXISTS` keeps an event only when no matching booking record is found.

An event with only cancelled bookings is still considered to have booking history, so it will not appear in the result.

The results are ordered by event ID in ascending order.

### Query 3: WHERE

**Requirement:**

Find available events in the `tech` category that start on or after 1 February 2027 at 09:00 in Dhaka.

**Explanation:**

The query uses three conditions with `WHERE` and `AND`:

- The event category must be `tech`.
- The event must have at least one available seat.
- The event date must be on or after `2027-02-01 09:00:00+06`.

The fixed date-time cutoff ensures the query produces consistent results regardless of when it is executed.

`ORDER BY` sorts events by start time first and event ID second, both in ascending order.

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and calculate their total tickets sold and revenue.

**Explanation:**

The `events` table is joined to the `bookings` table using `INNER JOIN`.

`WHERE` filters out cancelled bookings before grouping, ensuring that only confirmed bookings are included in the calculations.

`GROUP BY` groups records using event ID and event title. Grouping by event ID keeps different events with the same title separate.

The aggregate functions calculate:

- `COUNT()` counts the number of confirmed bookings.
- `SUM()` calculates the total number of tickets sold.
- `SUM()` also calculates the total revenue from confirmed bookings.

`HAVING` filters the grouped results and keeps only events with more than two confirmed bookings.

Finally, `ORDER BY` displays the highest revenue first. If two events have the same revenue, the smaller event ID appears first.


## Key Features

- Three-table relational database design.
- Proper primary keys and foreign key relationships.
- One-to-many and many-to-many relationship modelling.
- CHECK constraints for valid roles, booking statuses, seat capacity and prices.
- Booking history with confirmed and cancelled records.
- Seat availability management through booking and cancellation rules.
- Historical booking price preservation.
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT and SUM.
- Four PostgreSQL queries designed to produce meaningful event management reports.


## Viva Video

**Video submission link:**
https://drive.google.com/drive/folders/1Un3AHkE05HvEozyetc5OF8mrYLXgVP6z?usp=sharing

The viva covers:

1. Primary Keys
2. Foreign Keys
3. WHERE vs HAVING
4. INNER JOIN vs LEFT JOIN

---

## Conclusion

EventHive demonstrates how a relational database can be designed for an event management platform using PostgreSQL.

Through three related tables, appropriate constraints, primary and foreign keys, and four practical SQL queries, the project shows how database relationships and business rules help maintain data integrity and generate meaningful reports about event bookings, ticket availability and revenue.