-- Shaye Couture — add real pickup/return time-of-day fields to bookings.
--
-- Enables same-day dress turnover: if a confirmed rental returns a dress on
-- day X, a new rental can now pick up that same dress on day X too, as long
-- as the new booking's pickup time is at least 5 hours after the recorded
-- return time (time to inspect/prep the dress). Previously the return day
-- was always fully blocked for the next renter, with no way around it.
--
-- RUN ONCE ONLY (ALTER TABLE ADD COLUMN is not safely re-runnable).

ALTER TABLE bookings ADD COLUMN pickupTime TEXT;
ALTER TABLE bookings ADD COLUMN returnTime TEXT;
