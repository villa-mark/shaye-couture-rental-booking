-- Shaye Couture — add SKU `code` column to dresses, and one-time import
-- of the existing "Shaye Couture - Dress Inventory.csv" spreadsheet.
-- Dresses are matched by name (case-insensitive); any name that already
-- exists in the catalog is left untouched (no duplicates created).
-- category/style/price/image are intentionally left blank/default — fill
-- those in via the Catalog tab after import.
--
-- RUN ONCE ONLY. Unlike 0001/0002, this file is NOT safe to re-run: SQLite
-- has no "ADD COLUMN IF NOT EXISTS", so running this a second time against
-- a database that already has the `code` column will fail. That's why this
-- has its own npm script (db:import-inventory:local/remote) instead of being
-- folded into db:migrate:local/remote.

ALTER TABLE dresses ADD COLUMN code TEXT;

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_01', 'Celine', 'SC001', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Celine'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_02', 'Amore', 'SC002', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Amore'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_03', 'Sakura', 'SC003', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Sakura'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_04', 'Roselle', 'SC004', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Roselle'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_05', 'Aurelia', 'SC005', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Aurelia'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_06', 'Vienna', 'SC006', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Vienna'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_07', 'Sangria', 'SC007', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Sangria'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_08', 'Ivory', 'SC008', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Ivory'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_09', 'Rose', 'SC009', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Rose'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_10', 'Midnight', 'SC010', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Midnight'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_11', 'Valentina', 'SC011', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Valentina'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_12', 'Angel', 'SC012', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Angel'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_13', 'Serena', 'SC013', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Serena'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_14', 'Soleil', 'SC014', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Soleil'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_15', 'Celeste', 'SC015', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Celeste'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_16', 'Eloise', 'SC016', '', 'Regular Collection', 'Small', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Eloise'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_17', 'Allesia', 'SC017', '', 'Regular Collection', 'Medium', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Allesia'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_18', 'Athena', 'SC018', '', 'Regular Collection', 'Medium', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Athena'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_19', 'Zaria', 'SC019', '', 'Regular Collection', 'Medium', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Zaria'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_20', 'Cathaleya', 'SC020', '', 'Regular Collection', 'Medium', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Cathaleya'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_21', 'Ashley', 'SC021', '', 'Regular Collection', 'Medium', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Ashley'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_22', 'Sandal', 'SC022', '', 'Regular Collection', 'ANY', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Sandal'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_23', 'Stacy', 'Sc023', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Stacy'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_24', 'Pink Rodeo', 'SC024', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Pink Rodeo'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_25', 'Brown Rodeo', 'SC025', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Brown Rodeo'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_26', 'Blue Rodeo', 'SC026', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Blue Rodeo'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_27', 'Amora', 'SC027', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Amora'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_28', 'Belinda', 'SC028', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Belinda'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_29', 'petals', 'SC029', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('petals'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_30', 'Solenn', 'SC030', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Solenn'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_31', 'Belle', 'SC031', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Belle'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_32', 'Celeste Black', 'SC032', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Celeste Black'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_33', 'Aliana', 'SC032', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Aliana'));

INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
SELECT 'dress_csv_34', 'Sophia', 'SC33', '', 'Regular Collection', '', 'Available', '', '', '', '', datetime('now'), datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM dresses WHERE LOWER(name) = LOWER('Sophia'));
