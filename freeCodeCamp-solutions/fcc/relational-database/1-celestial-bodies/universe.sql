-- Celestial Bodies Database
-- Restore with:  psql -U postgres < universe.sql

DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_type VARCHAR(30) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  distance_from_earth NUMERIC(12,2),
  description TEXT,
  has_life BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  temperature INT NOT NULL,
  mass NUMERIC(10,3),
  is_spherical BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  number_of_moons INT NOT NULL,
  radius_km INT,
  has_life BOOLEAN NOT NULL DEFAULT FALSE,
  description TEXT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter_km INT NOT NULL,
  is_spherical BOOLEAN NOT NULL DEFAULT TRUE,
  description TEXT
);

CREATE TABLE asteroid (
  asteroid_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  diameter_km INT NOT NULL,
  is_hazardous BOOLEAN NOT NULL DEFAULT FALSE
);

INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, distance_from_earth, description, has_life) VALUES
('Milky Way', 'Spiral', 13600, 0, 'Our home galaxy', TRUE),
('Andromeda', 'Spiral', 10000, 2537000, 'Nearest large galaxy', FALSE),
('Triangulum', 'Spiral', 10000, 2730000, 'Third largest in Local Group', FALSE),
('Whirlpool', 'Spiral', 400, 23000000, 'Interacting grand-design spiral', FALSE),
('Sombrero', 'Spiral', 13250, 29350000, 'Bright nucleus and dust lane', FALSE),
('Large Magellanic Cloud', 'Irregular', 13000, 163000, 'Satellite of the Milky Way', FALSE);

INSERT INTO star (name, galaxy_id, temperature, mass, is_spherical) VALUES
('Sun', 1, 5778, 1.000, TRUE),
('Sirius', 1, 9940, 2.063, TRUE),
('Betelgeuse', 1, 3500, 16.500, TRUE),
('Alpheratz', 2, 13800, 3.800, TRUE),
('Proxima Centauri', 1, 3042, 0.122, TRUE),
('R136a1', 6, 46000, 215.000, TRUE);

INSERT INTO planet (name, star_id, number_of_moons, radius_km, has_life, description) VALUES
('Mercury', 1, 0, 2439, FALSE, 'Closest to the Sun'),
('Venus', 1, 0, 6051, FALSE, 'Hottest planet'),
('Earth', 1, 1, 6371, TRUE, 'Our home'),
('Mars', 1, 2, 3389, FALSE, 'The red planet'),
('Jupiter', 1, 95, 69911, FALSE, 'Largest planet'),
('Saturn', 1, 146, 58232, FALSE, 'Famous rings'),
('Uranus', 1, 28, 25362, FALSE, 'Rotates on its side'),
('Neptune', 1, 16, 24622, FALSE, 'Strongest winds'),
('Proxima b', 5, 0, 7160, FALSE, 'Exoplanet in habitable zone'),
('Proxima d', 5, 0, 5000, FALSE, 'Small exoplanet'),
('Sirius X', 2, 0, 9000, FALSE, 'Hypothetical planet'),
('Andromeda Prime', 4, 0, 12000, FALSE, 'Hypothetical planet');

INSERT INTO moon (name, planet_id, diameter_km, is_spherical, description) VALUES
('Moon', 3, 3474, TRUE, 'Earth''s moon'),
('Phobos', 4, 22, FALSE, 'Larger moon of Mars'),
('Deimos', 4, 12, FALSE, 'Smaller moon of Mars'),
('Io', 5, 3643, TRUE, 'Volcanic moon'),
('Europa', 5, 3122, TRUE, 'Icy moon'),
('Ganymede', 5, 5268, TRUE, 'Largest moon'),
('Callisto', 5, 4821, TRUE, 'Heavily cratered'),
('Amalthea', 5, 167, FALSE, 'Inner moon of Jupiter'),
('Himalia', 5, 140, FALSE, 'Irregular moon'),
('Titan', 6, 5150, TRUE, 'Thick atmosphere'),
('Enceladus', 6, 504, TRUE, 'Ice geysers'),
('Mimas', 6, 396, TRUE, 'Death Star look-alike'),
('Rhea', 6, 1527, TRUE, 'Second largest of Saturn'),
('Iapetus', 6, 1469, TRUE, 'Two-toned moon'),
('Dione', 6, 1123, TRUE, 'Icy moon of Saturn'),
('Tethys', 6, 1062, TRUE, 'Large crater Odysseus'),
('Titania', 7, 1578, TRUE, 'Largest moon of Uranus'),
('Oberon', 7, 1523, TRUE, 'Outermost major moon of Uranus'),
('Miranda', 7, 471, TRUE, 'Extreme terrain'),
('Triton', 8, 2707, TRUE, 'Retrograde orbit'),
('Nereid', 8, 357, FALSE, 'Eccentric orbit');

INSERT INTO asteroid (name, diameter_km, is_hazardous) VALUES
('Ceres', 939, FALSE),
('Vesta', 525, FALSE),
('Apophis', 0, TRUE);
