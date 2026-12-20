select bookings.id as booking_id,users.name as attendee_name,events.id as event_id,
events.title as event_title,bookings.tickets_booked,bookings.total_price,
bookings.status from bookings
inner join users on bookings.attendee_id = users.id
inner join events on bookings.event_id = events.id
order by bookings.id asc