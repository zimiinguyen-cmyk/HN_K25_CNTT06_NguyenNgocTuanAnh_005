CREATE DATABASE hackathon_;
USE hackathon_;

CREATE TABLE Department(
    dept_id VARCHAR(5) PRIMARY KEY NOT NULL,
    dept_name VARCHAR(100)  NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    manager_name VARCHAR(50) NOT NULL
);

CREATE TABLE Employee(
	emp_id VARCHAR(5) PRIMARY KEY NOT NULL,
    emp_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    dept_id VARCHAR(5) NOT NULL,
    FOREIGN KEY(dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Project(
    project_id VARCHAR(5) PRIMARY KEY NOT NULL,
    project_name VARCHAR(20) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    budget DECIMAL(10,2) NOT NULL
);

CREATE TABLE Assignment(
	assignment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    emp_id VARCHAR(5) NOT NULL,
    project_id VARCHAR(5) NOT NULL,
    role VARCHAR(20) NOT NULL,
    hours_worked INT NOT NULL,
    FOREIGN KEY(emp_id) REFERENCES Employee(emp_id),
    FOREIGN KEY(project_id) REFERENCES Project(project_id)
);

INSERT INTO Department(dept_id, dept_name, location, manager_name)
VALUES('D01', 'IT', 'Floor 5', 'Nguyen Van An'),
      ('D02', 'HR', 'Floor 2', 'Tran Thi Binh'),
      ('D03', 'Sales', 'Floor 1', 'Le Van Cuong'),
      ('D04', 'Marketing', 'Floor 3', 'Pham Thi Duong'),
      ('D05', 'Finance', 'Floor 4', 'Hoang Van Tu');
      
INSERT INTO Employee(emp_id, emp_name, dob, email, phone, dept_id)
VALUES('E001', 'Nguyen Van Tuan', '1990-01-01', 'tuan@mail.com', 0901234567, 'D01'),
      ('E002', 'Tran Thi Lan', '1995-05-05', 'lan@mail.com', 0902345678, 'D02'),
      ('E003', 'Le Minh Khoi', '1992-10-10', 'khoi@mail.com', 0903456789, 'D01'),
      ('E004', 'Pham Hoang Nam', '1998-12-12', 'nam@mail.com', 0904567890, 'D03'),
      ('E005', 'Vu Minh Ha', '1996-07-07', 'ha@mail.com', 0905678901, 'D01');
      
INSERT INTO Project(project_id, project_name, start_date, end_date, budget)
VALUES('P001', 'Website Redesign', '2025-01-01', '2025-06-01', '50000.00'),
      ('P002', 'Mobile App Dev', '2025-02-01', '2025-08-01', '80000.00'),
      ('P003', 'HR System', '2025-03-01', '2025-09-01', '30000.00'),
      ('P004', 'Marketing Campaign', '2025-04-01', '2025-05-01', '10000.00'),
      ('P005', 'AI Research', '2025-05-01', '2025-12-31', '100000.00');
      
INSERT INTO Assignment(assignment_id, emp_id, project_id, ass_role, hours_worked)
VALUES(1, 'E001', 'P001', 'Developer', 150),
      (2, 'E003', 'P001', 'Tester', 100),
      (3, 'E001', 'P002', 'Tech Lead', 200),
      (4, 'E005', 'P005', 'Data Scientist', 180),
      (5, 'E004', 'P004', 'Content Creator', 50);
      
UPDATE Department
SET location = 'Floor 10'
WHERE dept_id = 'D01';

UPDATE Project
SET budget = '100000.00 + (100000.00*10%)'
WHERE project_id = 'P005';

UPDATE Project
SET end_date = '2025-11-30'
WHERE project_id = 'P005';


DELETE FROM Assignment
WHERE hours_worked = 0 OR ass_role = 'Intern';

SELECT emp_id, emp_name, email
FROM Employee
WHERE dept_id = 'D01';

SELECT project_name, start_date, budget
FROM Project
WHERE project_name = 'HR System';

SELECT project_id, project_name, budget
FROM Project
WHERE budget
LIMIT 7 OFFSET 0;

SELECT emp_id, emp_name, dob, email, phone, dept_id
FROM Employee
WHERE dab
LIMIT 3;

SELECT project_id, project_name
FROM Project
WHERE project_id
LIMIT 3 OFFSET 1;

SELECT assignment_id, emp_name , project_name, ass_role
FROM Assignment
WHERE hours_worked > 100;