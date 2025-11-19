-- Test data for COMP5112 Assignment 2

CREATE TABLE Employee (
    ENO INT,
    EName VARCHAR(50),
    Email VARCHAR(100),
    DOB DATE,
    Gender CHAR(1),
    Salary DECIMAL(10, 2),
    PRIMARY KEY (ENO)
);

CREATE TABLE Department (
    DNO INT,
    DName VARCHAR(50),
    Building VARCHAR(50),
    Budget DECIMAL(10, 2),
    PRIMARY KEY (DNO)
);

CREATE TABLE Work (
    ENO INT,
    DNO INT,
    Position VARCHAR(50),
    FOREIGN KEY (ENO) REFERENCES Employee(ENO),
    FOREIGN KEY (DNO) REFERENCES Department(DNO),
    PRIMARY KEY (ENO, DNO)
);