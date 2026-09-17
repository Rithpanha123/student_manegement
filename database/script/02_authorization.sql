-- --1 Table Genders
-- CREATE TABLE genders(
--     gender_id SERIAL PRIMARY KEY,
--     gender_name varchar(6) NOT NULL,
--     gender_code varchar(2)

-- );
-- --2 Table Roles
-- CREATE TABLE roles(
--     role_id SERIAL PRIMARY KEY,
--     role_name varchar(50) NOT NULL,
--     role_code varchar(20),
--     description text,
--     is_active boolean
-- );

-- --3 Table Permission
-- CREATE TABLE permissions(
--     permission_id SERIAL PRIMARY KEY,
--     permission_name varchar(50) NOT NULL,
--     permission_code varchar(50),
--     mudule varchar(20),
--     description text,
--     is_active boolean
-- );

-- --4 Table role_permissions
-- CREATE TABLE role_permissions(
--     rp_id SERIAL PRIMARY KEY,
--     role_id INT NOT NULL,
--     permission_id INT NOT NULL,
--     created_at TIMESTAMP,
--     updated_at TIMESTAMP,
--     CONSTRAINT fk_role_permission_role
--         FOREIGN KEY (role_id) REFERENCES roles(role_id),
--     CONSTRAINT fk_role_permission_permission
--         FOREIGN KEY (permission_id) REFERENCES permissions(permission_id)
-- );

-- --5 Table Users
-- CREATE TABLE users (
--     user_id SERIAL PRIMARY KEY,
--     username VARCHAR(100) NOT NULL,
--     password_hash TEXT NOT NULL,
--     gender_id INT NOT NULL,
--     email VARCHAR(255) NOT NULL UNIQUE,
--     role_id INT NOT NULL,
--     is_active BOOLEAN,
--     last_login TIMESTAMP,
--     profile_picture TEXT,
--     created_at TIMESTAMP,
--     updated_at TIMESTAMP,
--     CONSTRAINT fk_user_gender
--         Foreign Key (gender_id) REFERENCES genders(gender_id),
--     CONSTRAINT fk_user_role
--         Foreign Key (role_id) REFERENCES roles(role_id)
-- );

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