-- CSC584 Individual Assignment 2
-- Database: StudentProfilesDB
-- Apache Derby / Java DB

CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100),
    programme VARCHAR(100),
    email VARCHAR(100),
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);
