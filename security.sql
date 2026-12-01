DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'bank_manager') THEN
    CREATE ROLE bank_manager;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'agro_analyst') THEN
    CREATE ROLE agro_analyst;
  END IF;
END
$$;

REVOKE ALL ON bookings.tickets FROM bank_manager, agro_analyst;

REVOKE ALL ON DATABASE demo FROM PUBLIC;
REVOKE ALL ON SCHEMA bookings FROM PUBLIC;

GRANT CONNECT ON DATABASE demo TO bank_manager, agro_analyst;
GRANT USAGE ON SCHEMA bookings TO bank_manager, agro_analyst;

GRANT SELECT ON bookings.tickets TO bank_manager;

GRANT SELECT (ticket_no, book_ref, passenger_id) ON bookings.tickets TO agro_analyst;

SET ROLE agro_analyst;
SELECT ticket_no, book_ref, passenger_id FROM bookings.tickets;
