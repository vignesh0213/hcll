USE assessment_3;
SHOW DATABASES;
USE assessment_3;
CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);
SHOW TABLES;
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    City VARCHAR(50),

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);
DESCRIBE Employee;
SHOW TABLES;
USE assessment_3;

CREATE TABLE Project (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT,
    Budget DECIMAL(12,2),

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);
SHOW TABLES;
INSERT INTO Department
(Department_ID, Department_Name)
VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'EEE'),
(104, 'IT');

SELECT * FROM Department;

INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
(1, 'Ravi', 101, 45000, 'Vijayawada'),
(2, 'Priya', 102, 55000, 'Hyderabad'),
(3, 'Kiran', 101, 60000, 'Guntur'),
(4, 'Sita', 103, 40000, 'Vijayawada'),
(5, 'Arjun', NULL, 35000, 'Chennai'),
(6, 'Meena', 104, 65000, 'Hyderabad');

INSERT INTO Project
(Project_ID, Project_Name, Department_ID, Budget)
VALUES
(201, 'Automation', 101, 500000),
(202, 'AI Project', 102, 800000),
(203, 'Cloud Migration', 104, 600000),
(204, 'Security Testing', 101, 400000);

SELECT * FROM Department;

SELECT * FROM Employee;

SELECT * FROM Project;


INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
(7, 'Anil', 101, 48000, 'Hyderabad');

SELECT * FROM Employee;

UPDATE Employee
SET Salary = 50000
WHERE Employee_Name = 'Ravi';

SELECT * FROM Employee
WHERE Employee_Name = 'Ravi';

DELETE FROM Employee
WHERE Employee_ID = 7;

SELECT * FROM Employee;

SELECT *
FROM Employee
WHERE Salary > 45000;

SELECT *
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada');

SELECT *
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;

SELECT *
FROM Employee
WHERE Employee_Name LIKE 'P%';

SELECT *
FROM Employee
WHERE Employee_Name LIKE '%a%';

SELECT *
FROM Employee
WHERE Department_ID IS NULL;

SELECT
    Employee.Employee_Name,
    Department.Department_Name
FROM Employee
INNER JOIN Department
ON Employee.Department_ID = Department.Department_ID;

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_Name
FROM Employee e
LEFT JOIN Department d
ON e.Department_ID = d.Department_ID;

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Department_ID = d.Department_ID;

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
LEFT JOIN Department d
ON e.Department_ID = d.Department_ID

UNION

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Department_ID = d.Department_ID;

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT
    d.Department_Name,
    AVG(e.Salary) AS Average_Salary
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;

SELECT
    MAX(Salary) AS Maximum_Salary,
    MIN(Salary) AS Minimum_Salary
FROM Employee;

SELECT
    d.Department_Name,
    SUM(e.Salary) AS Total_Salary
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

SELECT
    d.Department_Name,
    COUNT(
        CASE
            WHEN e.Salary > 50000 THEN e.Employee_ID
        END
    ) AS High_Salary_Employees
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

CREATE VIEW HighSalaryEmployees AS
SELECT *
FROM Employee
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

CREATE INDEX idx_employee_city
ON Employee(City);

SELECT *
FROM Employee
WHERE City = 'Hyderabad';

EXPLAIN
SELECT *
FROM Employee
WHERE City = 'Hyderabad';

CREATE TABLE Employee_Constraints (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Department_ID INT,

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);

INSERT INTO Employee_Constraints
VALUES (1, 'Rahul', 'rahul@gmail.com', 45000, 101);

INSERT INTO Employee_Constraints
VALUES (2, 'Arun', 'arun@gmail.com', -5000, 101);

CREATE TABLE Employee_Cascade (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Department_ID INT,

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    ON DELETE CASCADE
);

INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
(8, 'Suresh', 999, 45000, 'Hyderabad');

CREATE TABLE Account (
    Account_ID INT PRIMARY KEY,
    Account_Name VARCHAR(50),
    Balance DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

INSERT INTO Account
(Account_ID, Account_Name, Balance)
VALUES
(1, 'Account A', 10000),
(2, 'Account B', 5000);

SELECT * FROM Account;

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000
WHERE Account_ID = 1;

UPDATE Account
SET Balance = Balance + 5000
WHERE Account_ID = 2;

COMMIT;

SELECT * FROM Account;

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 1000
WHERE Account_ID = 1;

UPDATE Account
SET Balance = Balance + 1000
WHERE Account_ID = 2;

ROLLBACK;

SELECT * FROM Account;

SELECT
    Employee_Name,
    Salary
FROM Employee
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employee
);

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count,
    AVG(e.Salary) AS Average_Salary,
    MAX(e.Salary) AS Maximum_Salary
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY
    d.Department_ID,
    d.Department_Name;