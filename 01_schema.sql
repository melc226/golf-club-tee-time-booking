create schema if not exists golf_club;

create table golf_club.members(
member_id int auto_increment primary key,
member_name varchar(100) not null
);

create table golf_club.tee_times (
tee_time_id int auto_increment primary key,
play_date date not null,
start_time time not null,
unique (play_date, start_time) 
);

create table golf_club.bookings (
booking_id int auto_increment primary key,
member_id int not null,
tee_time_id int not null,
foreign key (member_id) references golf_club.members (member_id),
foreign key (tee_time_id) references golf_club.tee_times (tee_time_id),
unique (member_id, tee_time_id),
constraint chk_place_number check (place_number between 1 and 4),
constraint uq_tee_time_place unique (tee_time_id, place_number);
);