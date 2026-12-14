-- Shaye Couture — one-time import of pre-Cloudflare historical data from
-- the "shay_existing_data" folder (Bookings.csv, Pricing.csv, Transactions.csv).
-- Payments.csv was skipped (no real amounts filled in); Annual.csv, BOOKINGS
-- CAL.csv, and Per Dress Calendar.csv were skipped (visual dashboard/calendar
-- exports, not structured source data).
--
-- RUN ONCE ONLY — see note in 0003 about ALTER TABLE ADD COLUMN not being
-- safely re-runnable. Has its own npm script, not part of db:migrate:*.

-- Preserve legacy Google Drive proof links on migrated bookings (new bookings
-- never populate these; they only ever use R2-backed validIdKey/paymentProofKey).
ALTER TABLE bookings ADD COLUMN validIdExternalUrl TEXT;
ALTER TABLE bookings ADD COLUMN paymentProofExternalUrl TEXT;

-- Historical rental transaction ledger (pre-Cloudflare), kept as read-only
-- reference data for the owner and the AI business assistant.
CREATE TABLE IF NOT EXISTS transactions (
  id               TEXT PRIMARY KEY,
  bookingDate      TEXT,
  code             TEXT,
  dressName        TEXT,
  customerName     TEXT,
  startDate        TEXT,
  endDate          TEXT,
  rateType         TEXT,
  rate             TEXT,
  qty              TEXT,
  subtotal         TEXT,
  deposit          TEXT,
  discount         TEXT,
  grandTotal       TEXT,
  status           TEXT,
  paymentsReceived TEXT,
  paymentStatus    TEXT
);

CREATE INDEX IF NOT EXISTS idx_transactions_dress ON transactions(dressName);

-- Fill in 2-day/3-day prices from Pricing.csv for dresses that already exist
-- (matched by name, case-insensitive). Only touches price2/price3.
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Celine');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Amore');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Sakura');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Roselle');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Aurelia');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Vienna');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Sangria');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Ivory');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Rose');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Midnight');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Valentina');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Angel');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Serena');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Soleil');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Celeste');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Eloise');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Allesia');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Athena');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Zaria');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Cathaleya');
UPDATE dresses SET price2 = '300', price3 = '350', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Sandal');
UPDATE dresses SET price2 = '400', price3 = '450', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Ashley');
UPDATE dresses SET price2 = '400', price3 = '', updatedAt = datetime('now') WHERE LOWER(name) = LOWER('Stacy');

-- Real legacy booking request(s) from the old Google Apps Script system.
-- (Excluded one obvious test row: customer name "testing", address/notes "sss".)
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('a76a7a01-09be-4cd0-a131-12b1cfc643a0', 'Rental', 'Trisha Maye Vllahermosa', '9625770832', 'Customer pickup', 'Midnight', '2026-11-24', 2, '2026-11-24', '2026-11-25', 'Pickup', 'Customer pickup', 0, '', '', 'Midnight', '', 'https://drive.google.com/file/d/1cXgOhVMdkhSA2vw67IGoCDApKhqvId4D/view?usp=drivesdk', 'https://drive.google.com/file/d/1JTeaYJuwc0jSnjM4TalzvUcJo_zEJn5p/view?usp=drivesdk', 'Declined', '2026-11-17T15:49:48.000Z', '2026-11-17T15:49:48.000Z');

