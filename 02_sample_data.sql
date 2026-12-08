insert into golf_club.members (member_id, member_name)
values (1, 'Alex'),
(2, 'Sam'),
(3, 'Lisa'),
(4, 'Pete'),
(5, 'Dayane');

insert into golf_club.tee_times (tee_time_id, play_date, start_time)
values (1, '2026-12-12', '09:00:00'),
(2, '2026-12-13', '09:00:00');

insert into golf_club.bookings (member_id, tee_time_id, place_number)
values (1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4);
