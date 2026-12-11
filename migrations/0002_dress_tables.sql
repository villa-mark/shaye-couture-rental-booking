-- Shaye Couture — move the dress catalog out of the single-blob kv_store
-- row into real tables: one row per dress, one row per style, one row per
-- color. Replaces the old "catalog" JSON blob entirely.

CREATE TABLE IF NOT EXISTS dresses (
  id        TEXT PRIMARY KEY,
  name      TEXT NOT NULL,
  category  TEXT,              -- color/category, e.g. "White / Ivory"
  style     TEXT,              -- e.g. "Regular Collection"
  size      TEXT,
  status    TEXT,              -- "Available" | "Reserved" | "Unavailable"
  price2    TEXT,              -- 2-day rental price
  price3    TEXT,              -- 3-day rental price
  image     TEXT,              -- catalog photo (URL or data URL)
  image2    TEXT,              -- actual dress photo
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS dress_styles (
  name TEXT PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS dress_colors (
  name TEXT PRIMARY KEY
);

CREATE INDEX IF NOT EXISTS idx_dresses_category ON dresses(category);
CREATE INDEX IF NOT EXISTS idx_dresses_style ON dresses(style);

-- One-time migration of any existing catalog JSON blob (kv_store key
-- "catalog") into the new tables, then remove the blob.
INSERT OR IGNORE INTO dresses (id, name, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT
  je.value ->> '$.id',
  je.value ->> '$.name',
  je.value ->> '$.category',
  je.value ->> '$.style',
  je.value ->> '$.size',
  je.value ->> '$.status',
  je.value ->> '$.price2',
  je.value ->> '$.price3',
  je.value ->> '$.image',
  je.value ->> '$.image2',
  COALESCE(je.value ->> '$.createdAt', datetime('now')),
  COALESCE(je.value ->> '$.updatedAt', datetime('now'))
FROM kv_store, json_each(kv_store.value, '$.dresses') AS je
WHERE kv_store.key = 'catalog';

INSERT OR IGNORE INTO dress_styles (name)
SELECT je.value
FROM kv_store, json_each(kv_store.value, '$.styles') AS je
WHERE kv_store.key = 'catalog';

INSERT OR IGNORE INTO dress_colors (name)
SELECT je.value
FROM kv_store, json_each(kv_store.value, '$.colors') AS je
WHERE kv_store.key = 'catalog';

DELETE FROM kv_store WHERE key = 'catalog';
