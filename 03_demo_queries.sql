-- show who is booked and when they play
select b.booking_id, m.member_name, t.play_date, t.start_time, b. place_number
from golf_club.bookings as b
inner join golf_club.members as m
on b.member_id = m.member_id
inner join golf_club.tee_times as t
on b.tee_time_id = t.tee_time_id
order by t.play_date, t.start_time, b.place_number;

-- count the places booked and available for every tee time
select t.tee_time_id, t.play_date, t.start_time,
count(b.booking_id) as places_booked,
4 - count(b.booking_id) as places_available
from golf_club.tee_times as t
left join golf_club.bookings as b
on t.tee_time_id = b.tee_time_id
group by t.tee_time_id, t.play_date, t.start_time
order by t.play_date, t.start_time;

-- book Dayane into Sunday's tee time, place 1
insert into golf_club.bookings (member_id, tee_time_id, place_number)
values (5, 2, 1);

-- move Dayane from place 1 to place 2
update golf_club.bookings
set place_number = 2 
where member_id = 5 and tee_time_id = 2;

-- check that Dayane now has place 2
select member_id, tee_time_id, place_number
from golf_club.bookings
where member_id = 5 and tee_time_id = 2;

--cancel Dayane's Sunday booking
delete from golf_club.bookings
where member_id = 5 and tee_time_id = 2;

-- check that Sunday has no bookings again
select count(*) as sunday_bookings
from golf_club.bookings
where tee_time_id = 2;

-- capacity test 1: Saturday has no place 5.
-- insert into golf_club.bookings (member_id, tee_time_id, place_number)
-- values (5, 1, 5);

-- capacity test 2: Saturday's place 4 is already booked by Pete.
-- insert into golf_club.bookings (member_id, tee_time_id, place_number)
-- values (5, 1, 4);
