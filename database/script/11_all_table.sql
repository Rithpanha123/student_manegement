--1 Table Genders
CREATE TABLE genders(
    gender_id SERIAL PRIMARY KEY,
    gender_name varchar(6) NOT NULL,
    gender_code varchar(2)

);
--2 Table Roles
CREATE TABLE roles(
    role_id SERIAL PRIMARY KEY,
    role_name varchar(50) NOT NULL,
    role_code varchar(20),
    description text,
    is_active boolean
);

--3 Table Permission
CREATE TABLE permissions(
    permission_id SERIAL PRIMARY KEY,
    permission_name varchar(50) NOT NULL,
    permission_code varchar(50),
    mudule varchar(20),
    description text,
    is_active boolean
);

--4 Table role_permissions
CREATE TABLE role_permissions(
    rp_id SERIAL PRIMARY KEY,
    role_id INT NOT NULL,
    permission_id INT NOT NULL,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    CONSTRAINT fk_role_permission_role
        FOREIGN KEY (role_id) REFERENCES roles(role_id),
    CONSTRAINT fk_role_permission_permission
        FOREIGN KEY (permission_id) REFERENCES permissions(permission_id)
);

--5 Table Users
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password_hash TEXT NOT NULL,
    gender_id INT NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    role_id INT NOT NULL,
    is_active BOOLEAN,
    last_login TIMESTAMP,
    profile_picture TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    CONSTRAINT fk_user_gender
        Foreign Key (gender_id) REFERENCES genders(gender_id),
    CONSTRAINT fk_user_role
        Foreign Key (role_id) REFERENCES roles(role_id)
);

--6 Table audit_logs
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    action VARCHAR(255) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    ip_address VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

--7 Table system_notifications
CREATE TABLE system_notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

--8 Table user_settings
CREATE TABLE user_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    setting_key VARCHAR(100) NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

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