-- 250 historical transactions.
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_001', '2026-09-28', 'SC005', 'Aurelia', 'Jannah Althea Cabras', '2026-09-28', '2026-09-29', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_002', '2026-09-28', 'SC011', 'Valentina', 'Eliza Jhane Maranga', '2026-09-28', '2026-09-29', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_003', '2026-09-28', 'SC020', 'Sandal', 'Jannah Althea Cabras', '2026-09-28', '2026-09-28', '2 Day Rent', '300.00', '1', '300.00', '0.00', '0', '300.00', 'Completed', '300.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_004', '2026-09-28', 'SC006', 'Vienna', 'Trisha B Oyoa', '2026-09-28', '2026-09-29', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_005', '2026-10-02', 'SC006', 'Vienna', 'Rhoda Toh', '2026-10-02', '2026-10-03', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Completed', '650.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_006', '2026-10-03', 'SC011', 'Valentina', 'Gel Callie', '2026-10-03', '2026-10-04', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_007', '2026-10-03', 'SC001', 'Celine', 'Wen Callie', '2026-10-03', '2026-10-04', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_008', '2026-10-03', 'SC012', 'Angel', 'Alexandra De Sam', '2026-10-03', '2026-10-04', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_009', '2026-10-03', 'SC001', 'Celeste', 'Majolica Santos', '2026-10-03', '2026-10-04', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_010', '2026-10-04', 'SC012', 'Angel', 'Ma. Meagan Lanipa', '2026-10-04', '2026-10-05', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_011', '2026-10-05', 'SC006', 'Sakura', 'Veronica Isabel Ursal', '2026-10-05', '2026-10-06', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_012', '2026-10-07', 'SC005', 'Aurelia', 'Jennifer Trazona', '2026-10-07', '2026-10-09', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '650.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_013', '2026-10-08', 'SC011', 'Valentina', 'Laurria', '2026-10-08', '2026-10-09', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_014', '2026-10-09', 'SC020', 'Cathaleya', 'Grosby Hisoler', '2026-10-09', '2026-10-11', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Completed', '650.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_015', '2026-10-09', 'SC001', 'Celine', 'Zabynah Faye G. Malinao', '2026-10-09', '2026-10-10', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_016', '2026-10-09', 'SC006', 'Vienna', 'Scarlet Zinnia', '2026-10-09', '2026-10-10', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_017', '2026-10-11', 'SC016', 'Eloise', 'Therese Marturillas', '2026-10-11', '2026-10-12', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_018', '2026-10-11', 'SC021', 'Ashley', 'Ritchelle Catadman', '2026-10-11', '2026-10-12', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_019', '2026-10-11', 'SC010', 'Midnight', 'Kyla Chael', '2026-10-11', '2026-10-12', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_020', '2026-10-11', 'SC009', 'Rose', 'Kyla Chael', '2026-10-11', '2026-10-12', '2 Day Rent', '400.00', '1', '400.00', '0.00', '0', '400.00', 'Completed', '400.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_021', '2026-10-14', 'SC009', 'Rose', 'Samantha Nicole A.Raganas', '2026-10-14', '2026-10-15', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_022', '2026-10-15', 'SC020', 'Cathaleya', 'Honey Namit', '2026-10-15', '2026-10-16', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_023', '2026-10-16', 'SC001', 'Celine', 'Marie Cris Cabanada', '2026-10-16', '2026-10-17', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_024', '2026-10-17', 'SC013', 'Serena', 'Marithe Gonzalez Bagatsolon', '2026-10-17', '2026-10-18', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_025', '2026-10-23', 'SC011', 'Valentina', 'Christine Carbos', '2026-10-23', '2026-10-24', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_026', '2026-10-24', 'SC009', 'Zaria', 'Janine Kilaton', '2026-10-23', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_027', '2026-11-22', 'SC006', 'Vienna', '', '2026-11-22', '2026-11-23', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Cancelled', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_028', '2026-11-22', 'SC011', 'Valentina', 'Janine Claire Great', '2026-11-22', '2026-11-23', '2 Day Rent', '400.00', '1', '400.00', '0.00', '0', '400.00', 'Cancelled', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_029', '2026-10-23', 'SC009', 'Rose', 'Kyle Chael', '2026-10-23', '2026-10-24', '2 Day Rent', '400.00', '1', '400.00', '0.00', '0', '400.00', 'Reserved', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_030', '2026-10-27', 'SC009', 'Rose', 'Florie Bianca C. Bardon', '2026-10-27', '2026-10-29', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_031', '2026-10-24', 'SC020', 'Cathaleya', 'Hazel Ann L. Aguitong', '2026-10-23', '2026-10-25', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_032', '2026-10-26', 'SC013', 'Serena', 'Charmine mancao', '2026-10-26', '2026-10-28', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_033', '2026-10-18', 'SC006', 'Vienna', 'Jatinder Singh', '2026-10-18', '2026-10-19', '3 Day Rent', '450.00', '0', '0.00', '0.00', '0', '0.00', 'Reserved', '200.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_034', '2026-10-15', 'SC017', 'Allesia', 'Tanche Abejo', '2026-10-15', '2026-10-16', '2 Day Rent', '400.00', '0', '400.00', '200.00', '0', '600.00', 'Completed', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_035', '2026-10-24', 'SC012', 'Angel', 'Jhemmalyn Polangco', '2026-10-24', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_036', '2026-11-03', 'SC007', 'Sangria', 'Ashley Shey A. Marilla', '2026-11-03', '2026-11-05', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_037', '2026-10-31', 'SC020', 'Cathaleya', 'Lorea Rebato', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_038', '2026-10-25', 'SC001', 'Celine', 'Jo-ann Bahian', '2026-10-24', '2026-10-26', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_039', '2026-10-24', 'SC010', 'Midnight', 'Lanie Mae F. Elustrisimo', '2026-10-24', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_040', '2026-10-19', 'SC001', 'Celine', 'Mecca Cabaron', '2026-10-19', '2026-10-21', '3 Day Rent', '450.00', '1', '450.00', '200.00', '0', '650.00', 'Completed', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_041', '2026-10-22', 'SC012', 'Angel', 'Alysa Mae D. Dagoy', '2026-10-22', '2026-10-23', '2 Day Rent', '400.00', '1', '400.00', '300.00', '0', '700.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_042', '2026-10-24', 'SC006', 'Sakura', '_sheciaishai', '2026-10-24', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '200.00', 'Partially Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_043', '2026-10-22', 'SC020', 'Cathaleya', 'Li Ng', '2026-10-22', '2026-10-23', '2 Day Rent', '400.00', '1', '400.00', '', '0', '400.00', 'Completed', '600.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_044', '2026-12-03', 'SC023', 'Stacy', 'SE Elles', '2026-12-03', '2026-12-04', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_045', '2026-10-29', 'SC004', 'Roselle', 'Cyzarine Baguio', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_046', '2026-10-29', 'SC006', 'Sakura', 'quaer.1', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_047', '2026-10-29', 'SC007', 'Sangria', 'Kimberly Appari', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Reserved', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_048', '2026-10-25', 'SC006', 'Vienna', 'Jiezl Concepcion', '2026-10-25', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '200.00', '0', '600.00', 'Completed', '0.00', '2');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_049', '2026-11-12', 'SC010', 'Midnight', 'Rosemarie Lawas', '2026-11-12', '2026-11-13', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_050', '2026-11-12', 'SC004', 'Roselle', 'Lovely Lucero', '2026-11-12', '2026-11-13', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_051', '2026-10-29', 'SC016', 'Eloise', 'Allyne Abayon', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_052', '2026-10-25', 'SC006', 'Vienna', 'Aj Edelvise C. Villaro', '2026-10-25', '2026-10-26', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_053', '2026-10-22', 'SC011', 'Valentina', 'Mechell ramas', '2026-10-25', '2026-10-27', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_054', '2026-10-22', 'SC004', 'Roselle', 'Franz Leuterio', '2026-10-23', '2026-10-24', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_055', '2026-10-22', 'SC006', 'Sakura', 'Kyla Chael', '2026-10-23', '2026-10-24', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_056', '2026-10-22', 'SC001', 'Celine', 'Kyla Chael', '2026-10-23', '2026-10-24', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_057', '2026-10-22', 'SC002', 'Amore', 'iamsansaiii', '2026-10-25', '2026-10-26', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_058', '2026-10-22', 'SC015', 'Celeste', 'trishyaaanggggg', '2026-10-25', '2026-10-26', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_059', '2026-10-22', 'SC009', 'Rose', 'Jelly Mae Caringal', '2026-10-25', '2026-10-26', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_060', '2026-10-22', 'SC013', 'Serena', 'Samantha Gine', '2026-10-23', '2026-10-25', '3 Day Rent', '450.00', '1', '450.00', '', '', '450.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_061', '2026-10-22', 'SC016', 'Eloise', 'Arah karyll Fuentes', '2026-10-24', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_062', '2026-10-23', 'SC013', 'Serena', 'Prescious Morfe Bauntad', '2026-10-30', '2026-11-01', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_063', '2026-10-23', 'SC018', 'Athena', 'Aeliyatt Tecson', '2026-10-24', '2026-10-25', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_064', '2026-10-23', 'SC015', 'Celeste', 'Luisa delapena', '2026-10-27', '2026-10-28', '2 Day Rent', '400.00', '1', '400.00', '', '', '400.00', '', '0.00', 'Pending');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_065', '2026-12-24', 'SC020', 'Cathaleya', 'Yu Na', '12/5/26', '2026-12-07', '3 Day Rent', '450.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_066', '2026-10-28', 'SC013', 'Serena', 'Prescious Ayah Bauntad', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_067', '2026-10-31', 'SC012', 'Angel', 'Althea Maxine B. Teves', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_068', '2026-11-29', 'SC016', 'Eloise', 'Joshua Tumabini', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_069', '2026-11-06', 'SC006', 'Vienna', 'Janile Unabia', '2026-11-06', '2026-11-07', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_070', '2026-11-06', 'SC016', 'Eloise', 'Marriel Bontuyan', '2026-11-06', '2026-11-07', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '0.00', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_071', '2026-10-29', '', 'Ashley', 'Jalen Rose De Jesus', '2026-10-29', '2026-10-30', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_072', '2026-10-30', '', 'Celine', 'Glaiza Jamil Cabatas', '2026-11-06', '2026-11-07', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_073', '2026-11-01', '', 'Midnight', 'Dexy Marie Getes', '2026-11-01', '2026-11-03', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_074', '2026-10-30', '', 'Amore', 'Jayne Navaja', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_075', '2026-12-30', '', 'Valentina', 'RAVEN RYME SOLLANO', '2026-10-30', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_076', '2026-10-31', '', 'Vienna', 'JANKIE SANCHEZ', '2026-10-30', '2026-10-31', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_077', '2026-10-30', '', 'Sangria', 'Alagaban dixie bea', '2026-10-30', '2026-10-31', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_078', '2026-11-19', '', 'Midnight', 'Heaven Lee', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_079', '2026-10-31', '', 'Zaria', 'Claire Nuique', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_080', '2026-11-02', '', 'Rose', 'Ryza Victoria Goyonan', '2026-10-31', '2026-10-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_081', '2026-11-02', '', 'Athena', 'Manuella Katrina G. Acido', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_082', '2026-11-02', '', 'Sakura', 'Faith Arnaiz', '2026-10-31', '2026-11-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_083', '2026-11-02', '', 'Allesia', 'Mary Joy Ranara', '2026-12-31', '2026-12-01', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_084', '2026-11-02', '', 'Ashley', 'Ashly pawaan', '2026-12-01', '2026-12-02', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_085', '2026-11-02', '', 'Angel', 'Randel Jay Mendaros', '2026-12-03', '2026-12-04', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_086', '2026-11-02', '', 'Sakura', 'Krizia Yvonne Maravillas', '2027-01-08', '2027-01-10', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_087', '2026-11-04', '', 'Ashley', 'antoniette reyes', '2026-11-02', '2026-11-03', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_088', '2026-11-04', '', 'Valentina', 'Kyla Marie Regis', '2026-11-06', '2026-11-08', '3 Day Rent', '450.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_089', '2026-11-04', '', 'Eloise', 'Maeliza Gail Amoroso', '2026-11-13', '2026-11-14', '3 Day Rent', '450.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_090', '2026-11-06', '', 'Celeste', 'Jey Ann', '2026-11-06', '2026-11-07', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_091', '2026-11-06', '', 'Angel', 'Ren Vilaniso', '2026-11-06', '2026-11-08', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_092', '2026-11-06', '', 'Vienna', 'Krystille Anne Rodrigo', '2026-11-09', '2026-11-11', '3 Day Rent', '450.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_093', '2026-11-06', '', 'Zaria', 'Mariel Faith Papasin', '2026-11-14', '2026-11-15', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_094', '2026-11-06', '', 'Vienna', 'Crystel Baclayon', '2026-12-08', '2026-12-10', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_095', '2026-11-06', '', 'Allesia', 'Fernandez, Dannah Marie B.', '2026-11-12', '2026-11-05', '3 Day Rent', '450.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_096', '2026-11-06', '', 'Midnight', 'Sheila Marie Feliciano', '2026-11-14', '2026-11-15', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_097', '2026-11-06', '', 'Amore', 'Gwen Vensuel Anne Acojedo', '2026-11-07', '2026-11-08', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_098', '2026-11-06', '', 'Cathaleya', 'Gilian Cabaguing', '2026-11-07', '2026-11-09', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_099', '2026-11-06', '', 'Stacy', 'Rose Wyn Nadonza', '2026-11-08', '2026-11-09', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_100', '2026-11-06', '', 'Valentina', 'Khesia Degal', '2026-11-15', '2026-11-16', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_101', '2026-11-06', '', 'Serena', 'Fretzy Belandres', '2026-11-11', '2026-11-12', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_102', '2026-11-06', '', 'Cathaleya', 'Hazel Sepasip', '2026-11-24', '2026-11-25', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_103', '2026-11-06', '', 'Amore', 'Eushecka Twyla E. Mabini', '2026-11-12', '2026-11-13', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_104', '2026-11-06', '', 'Vienna', 'Jerry Ann Del Rosario', '2026-11-11', '2026-11-12', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_105', '2026-11-06', '', 'Valentina', 'Aslie Nicole Perez', '2026-11-13', '2026-11-14', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_106', '2026-11-06', '', 'Zaria', 'Faith Ianvie Caputol', '2026-11-11', '2026-11-12', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_107', '2026-11-06', '', 'Vienna', 'Shane Fabia', '2026-11-13', '2026-11-14', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_108', '2026-11-06', '', 'Cathaleya', 'Rochel Hortezano', '2026-11-15', '2026-11-16', '2 Day Rent', '400.00', '', '0.00', '', '', '0.00', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_109', '2026-11-06', '', 'Zaria', 'Katelyn Kaye Estrada', '2026-11-27', '2026-11-28', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_110', '2026-11-06', '', 'Amore', 'Jhona Cuizon', '2026-11-15', '2026-11-16', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_111', '2026-11-06', '', 'pink rodeo', 'Alliyah Isabelle Niala', '2026-11-16', '2026-11-16', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_112', '2026-11-06', '', 'Serena', 'ABIGAIL ANGEL A. ALIMENTO', '2029-11-17', '2026-11-19', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_113', '2026-11-06', '', 'Serena', 'Kriztel Andrei L. Navaja', '2026-11-27', '2026-11-28', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_114', '2026-11-06', '', 'Cathaleya', 'Abril Navarrete Pelonio', '2026-11-22', '2026-11-23', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_115', '2026-11-06', '', 'Cathaleya', '', '', '', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_116', '2026-11-06', '', 'Amora', 'Shin Su', '2026-11-19', '2026-11-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_117', '2026-11-06', '', 'Pink Rodeo', 'Ashley Villamor', '2026-12-12', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_118', '2026-11-06', '', 'Stacy', 'Mae Borromeo', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_119', '2026-11-06', '', 'Midnight', 'krizyle', '2026-11-20', '2026-11-21', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_120', '2026-11-06', '', 'Vienna', 'MAEPOLE SARANILLO', '2026-11-24', '2026-11-25', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_121', '2026-11-06', '', 'Angel', 'Rachel Mae', '2026-11-27', '2026-11-29', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_122', '2026-11-06', '', 'Sangria', 'Vyama Atupan', '2026-11-21', '2026-11-22', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_123', '2026-11-06', '', 'Stacy', 'Meri Anna', '2026-11-18', '2026-11-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_124', '2026-11-06', '', 'Sangria', 'Antoniette C. Baguio', '2026-12-06', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_125', '2026-11-06', '', 'Pink Rodeo', 'Aiza Acujedo Millan', '2026-12-05', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_126', '2026-11-06', '', 'Blue Rodeo', 'Grace Faye', '2026-12-02', '2026-12-04', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_127', '2026-11-06', '', 'Belinda', 'Maryrose Dejos', '2026-11-20', '2026-11-22', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_128', '2026-11-06', '', 'Cathaleya', 'aliah bicada amante', '2026-11-20', '2026-11-24', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_129', '2026-11-06', '', 'Blue Rodeo', 'Clark Christer Roque', '2026-11-21', '2026-11-25', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_130', '2026-11-06', '', 'Rose', 'chuchuchin', '2026-12-08', '2026-12-09', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_131', '2026-11-06', '', 'Sakura', 'aliiyeaaah', '2026-11-28', '2026-11-30', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_132', '2026-11-06', '', 'Allesia', 'Andrea Del Rosario', '2026-11-28', '2026-11-30', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_133', '2026-11-06', '', 'Serena', 'aaashllyyyy', '2026-11-22', '2026-11-23', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_134', '2026-11-06', '', 'Eloise', 'Trexy Jane Tiongco', '2026-11-28', '2026-11-29', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_135', '2026-11-06', '', 'Amore', 'Althea Danielle Gaviola Flores', '2026-11-28', '2026-11-29', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_136', '2026-11-06', '', 'Belinda', 'Floramae Bedolido', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_137', '2026-11-06', '', 'Amora', 'Danica Shane Belia', '2026-12-03', '2026-12-04', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_138', '2026-11-06', '', 'Midnight', 'Nenia Tipdas', '2026-12-03', '2026-12-04', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_139', '2026-11-06', '', 'Brown Rodeo', 'Tsi Tsay', '2026-11-25', '2026-11-27', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_140', '2026-11-06', '', 'Celine', 'Aishi amore', '2026-11-25', '2026-11-26', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_141', '2026-11-06', '', 'Eloise', 'Mimi Odchigue - silver sandal', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_142', '2026-11-06', '', 'Brown Rodeo', 'Nyz Batobalonos', '2026-12-15', '2026-12-16', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_143', '2026-11-06', '', 'Blue Rodeo', 'anndftntj', '2026-12-15', '2026-12-16', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_144', '2026-11-06', '', 'Pink Rodeo', 'Honey Miro', '2026-12-15', '2026-12-16', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_145', '2026-11-06', '', 'Brown Rodeo', 'Niljean Rosario', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_146', '2026-11-06', '', 'Stacy', 'Francheska Manayon', '2026-12-07', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_147', '2026-11-06', '', 'Brown Rodeo', 'Aliana Ruiz', '2026-12-04', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_148', '2026-11-06', '', 'Brown Rodeo', 'Keigh Trishia Opingo', '2026-11-27', '2026-11-28', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_149', '2026-11-06', '', 'Aurelia', 'Fatrecia Torino', '2026-11-27', '2026-11-29', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_150', '2026-11-06', '', 'Brown Rodeo', 'Casey Gajeton', '2026-12-16', '2026-12-18', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_151', '2026-11-06', '', 'Eloise', 'Espinosa Carde Al', '2026-12-05', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_152', '2026-11-06', '', 'Angel', 'Calinawan, Mary Margarette', '2026-12-07', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_153', '2026-11-06', '', 'Blue Rodeo', '', '2026-12-04', '2026-12-05', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_154', '2026-11-06', '', 'Pink Rodeo', 'Lea Dabalos Ortega', '2026-12-03', '2026-12-05', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_155', '2026-11-06', '', 'Vienna', 'Catherine nadera', '2026-12-04', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_156', '2026-11-06', '', 'Amora', 'Geeann Carla', '2026-11-27', '2026-11-28', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_157', '2026-11-06', '', 'Pink Rodeo', 'Abren Ancero', '2026-12-16', '2026-12-18', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_158', '2026-11-06', '', 'Angel', 'veraabarca', '2026-11-29', '2026-11-30', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_159', '2026-11-06', '', 'Blue Rodeo', 'Valdehueza Jolina Claire', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_160', '2026-11-06', '', 'Amore', 'm4iiluvzu', '2026-12-07', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_161', '2026-11-06', '', 'Amora', 'fuuuckaccino', '2026-11-29', '2026-11-30', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_162', '2026-11-06', '', 'Roselle', 'Nicole Abellar Suerto', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_163', '2026-11-06', '', 'Brown Rodeo', 'Rema Pag-ilion', '2026-11-30', '2026-12-02', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_164', '2026-11-06', '', 'Amora', 'elohyuar', '2026-12-06', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_165', '2026-11-06', '', 'Cathaleya', 'elohyuar', '2026-12-12', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_166', '2026-11-06', '', 'Serena', 'Ciara Mae Busmeon', '', '', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_167', '2026-11-06', '', 'Pink Rodeo', 'Lourdes Diacor', '2026-12-07', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_168', '2026-11-07', '', 'Brown Rodeo', 'Lourdes Diacor', '2026-12-07', '2026-12-08', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_169', '2026-11-08', '', 'Cathaleya', 'Alexa Magallanes', '2026-11-30', '2026-12-01', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_170', '2026-11-09', '', 'Sakura', 'Ryza Garcia', '2026-12-04', '2026-12-05', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_171', '2026-11-10', '', 'petals', 'p r e c e', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_172', '2026-11-11', '', 'Sakura', 'Mesh Bantecil', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_173', '2026-11-12', '', 'Angel', 'Clarice Ann', '2026-12-02', '2026-12-03', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_174', '2026-11-13', '', 'Celine', 'Co.inle / Nicole Sanchez', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_175', '2026-11-14', '', 'Brown Rodeo', 'Catherine Guzman Bebero', '2026-12-18', '2026-12-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_176', '2026-11-15', '', 'Roselle', 'Jenevie Pacres', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_177', '2026-11-16', '', 'Valentina', 'Jaiza Rose E. Pogoy', '2026-12-03', '2026-12-04', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_178', '2026-11-17', '', 'Brown Rodeo', 'Marriel Arelllano', '2026-12-18', '2026-12-18', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_179', '2026-11-18', '', 'Belinda', 'Dan vergara', '2026-12-03', '2026-12-04', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_180', '2026-11-19', '', 'Solenn', 'Sheal Nicole', '2026-12-09', '2026-12-10', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_181', '2026-11-20', '', 'Amora', 'Rocelle Caberte', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_182', '2026-11-21', '', 'Cathaleya', 'Daisy Pacada Repusar', '2026-12-06', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_183', '2026-11-22', '', 'Belle', 'Zamantha Vender', '2026-12-04', '2026-12-05', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_184', '2026-11-23', '', 'Brown Rodeo', 'Jennie Moto', '2026-12-12', '12/12/2026', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_185', '2026-11-24', '', 'Amore', 'Rhuby Ann', '2026-12-04', '2026-12-05', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_186', '2026-11-25', '', 'Vienna', 'Maris Canares', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_187', '2026-11-26', '', 'Aurelia', 'Gayel Makipig', '2026-12-06', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_188', '2026-11-27', '', 'Solenn', 'renaline ybanez', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_189', '2026-11-28', '', 'Midnight', 'Jing Kay Juarez', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_190', '2026-11-29', '', 'Athena', 'Jessa mae araco', '2026-12-04', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_191', '2026-11-30', '', 'Vienna', 'Crystel Baclayon', '2026-12-08', '2026-12-10', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_192', '2026-12-01', '', 'Serena', 'Michelle A. Larawan', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_193', '2026-12-02', '', 'Celeste Black', 'bea cabarles', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_194', '2026-12-03', '', 'Midnight', 'Jèy Em', '2026-12-06', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_195', '2026-12-04', '', 'Brown Rodeo', 'Regine Palabon', '2026-12-08', '2026-12-09', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_196', '2026-12-05', '', 'Pink Rodeo', 'EL AH OT', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_197', '2026-12-06', '', 'Valentina', 'Joy Abigail Ralia', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_198', '2026-12-06', '', 'Brown Rodeo', 'Marriel Arellano', '2026-12-18', '2026-12-19', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_199', '2026-12-06', '', 'Soleil', 'Kharla Kristine Bihag', '2026-12-08', '2026-12-09', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_200', '2026-12-06', '', 'Ivory', 'Blaise Chloie Veloso', '2026-12-05', '2026-12-06', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_201', '2026-12-06', '', 'Allesia', 'Mary Mae Tampus', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_202', '2026-12-06', '', 'Midnight', 'Trisha Laytani', '2026-12-18', '2026-12-19', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_203', '2026-12-06', '', 'Vienna', 'vee paraiso', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_204', '2026-12-06', '', 'Ashley', 'Jemabels', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_205', '2026-12-06', '', 'Midnight', 'Blaire Frances', '2026-12-20', '2026-12-21', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_206', '2026-12-06', '', 'Angel', 'Zyma Alyssa Nicole Lucido', '2026-12-06', '2026-12-07', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_207', '2026-12-06', '', 'Amora', 'Xiv Jade', '2026-12-08', '2026-12-09', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_208', '2026-12-06', '', 'Rose', 'Whenvyn Janee Badayos', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_209', '2026-12-06', '', 'Ashley', 'Whenvyn Janee Badayos', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_210', '2026-12-06', '', 'Pink Rodeo', 'Ella Loque', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_211', '2026-12-06', '', 'Brown Rodeo', 'Cherry Faith Malunes Solibio', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_212', '2026-12-06', '', 'Angel', 'Ryza Mae Ocenar - filipiniana', '2027-01-09', '2027-01-11', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_213', '2026-12-06', '', 'Aurelia', 'Micae', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_214', '2026-12-06', '', 'Midnight', 'Micae', '2026-12-16', '2026-12-17', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_215', '2026-12-06', '', 'Valentina', 'Rica Casas Go/ _ricsgo', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_216', '2026-12-06', '', 'Vienna', 'fresiealdonza - red filipiniana', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_217', '2026-12-06', '', 'Roselle', 'Nicole Melendres Libarnes', '2026-12-09', '2026-12-11', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_218', '2026-12-06', '', 'Angel', 'Giramy Diamante', '2026-12-09', '2026-12-10', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_219', '2026-12-06', '', 'Sangria', 'Chelsea Gallarde', '2026-12-21', '2026-12-22', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_220', '2026-12-06', '', 'Serena', '@sariteey', '2026-12-18', '2026-12-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_221', '2026-12-06', '', 'Serena', 'Faith Tolorio', '2026-12-09', '2026-12-10', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_222', '2026-12-06', '', 'Serena', 'Ruthchel Apostol', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_223', '2026-12-06', '', 'Amora', 'Kim Desuyo', '2026-12-18', '2026-12-19', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_224', '2026-12-06', '', 'Celeste Black', 'Klaire Patalinghug', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_225', '2026-12-07', '', 'Roselle', 'Jhea Lagmay Mebrano - 6 pm', '2026-12-19', '2026-12-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_226', '2026-12-08', '', 'Midnight', 'Mylene M.Necesario', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_227', '2026-12-09', '', 'Roselle', 'Shen Chavez', '2026-12-10', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_228', '2026-12-10', '', 'Pink Rodeo', 'Mary Chyle', '2026-12-10', '2026-12-11', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_229', '2026-12-12', '', 'Celeste Black', 'Jegrop Singh', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_230', '2026-12-13', '', 'Sophia', 'Lensey Jaluag', '2026-12-12', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_231', '2026-12-14', '', 'Serena', 'Rutchel Apostol', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_232', '2026-12-15', '', 'Angel', 'Christina Lor - white filipiniana', '2026-12-20', '2026-12-22', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_233', '2026-12-16', '', 'Amore', 'Lyka Cienne Babiera', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_234', '2026-12-17', '', 'Sakura', 'Elea Mitante', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_235', '2026-12-18', '', 'Angel', 'Kathlene Mae Dairo/@kathlenedairo', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_236', '2026-12-19', '', 'Eloise', 'Angel Odever', '2026-12-13', '2026-12-15', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_237', '2026-12-20', '', 'Blue Rodeo', 'Chio Abanid', '2026-12-17', '2026-12-19', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_238', '2026-12-21', '', 'Cathaleya', 'Bajoy Ybañez', '2026-12-18', '2026-12-20', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_239', '2026-12-22', '', 'Cathaleya', 'Reneth Corado - 8 pm return', '2026-12-10', '2026-12-11', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_240', '2026-12-23', '', 'Sophia', 'Rica Mae Quimbo Oling', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_241', '2026-12-24', '', 'Amora', 'Crisheen Gil', '2026-12-12', '2026-12-13', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_242', '2026-12-25', '', 'Soleil', 'Trisha Dela Cruz', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_243', '2026-12-26', '', 'Ashley', 'Kylla Tampus', '2026-12-11', '2026-12-12', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_244', '2026-12-27', '', 'Aurelia', 'Kylla Tampus', '2026-12-13', '2026-12-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_245', '2026-12-28', '', 'Valentina', 'Mia Cacho', '2026-12-14', '2026-12-15', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_246', '2026-12-29', '', 'Amore', 'Cristal Jane L. Bontilao', '2026-11-13', '2026-11-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_247', '2026-12-30', '', 'Midnight', 'Viang Le Sumile Apawan', '2026-11-20', '2026-11-21', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_248', '', '', 'Celeste Black', 'Cyra Denise', '2026-11-13', '2026-11-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_249', '', '', 'Amore', 'Shay Pk', '2026-11-13', '2026-11-14', '', '', '', '', '', '', '', '', '', 'Paid');
INSERT OR IGNORE INTO transactions
  (id, bookingDate, code, dressName, customerName, startDate, endDate, rateType, rate, qty,
   subtotal, deposit, discount, grandTotal, status, paymentsReceived, paymentStatus)
VALUES ('txn_250', '', '', 'Amora', 'Irajane Bagalanon', '2026-12-14', '2026-12-15', '', '', '', '', '', '', '', '', '', 'Paid');
