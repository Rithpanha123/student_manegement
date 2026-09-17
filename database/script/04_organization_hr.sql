--13 Table Faculties
CREATE TABLE faculties(
    faculty_id serial PRIMARY KEY,
    faculty_code VARCHAR(20) NOT NULL UNIQUE,
    faculty_name_kh VARCHAR(100) NOT NULL,
    faculty_name_en VARCHAR(100) NOT NULL,
    dean_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(50),
    description TEXT,
    is_active BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_at TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

--14 Table Departments
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    department_name_kh VARCHAR(255) NOT NULL,
    department_name_en VARCHAR(100) NOT NULL,
    faculty_id INT NOT NULL,
    description TEXT,
    is_active BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_at TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

--15 Table degree_levels
CREATE TABLE degrees(
    degree_id SERIAL PRIMARY KEY,
    degree_name_kh VARCHAR(100),
    degree_name_en VARCHAR(50)
);

--16 Table Majors
CREATE TABLE majors(
    major_id SERIAL PRIMARY KEY,
    major_code VARCHAR(20) NOT NULL UNIQUE,
    major_name_kh VARCHAR(100) NOT NULL,
    major_name_en VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    faculty_id INT NOT NULL,
    degree_id INT NOT NULL,
    total_credits INT,
    description TEXT,
    is_active BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    updated_at TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id),
    Foreign Key (degree_id) REFERENCES degrees(degree_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

--17 Table study_shift
CREATE TABLE study_shifts(
    shift_id SERIAL PRIMARY KEY,
    shift_name VARCHAR(20) NOT NULL,
    start_time TIME,
    end_time TIME,
    is_active BOOLEAN
);

--18 Table Scholarships
CREATE TABLE scholarships (
    scholarship_id SERIAL PRIMARY KEY,
    scholarship_code VARCHAR(20) UNIQUE NOT NULL,
    scholarship_name_kh VARCHAR(255) NOT NULL,
    scholarship_name_en VARCHAR(100) NOT NULL,
    provider_name VARCHAR(255),
    coverage_percentage DECIMAL(5,2),
    description TEXT,
    is_active BOOLEAN
);

--19 Table semesters
CREATE TABLE semesters (
    semester_id SERIAL PRIMARY KEY,
    academic_year VARCHAR(20) NOT NULL, 
    semester_number INT NOT NULL,       
    semester_name VARCHAR(100) NOT NULL, 
    start_date DATE,                    
    end_date DATE,                      
    is_current BOOLEAN DEFAULT FALSE,   
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


