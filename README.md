# Golf Club Tee-Time Booking System

## What the project does 
This database helps golf club staff manage tee-time bookings. It stores members' names, the dates and times they're booked to play, and their reserved places. Staff can view bookings, check how many places are still available, make a booking, change a reserved place, or cancel a reservation. Each tee time has four places. Once all four are booked, the database rejects a fifth booking.

## How to run it
1. Open 01_schema.sql. Run this first to create the database and its three tables.
2. Open 02_sample_data.sql and run this second to add the sample members, tee times, and bookings.
3. Open 03_demo_queries.sql and run the queries one at a time. Start with the booking list and the availability query, then follow Dayane's example to add, change, and cancel a Sunday booking.

With the sample data loaded, Saturday at 9:00 should show four places booked and zero available. Sunday at 9:00 should show zero booked and four available.

The two commented capacity tests are meant to be run separately and produce errors.

## Project files
01_schema.sql creates the database and the three tables. It also sets the keys and booking rules.
02_sample_data.sql adds the members, tee times, and Saturday bookings.
03_demo_queries.sql shows who is booked and how many places are available. It also demonstrates how to add, change, and cancel a booking, and includes two tests for the four-place limit.

## Video demonstration
https://gismauniversity-my.sharepoint.com/:v:/g/personal/mel_chivulele_gisma-student_com/IQDHymu-Jk5fSr0_RuFwl3LkAX91bo4kf2og_s31vj0JgmE?e=rL7lKu
