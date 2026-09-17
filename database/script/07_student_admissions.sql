--29 Table applications
CREATE TABLE applications (
    application_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender_id INT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    email VARCHAR(50),
    applied_major_id INT,
    applied_department_id INT,
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending', -- Pending, Accepted, Rejected
    foreign key (gender_id) references genders(gender_id),
    foreign key (applied_major_id) references majors(major_id),
    foreign key (applied_department_id) references departments(department_id)
);

--30 Table admission_exams
CREATE TABLE admission_exams (
    exam_id SERIAL PRIMARY KEY,
    application_id INT NOT NULL,
    exam_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score DECIMAL(5,2),
    result VARCHAR(20) DEFAULT 'Pending', -- Pending, Passed, Failed
    foreign key (application_id) references applications(application_id)
);

--31 Table Student_status
CREATE TABLE student_statuses(
    status_id SERIAL PRIMARY KEY,
    status_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN
);

--32 Table University_students
CREATE TABLE university_students (
    student_id SERIAL PRIMARY KEY,
    student_code varchar(20) UNIQUE,
    s_name_kh varchar(255) NOT NULL,
    s_name_en varchar(100) NOT NULL,
    gender_id INT NOT NULL,
    date_of_birth DATE NOT NULL,
    nationality_id int,
    religion_id int,
    home_number varchar(10),
    home_street varchar(20),
    home_village_id INT,
    home_commune_id INT,
    home_district_id INT,
    home_city_id INT,
    phone_number varchar(20),
    email varchar(50) UNIQUE,
    faculty_id INT NOT NULL,
    department_id INT NOT NULL,
    major_id INT NOT NULL,
    admission_year INT,
    study_shift_id INT NOT NULL,
    academic_year varchar(10),
    scholarship_id INT,
    degree_id INT,
    generation INT,
    current_home_number varchar(10),
    current_street varchar(20),
    current_village_id INT,
    current_commune_id INT,
    current_district_id INT,
    current_city_id INT,
    dad_name varchar(100),
    dad_phone varchar(20),
    mom_name varchar(100),
    mom_phone varchar(20),
    enrollment_date date,
    status_id INT,
    photo text,
    created_at TIMESTAMP,
    created_by INT,
    updated_at timestamp,
    updated_by INT,
    FOREIGN KEY (gender_id) REFERENCES genders(gender_id),
    FOREIGN KEY (nationality_id) REFERENCES nationalities(nationality_id),
    FOREIGN KEY (religion_id) REFERENCES religions(religion_id),
    FOREIGN KEY (home_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (home_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (home_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (home_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (faculty_id) REFERENCES faculties(faculty_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (major_id) REFERENCES majors(major_id),
    FOREIGN KEY (study_shift_id) REFERENCES study_shifts(shift_id),
    FOREIGN KEY (scholarship_id) REFERENCES scholarships(scholarship_id),
    FOREIGN KEY (degree_id) REFERENCES degrees(degree_id),
    FOREIGN KEY (current_village_id) REFERENCES villages(village_id),
    FOREIGN KEY (current_commune_id) REFERENCES communes(commune_id),
    FOREIGN KEY (current_district_id) REFERENCES districts(district_id),
    FOREIGN KEY (current_city_id) REFERENCES cities(city_id),
    FOREIGN KEY (status_id) REFERENCES student_statuses(status_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id),
    FOREIGN KEY (updated_by) REFERENCES users(user_id)
);

-- 33 Table enrollments
CREATE TABLE student_courses (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    class_id INT,
    semester_id INT,
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Enrolled', -- Enrolled, Dropped, Passed, Failed
    FOREIGN KEY (student_id) REFERENCES university_students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
);

--34 Table Transfer_credits
CREATE TABLE transfer_credits (
    transfer_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    source_institution VARCHAR(255) NOT NULL,
    external_course_name VARCHAR(50) NOT NULL,
    external_credits INT NOT NULL,
    mapped_course_id INT NOT NULL,
    grade varchar(10),
    foreign key (student_id) references university_students(student_id),
    foreign key (mapped_course_id) references courses(course_id)
);

-- 35 Table student_documents
CREATE TABLE student_documents (
    document_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    document_type VARCHAR(50) NOT NULL, -- e.g., Transcript, ID Card, Passport
    document_path TEXT NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES university_students(student_id)
);

-- 36 Table student_attendance
CREATE TABLE student_attendance (
    attendance_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    class_id INT NOT NULL,
    semester_id INT NOT NULL,
    attendance_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Present', -- Present, Absent, Late
    FOREIGN KEY (student_id) REFERENCES university_students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
);


