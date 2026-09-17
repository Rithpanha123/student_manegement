-- 20 Table Nationalities
CREATE TABLE nationalities(
    nationality_id SERIAL primary key,
    nationality_name varchar(20)
);

-- 21 Table Religions
CREATE TABLE religions(
    religion_id SERIAL primary key,
    religion_name varchar(20)
);

--22 Table Positions
CREATE TABLE positions(
    position_id SERIAL Primary key,
    position_name varchar(50),
    is_active boolean default TRUE
);

-- 23 Table Staff
CREATE TABLE staff(
    staff_id SERIAL PRIMARY KEY,
    staff_code VARCHAR(20) UNIQUE NOT NULL,
    staff_name_kh VARCHAR(255) NOT NULL,
    staff_name_en VARCHAR(100) NOT NULL,
    gender_id INT,
    date_of_birth DATE,
    nationality_id int,
    degree_id INT,
    id_card_number varchar(20) not null,
    ntfs_number varchar(20),
    phone_number VARCHAR(20) UNIQUE,
    email VARCHAR(50) UNIQUE,
    position_id INT,
    salary varchar(10),
    hire_date DATE,
    end_date DATE,
    home_number varchar(10),
    home_street varchar(20),
    home_village_id INT,
    home_commune_id INT,
    home_district_id INT,
    home_city_id INT,
    current_home_number varchar(10),
    current_street varchar(20),
    current_village_id INT,
    current_commune_id INT,
    current_district_id INT,
    current_city_id INT,
    photo TEXT,
    is_active boolean DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_at TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (gender_id) REFERENCES genders(gender_id),
    FOREIGN KEY (degree_id) REFERENCES degrees(degree_id),
    FOREIGN KEY (nationality_id) REFERENCES nationalities(nationality_id),
    FOREIGN KEY (position_id) REFERENCES positions(position_id),
    FOREIGN KEY (home_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (home_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (home_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (home_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (current_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (current_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (current_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (current_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

--24 Table Instructors
CREATE TABLE instructors (
    instructor_id SERIAL PRIMARY KEY,
    instructor_code VARCHAR(20) UNIQUE NOT NULL,
    s_name_kh VARCHAR(255) NOT NULL,
    s_name_en VARCHAR(100) NOT NULL,
    gender_id INT,
    nationality_id int,
    date_of_birth DATE,
    degree_id INT,  
    id_card_number varchar(20) not null,
    ntfs_number varchar(20),
    phone_number VARCHAR(20) UNIQUE,
    email VARCHAR(50) UNIQUE,
    specialization VARCHAR(255),
    faculty_id INT,
    department_id INT,
    hire_date DATE,
    hour_fee decimal(10,2),
    home_number varchar(10),
    home_street varchar(20),
    home_village_id INT,
    home_commune_id INT,
    home_district_id INT,
    home_city_id INT,
    current_home_number varchar(10),
    current_street varchar(20),
    current_village_id INT,
    current_commune_id INT,
    current_district_id INT,
    current_city_id INT,
    photo TEXT,
    is_active boolean default TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_at TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (gender_id) REFERENCES genders(gender_id),
    FOREIGN KEY (nationality_id) REFERENCES nationalities(nationality_id),
    FOREIGN KEY (degree_id) REFERENCES degrees(degree_id),
    FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (home_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (home_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (home_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (home_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (current_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (current_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (current_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (current_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

--25 Table Contracts
CREATE TABLE contracts (
    contract_id SERIAL PRIMARY KEY,
    contract_number VARCHAR(50) UNIQUE NOT NULL,
    staff_id INT NULL,
    instructor_id INT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    contract_status VARCHAR(20) DEFAULT 'Active',
    CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE,
    
    CONSTRAINT chk_contract_owner CHECK (
        (staff_id IS NOT NULL AND instructor_id IS NULL) OR 
        (staff_id IS NULL AND instructor_id IS NOT NULL)
    )
);

--26 Table attendance
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    staff_id INT NULL,
    instructor_id INT NULL,
    work_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL, -- Present, Absent, Late
    check_in_time TIMESTAMP,
    check_out_time TIMESTAMP,

    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE
);

-- -- 27 Table payroll_records
-- CREATE TABLE payroll_records (
--     payroll_id SERIAL PRIMARY KEY,
--     staff_id INT NULL,
--     instructor_id INT NULL,
--     pay_period VARCHAR(50) NOT NULL,
--     basic_salary NUMERIC(10,2) NOT NULL,
--     allowances NUMERIC(10,2) DEFAULT 0.00,
--     deductions NUMERIC(10,2) DEFAULT 0.00,
--     net_salary NUMERIC(10,2) NOT NULL,
--     paid_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE,
--     FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE,
--     CONSTRAINT chk_payroll_owner CHECK (
--         (staff_id IS NOT NULL AND instructor_id IS NULL) OR 
--         (staff_id IS NULL AND instructor_id IS NOT NULL)
--     )
-- );

