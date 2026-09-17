--9 Table Cities
CREATE TABLE cities (
    city_id SERIAL PRIMARY KEY,
    city_name VARCHAR (50) NOT NULL
);

--10 Table districts
CREATE TABLE districts(
    district_id serial PRIMARY KEY,
    district_name VARCHAR(50) NOT NULL,
    city_id INT NOT NULL,
    CONSTRAINT fk_district_city
        Foreign Key (city_id) REFERENCES cities(city_id)
);

--11 Table Commune 
CREATE TABLE communes(
    commune_id SERIAL PRIMARY KEY,
    commune_name VARCHAR (50) NOT NULL,
    district_id INT NOT NULL,
    CONSTRAINT fk_commune_district
        Foreign Key (district_id) REFERENCES districts(district_id)
);

--12 Table Villages
CREATE TABLE villages(
    village_id SERIAL PRIMARY KEY,
    village_name VARCHAR(50) NOT NULL,
    commune_id INT NOT NULL,
    CONSTRAINT fk_village_commune
        Foreign Key (commune_id) REFERENCES communes(commune_id)
);