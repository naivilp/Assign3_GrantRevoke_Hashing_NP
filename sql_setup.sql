/* ============================================= */
/* Assign3_GrantRevoke_Hashing_NP - SQL Setup    */
/* Database: MySQL 8.0                           */
/* Root credentials: root / Edgeis10             */
/* ============================================= */

/* 1. Create the schema */
CREATE SCHEMA IF NOT EXISTS assign3_np;

/* 2. Use the schema */
USE assign3_np;

/* 3. Create the registration table */
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    mobile_number VARCHAR(15),
    email VARCHAR(100)
);

/* 4. Verify table was created */
SELECT * FROM users;

/* ============================================= */
/* Grant / Revoke Section                        */
/* Create project-specific user: nets1038_w2026_NP */
/* ============================================= */

/* 5. Create the user */
CREATE USER IF NOT EXISTS 'nets1038_w2026_NP'@'localhost' IDENTIFIED BY 'class123';
/* class123 is the password */

/* 6. Show current grants for the user */
SHOW GRANTS FOR 'nets1038_w2026_NP'@'localhost';

/* 7. Grant SELECT and INSERT only on the users table (not *) */
GRANT SELECT, INSERT ON assign3_np.users TO 'nets1038_w2026_NP'@'localhost';

/* 8. Make changes final */
FLUSH PRIVILEGES;

/* 9. Verify grants */
SHOW GRANTS FOR 'nets1038_w2026_NP'@'localhost';

/* ============================================= */
/* Example: Revoke INSERT from the user          */
/* ============================================= */

-- REVOKE INSERT ON assign3_np.users FROM 'nets1038_w2026_NP'@'localhost';
-- FLUSH PRIVILEGES;
-- SHOW GRANTS FOR 'nets1038_w2026_NP'@'localhost';
