# Eventify: Event Ticket Booking Database

A relational database for an event ticket booking platform, designed and built in SQL as part of my HND in Computing and Software Engineering (Database Design and Development module, ICBT Campus).

## What it does
Stores users, events, bookings and individual tickets, and answers common business questions such as upcoming events, bookings per customer and revenue per event.

## Database Design
Four related tables:

| Table | Purpose | Key columns |
|-------|---------|-------------|
| `Users` | Customers and event organizers | `user_id` (PK), `role` |
| `Event` | Events created by organizers | `event_id` (PK), `organizer_id` (FK to Users) |
| `Booking` | A customer's booking for an event | `booking_id` (PK), `cust_id` (FK to Users), `event_id` (FK to Event) |
| `Ticket` | Individual seats within a booking | `ticket_id` (PK), `reference_id` (FK to Booking), `event_id` (FK to Event) |

Each table is loaded with 15 or more sample records.

## Queries Included
- List all upcoming events, ordered by date
- Find events at a given venue
- Show all bookings with the customer's username and event name (multi-table `INNER JOIN`)
- Calculate total revenue per event for confirmed bookings (`LEFT JOIN`, `SUM`, `GROUP BY`)
- Rank events by tickets sold (`GROUP BY`, `ORDER BY`)

## Tech
- SQL (T-SQL, Microsoft SQL Server)
- Primary and foreign keys, constraints, joins, aggregate functions

## How to Run
1. Open `eventify.sql` in SQL Server Management Studio (or any SQL Server client).
2. Run the script from the top. It creates the database, tables, sample data and queries.

## Note
All data is sample data for a university assignment.

## Author
Sureshkumar Akshayaan
HND in Computing and Software Engineering, ICBT Campus
