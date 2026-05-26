CREATE DATABASE universe;

\c universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  age_in_millions_of_years INT NOT NULL,
  has_life BOOLEAN NOT NULL,
  galaxy_type VARCHAR(50)
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  age_in_millions_of_years INT NOT NULL,
  temperature INT,
  is_spherical BOOLEAN NOT NULL
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  number_of_moons INT NOT NULL,
  distance_from_star NUMERIC,
  has_life BOOLEAN NOT NULL
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter_km INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE constellation (
  constellation_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  visible_from_earth BOOLEAN NOT NULL,
  number_of_stars INT NOT NULL
);

INSERT INTO galaxy(name, description, age_in_millions_of_years, has_life, galaxy_type)
VALUES
('Milky Way', 'Home galaxy', 13600, true, 'Spiral'),
('Andromeda', 'Nearest galaxy', 10000, false, 'Spiral'),
('Triangulum', 'Small galaxy', 12000, false, 'Spiral'),
('Whirlpool', 'Interacting galaxy', 4000, false, 'Spiral'),
('Sombrero', 'Bright galaxy', 13250, false, 'Elliptical'),
('Messier 87', 'Huge galaxy', 13200, false, 'Elliptical');

INSERT INTO star(name, galaxy_id, age_in_millions_of_years, temperature, is_spherical)
VALUES
('Sun', 1, 4600, 5778, true),
('Sirius', 1, 242, 9940, true),
('Alpha Centauri', 1, 5300, 5790, true),
('Betelgeuse', 1, 10, 3500, true),
('Rigel', 1, 8, 12100, true),
('Vega', 1, 455, 9602, true);

INSERT INTO planet(name, star_id, number_of_moons, distance_from_star, has_life)
VALUES
('Mercury', 1, 0, 57.9, false),
('Venus', 1, 0, 108.2, false),
('Earth', 1, 1, 149.6, true),
('Mars', 1, 2, 227.9, false),
('Jupiter', 1, 95, 778.5, false),
('Saturn', 1, 146, 1434.0, false),
('Uranus', 1, 27, 2871.0, false),
('Neptune', 1, 14, 4495.0, false),
('Proxima b', 3, 0, 7.5, false),
('Sirius b Planet', 2, 1, 100.5, false),
('Rigel Planet', 5, 3, 300.7, false),
('Vega Planet', 6, 2, 250.4, false);

INSERT INTO moon(name, planet_id, diameter_km, is_spherical, description)
VALUES
('Moon', 3, 3474, true, 'Earth moon'),
('Phobos', 4, 22, false, 'Mars moon'),
('Deimos', 4, 12, false, 'Mars moon'),
('Io', 5, 3643, true, 'Jupiter moon'),
('Europa', 5, 3121, true, 'Jupiter moon'),
('Ganymede', 5, 5268, true, 'Largest moon'),
('Callisto', 5, 4821, true, 'Jupiter moon'),
('Titan', 6, 5150, true, 'Saturn moon'),
('Enceladus', 6, 504, true, 'Saturn moon'),
('Mimas', 6, 396, true, 'Saturn moon'),
('Tethys', 6, 1062, true, 'Saturn moon'),
('Dione', 6, 1123, true, 'Saturn moon'),
('Rhea', 6, 1527, true, 'Saturn moon'),
('Iapetus', 6, 1469, true, 'Saturn moon'),
('Miranda', 7, 471, true, 'Uranus moon'),
('Ariel', 7, 1158, true, 'Uranus moon'),
('Umbriel', 7, 1169, true, 'Uranus moon'),
('Titania', 7, 1578, true, 'Uranus moon'),
('Oberon', 7, 1523, true, 'Uranus moon'),
('Triton', 8, 2706, true, 'Neptune moon');

INSERT INTO constellation(name, visible_from_earth, number_of_stars)
VALUES
('Orion', true, 7),
('Ursa Major', true, 20),
('Cassiopeia', true, 5);

\d

SELECT * FROM galaxy;
SELECT * FROM star;
SELECT * FROM planet;
SELECT * FROM moon;
SELECT * FROM constellation;|