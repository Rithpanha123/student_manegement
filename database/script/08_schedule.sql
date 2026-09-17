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