-- 27 Table Course
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_name VARCHAR(255) NOT NULL,
    credits INT NOT NULL, 
    major_id INT, 
    department_id INT, 
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    FOREIGN KEY (major_id) REFERENCES majors(major_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

-- 28 Table classes
CREATE TABLE classes (
    class_id SERIAL PRIMARY KEY,
    class_code VARCHAR(50) UNIQUE NOT NULL,
    class_name VARCHAR(100) NOT NULL,
    major_id INT NOT NULL,
    year_level INT NOT NULL,
    semester_id INT, 
    instructor_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (major_id) REFERENCES majors(major_id),
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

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


-- 37 Table buildings
CREATE TABLE buildings (
    building_id SERIAL PRIMARY KEY,
    building_name VARCHAR(100) NOT NULL
);

-- 38 Table rooms
CREATE TABLE rooms (
    room_id SERIAL PRIMARY KEY,
    building_id INT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    capacity INT,
    room_type VARCHAR(50),
    FOREIGN KEY (building_id) REFERENCES buildings(building_id)
);

--49 Table schedules
CREATE TABLE schedules (
    schedule_id SERIAL PRIMARY KEY,
    class_id INT NOT NULL,
    room_id INT NOT NULL,
    day_of_week VARCHAR(20) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- 40 Table exam_schedules
CREATE TABLE exam_schedules (
    exam_schedule_id SERIAL PRIMARY KEY,
    class_id INT NOT NULL,
    exam_type VARCHAR(20) NOT NULL, -- Midterm, Final
    course_id INT NOT NULL,
    exam_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

--41 exam_venues
CREATE TABLE exam_venues (
    exam_venue_id SERIAL PRIMARY KEY,
    exam_schedule_id INT NOT NULL,
    room_id INT NOT NULL,
    proctor_id INT,
    FOREIGN KEY (proctor_id) REFERENCES instructors(instructor_id),
    FOREIGN KEY (exam_schedule_id) REFERENCES exam_schedules(exam_schedule_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- 42 table exam_attendance
CREATE TABLE exam_attendance (
    exam_attendance_id SERIAL PRIMARY KEY,
    exam_schedule_id INT NOT NULL,
    student_id INT NOT NULL,
    is_present BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (exam_schedule_id) REFERENCES exam_schedules(exam_schedule_id),
    FOREIGN KEY (student_id) REFERENCES university_students(student_id)
);


-- 43 Table student_scores
CREATE TABLE student_scores (
    score_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester_id INT NOT NULL,
    attendance_score DECIMAL(5,2) DEFAULT 0.00,
    assignment_score DECIMAL(5,2) DEFAULT 0.00,
    midterm_score DECIMAL(5,2) DEFAULT 0.00,
    final_score DECIMAL(5,2) DEFAULT 0.00,
    total_score DECIMAL(5,2) DEFAULT 0.00,
    grade VARCHAR(5),
    gpa_point DECIMAL(3,2),
    remarks TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_by INT,
    FOREIGN KEY (student_id) REFERENCES university_students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
);

-- 44 table fee-types
CREATE TABLE fee_types (
    fee_type_id SERIAL PRIMARY KEY,
    fee_type_code VARCHAR(20) UNIQUE NOT NULL,
    fee_type_name VARCHAR(100) NOT NULL,
    default_amount DECIMAL(10,2) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

-- 45 Table invoice_statuses
CREATE TABLE invoice_statuses(
    status_id SERIAL PRIMARY KEY,
    status_name VARCHAR(20)
);

-- 46 Table invoices
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    invoice_number VARCHAR(50) UNIQUE NOT NULL,
    student_id INT NOT NULL,
    fee_type_id INT NOT NULL,
    semester_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) DEFAULT 0.00,
    net_amount DECIMAL(10,2) NOT NULL,
    due_date DATE,
    status_id INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    FOREIGN KEY (student_id) REFERENCES university_students(student_id),
    FOREIGN KEY (fee_type_id) REFERENCES fee_types(fee_type_id),
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id),
    FOREIGN KEY (status_id) REFERENCES invoice_statuses(status_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

-- 47 Table payment_methods
CREATE TABLE payment_methods(
    payment_method_id SERIAL PRIMARY KEY,
    payment_method_name VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
);

-- 48 Table money_types
CREATE TABLE money_types(
    money_type_id SERIAL PRIMARY KEY,
    money_type_name VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
);

-- 49 Table payments
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    receipt_number VARCHAR(50) UNIQUE NOT NULL,
    invoice_id INT NOT NULL,
    student_id INT NOT NULL,
    paid_amount DECIMAL(10,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method_id INT NOT NULL,
    money_type_id INT NOT NULL,
    bank_transaction_ref VARCHAR(100),
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id),
    FOREIGN KEY (student_id) REFERENCES university_students(student_id),
    FOREIGN KEY (payment_method_id) REFERENCES payment_methods(payment_method_id),
    FOREIGN KEY (money_type_id) REFERENCES money_types(money_type_id),
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

--50 Table payrolls_records
CREATE TABLE payroll_records (
    payroll_id SERIAL PRIMARY KEY,
    staff_id INT NULL,
    instructor_id INT NULL,
    pay_period VARCHAR(50) NOT NULL,
    basic_salary NUMERIC(10,2) NOT NULL,
    allowances NUMERIC(10,2) DEFAULT 0.00,
    deductions NUMERIC(10,2) DEFAULT 0.00,
    net_salary NUMERIC(10,2) NOT NULL,
    paid_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE CASCADE,
    CONSTRAINT chk_payroll_owner CHECK (
        (staff_id IS NOT NULL AND instructor_id IS NULL) OR 
        (staff_id IS NULL AND instructor_id IS NOT NULL)
    )
);

--51 table expenses
CREATE TABLE expenses (
    expense_id SERIAL PRIMARY KEY,
    expense_code VARCHAR(50) UNIQUE NOT NULL,
    expense_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    expense_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);


-- 52 table book_categories
CREATE TABLE book_categories (
    book_category_id SERIAL PRIMARY KEY,
    book_category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

--53 table books
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    isbn VARCHAR(50) UNIQUE,
    book_title VARCHAR(200) NOT NULL,
    author VARCHAR(100),
    publisher VARCHAR(100),
    publication_year INT,
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (category_id) REFERENCES book_categories(book_category_id)
);

--54 TABLE Book_copies
CREATE TABLE book_copies (
    copy_id SERIAL PRIMARY KEY,
    book_id INT NOT NULL,
    copy_number VARCHAR(50) UNIQUE NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

--55 Table book_loans
CREATE TABLE book_loans (
    loan_id SERIAL PRIMARY KEY,
    copy_id INT NOT NULL,
    student_id INT NOT NULL,
    loan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP NOT NULL,
    return_date TIMESTAMP,
    is_returned BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (copy_id) REFERENCES book_copies(copy_id),
    FOREIGN KEY (student_id) REFERENCES university_students(student_id)
);

-- 56 table assets
CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100) NOT NULL,
    asset_type VARCHAR(50),
    purchase_date DATE,
    purchase_price DECIMAL(10,2),
    condition VARCHAR(50)
);



