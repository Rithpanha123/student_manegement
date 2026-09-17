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
