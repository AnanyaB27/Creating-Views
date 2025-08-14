CREATE TABLE Departments (
    DeptID INTEGER PRIMARY KEY,
    DeptName TEXT
);

CREATE TABLE Employees (
    EmpID INTEGER PRIMARY KEY,
    Name TEXT,
    Salary INTEGER,
    DeptID INTEGER,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Departments VALUES
    (1, 'HR'),
    (2, 'Engineering'),
    (3, 'Sales');

INSERT INTO Employees VALUES
    (1, 'Alice', 60000, 1),
    (2, 'Bob', 50000, 2),
    (3, 'Charlie', 70000, 1),
    (4, 'David', 65000, 3),
    (5, 'Eve', 55000, 2);

CREATE VIEW HighSalaryEmployees AS
SELECT e.Name, e.Salary, d.DeptName
FROM Employees e
JOIN Departments d ON e.DeptID = d.DeptID
WHERE e.Salary > 60000;
SELECT * FROM HighSalaryEmployees;

CREATE VIEW EmployeeListPublic AS
SELECT Name, DeptName
FROM Employees
JOIN Departments ON Employees.DeptID = Departments.DeptID;
SELECT DeptName FROM HighSalaryEmployees WHERE Name = 'Charlie';

