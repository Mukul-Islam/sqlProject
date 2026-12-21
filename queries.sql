-- Query 1
-- Booking history: every booking with the attendee's name and the event's title.
-- Includes both confirmed and cancelled bookings.
-- INNER JOIN across all three tables, lowest booking ID first.
select bookings.id as booking_id,users.name as attendee_name,events.id as event_id,
events.title as event_title,bookings.tickets_booked,bookings.total_price,
bookings.status from bookings
inner join users on bookings.attendee_id = users.id
inner join events on bookings.event_id = events.id
order by bookings.id asc

-- Query 2
-- Events that have never received any booking (no row in bookings).
-- NOT EXISTS excludes an event if even one booking exists,
-- including cancelled bookings.
-- Results are ordered by event ID in ascending order.

select events.id as event_id, events.title, events.category from events
  where not exists ( select 1 from bookings where bookings.event_id = events.id)
  order by events.id asc

-- Query 3
-- Available tech events starting on or after 1 February 2027 at 09:00 in Dhaka.
-- Filters events by category, available seats, and a fixed date-time cutoff.
-- Results are ordered by event date first, then event ID in ascending order.
select id  ,title,available_seats,price from events 
  where category = 'tech' and available_seats > 0
  and date >= '2027-02-01 09:00:00+06'
  order by date asc, id asc

  -- Query 4
-- Ticket sales and revenue: events with more than two confirmed bookings.
-- WHERE excludes cancelled bookings before grouping.
-- COUNT calculates the number of confirmed bookings.
-- SUM calculates total tickets sold and revenue.
-- GROUP BY event ID keeps events with the same title separate.
-- HAVING keeps only events with more than two confirmed bookings.
-- Results are ordered by revenue (highest first), then event ID ascending.
select events.id as event_id,events.title,count(bookings.id) as confirmed_bookings,sum(bookings.tickets_booked) as tic_sold,
sum(bookings.total_price) as to_price from events 
inner join bookings on events.id = bookings.event_id where bookings.status = 'confirmed'
group by events.id, events.title having count (bookings.id) > 2
order by to_price desc, events.id asc