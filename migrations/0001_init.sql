-- Shaye Couture — D1 schema (Cloudflare migration)

CREATE TABLE IF NOT EXISTS bookings (
  id               TEXT PRIMARY KEY,
  type             TEXT NOT NULL,              -- 'Rental' | 'Fitting'
  name             TEXT NOT NULL,
  phone            TEXT NOT NULL,
  address          TEXT,
  dress            TEXT,
  pickupDate       TEXT,
  duration         INTEGER,
  eventDate        TEXT,
  returnDate       TEXT,
  fulfillment      TEXT,
  deliveryTime     TEXT,
  fittingRequested INTEGER DEFAULT 0,
  fittingDate      TEXT,
  fittingTime      TEXT,
  fittingDresses   TEXT,
  notes            TEXT,
  validIdKey       TEXT,
  paymentProofKey  TEXT,
  status           TEXT NOT NULL,
  createdAt        TEXT NOT NULL,
  updatedAt        TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_bookings_status ON bookings(status);
CREATE INDEX IF NOT EXISTS idx_bookings_dress ON bookings(dress);

-- Generic key-value store: the dress catalog JSON (key "catalog", mirrors the
-- old Vercel Blob file) and the owner password hash (key "owner_password_hash",
-- set once "change password" is used; falls back to the OWNER_PASSWORD secret
-- until then).
CREATE TABLE IF NOT EXISTS kv_store (
  key   TEXT PRIMARY KEY,
  value TEXT NOT NULL
);
