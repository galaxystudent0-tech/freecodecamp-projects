-- Periodic Table Database: all required fixes
-- Run with: psql --username=freecodecamp --dbname=periodic_table -f fix_database.sql

-- 1) Rename columns
ALTER TABLE properties RENAME COLUMN weight TO atomic_mass;
ALTER TABLE properties RENAME COLUMN melting_point TO melting_point_celsius;
ALTER TABLE properties RENAME COLUMN boiling_point TO boiling_point_celsius;

-- 2) NOT NULL constraints
ALTER TABLE properties ALTER COLUMN melting_point_celsius SET NOT NULL;
ALTER TABLE properties ALTER COLUMN boiling_point_celsius SET NOT NULL;
ALTER TABLE properties ALTER COLUMN atomic_mass SET NOT NULL;

-- 3) UNIQUE + NOT NULL on symbol and name
ALTER TABLE elements ADD UNIQUE (symbol);
ALTER TABLE elements ADD UNIQUE (name);
ALTER TABLE elements ALTER COLUMN symbol SET NOT NULL;
ALTER TABLE elements ALTER COLUMN name SET NOT NULL;

-- 4) atomic_number in properties references elements
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conrelid = 'elements'::regclass AND contype = 'p') THEN
    ALTER TABLE elements ADD PRIMARY KEY (atomic_number);
  END IF;
END $$;
ALTER TABLE properties ADD FOREIGN KEY (atomic_number) REFERENCES elements(atomic_number);

-- 5) types table
CREATE TABLE types (
  type_id SERIAL PRIMARY KEY,
  type VARCHAR(20) NOT NULL
);
INSERT INTO types(type) SELECT DISTINCT type FROM properties ORDER BY type;

-- 6) type_id foreign key in properties
ALTER TABLE properties ADD COLUMN type_id INT REFERENCES types(type_id);
UPDATE properties p SET type_id = t.type_id FROM types t WHERE p.type = t.type;
ALTER TABLE properties ALTER COLUMN type_id SET NOT NULL;

-- 7) Capitalize first letter of all symbols
UPDATE elements SET symbol = INITCAP(symbol);

-- 8) Remove trailing zeros from atomic_mass
ALTER TABLE properties ALTER COLUMN atomic_mass TYPE DECIMAL;
UPDATE properties SET atomic_mass = TRIM(TRAILING '0' FROM atomic_mass::TEXT)::DECIMAL;

-- 9) Add Fluorine and Neon
INSERT INTO elements(atomic_number, symbol, name) VALUES (9, 'F', 'Fluorine'), (10, 'Ne', 'Neon');
INSERT INTO properties(atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, type_id) VALUES
  (9,  'nonmetal', 18.998, -220,   -188.1, (SELECT type_id FROM types WHERE type = 'nonmetal')),
  (10, 'nonmetal', 20.18,  -248.6, -246.1, (SELECT type_id FROM types WHERE type = 'nonmetal'));

-- 10) Delete the fake element 1000
DELETE FROM properties WHERE atomic_number = 1000;
DELETE FROM elements WHERE atomic_number = 1000;

-- 11) Drop the old type column
ALTER TABLE properties DROP COLUMN type;
