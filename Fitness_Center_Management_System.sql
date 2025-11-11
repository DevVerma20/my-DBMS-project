-- FITNESS CENTER MANAGEMENT SYSTEM

CREATE DATABASE IF NOT EXISTS project;
USE project;

DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Workout;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Trainer;

CREATE TABLE Trainer (
    T_ID INT PRIMARY KEY,
    T_Name VARCHAR(40),
    T_Speciality VARCHAR(70),
    T_Phone VARCHAR(15)
);

CREATE TABLE Members (
    M_ID INT PRIMARY KEY,
    M_Name VARCHAR(40),
    M_Age INT,
    M_Sex CHAR(1),
    M_Phone VARCHAR(15),
    M_Address VARCHAR(100),
    M_JoinDate DATE,
    M_Trainer BOOLEAN,
    T_ID INT,
    FOREIGN KEY (T_ID) REFERENCES Trainer(T_ID)
);

CREATE TABLE Workout (
    W_ID INT PRIMARY KEY,
    M_ID INT,
    T_ID INT,
    W_Type VARCHAR(50),
    W_Date DATE,
    W_StartTime TIME,
    W_EndTime TIME,
    FOREIGN KEY (M_ID) REFERENCES Members(M_ID),
    FOREIGN KEY (T_ID) REFERENCES Trainer(T_ID)
);

CREATE TABLE Attendance (
    A_ID INT PRIMARY KEY,
    M_ID INT,
    A_Date DATE,
    Check_In TIME,
    Check_Out TIME,
    FOREIGN KEY (M_ID) REFERENCES Members(M_ID)
);

INSERT INTO Trainer VALUES
(101, 'Ravi Kumar', 'Strength Training', '9876543210'),
(102, 'Simran Kaur', 'Yoga & Flexibility', '9812345678'),
(103, 'Arjun Mehta', 'Cardio & Weight Loss', '9823456789'),
(104, 'Pooja Sharma', 'CrossFit', '9834567890'),
(105, 'Vikas Patel', 'Endurance & HIIT', '9845678901'),
(106, 'Karan Singh', 'Bodybuilding', '9856789012'),
(107, 'Neha Verma', 'Aerobics', '9867890123'),
(108, 'Rahul Joshi', 'Functional Training', '9878901234'),
(109, 'Priya Nair', 'Zumba', '9889012345'),
(110, 'Ankit Raj', 'Core Strength', '9890123456');

INSERT INTO Members VALUES
(1, 'Amit Sharma', 25, 'M', '9001112233', 'Chandigarh', '2024-07-01', TRUE, 101),
(2, 'Neha Gupta', 22, 'F', '9001112234', 'Kharar', '2024-08-15', TRUE, 102),
(3, 'Rohan Verma', 27, 'M', '9001112235', 'Mohali', '2024-09-01', TRUE, 103),
(4, 'Simran Gill', 24, 'F', '9001112236', 'Ludhiana', '2024-09-10', TRUE, 104),
(5, 'Vivek Patel', 29, 'M', '9001112237', 'Panchkula', '2024-09-25', TRUE, 105),
(6, 'Meena Sharma', 26, 'F', '9001112238', 'Zirakpur', '2024-10-05', TRUE, 106),
(7, 'Kunal Joshi', 30, 'M', '9001112239', 'Chandigarh', '2024-10-10', TRUE, 107),
(8, 'Priya Singh', 21, 'F', '9001112240', 'Kharar', '2024-10-12', TRUE, 108),
(9, 'Manish Chauhan', 28, 'M', '9001112241', 'Mohali', '2024-10-13', TRUE, 109),
(10, 'Anjali Verma', 23, 'F', '9001112242', 'Chandigarh', '2024-10-14', TRUE, 110);

INSERT INTO Workout VALUES
(1, 1, 101, 'Weight Training', '2024-10-20', '06:00:00', '07:00:00'),
(2, 2, 102, 'Yoga', '2024-10-20', '07:00:00', '08:00:00'),
(3, 3, 103, 'Cardio', '2024-10-20', '06:30:00', '07:30:00'),
(4, 4, 104, 'CrossFit', '2024-10-21', '08:00:00', '09:00:00'),
(5, 5, 105, 'HIIT', '2024-10-21', '06:00:00', '07:00:00'),
(6, 6, 106, 'Bodybuilding', '2024-10-22', '07:30:00', '08:30:00'),
(7, 7, 107, 'Aerobics', '2024-10-22', '07:00:00', '08:00:00'),
(8, 8, 108, 'Functional Training', '2024-10-22', '08:00:00', '09:00:00'),
(9, 9, 109, 'Zumba', '2024-10-23', '07:00:00', '08:00:00'),
(10, 10, 110, 'Core Strength', '2024-10-23', '06:00:00', '07:00:00');

INSERT INTO Attendance VALUES
(1, 1, '2024-10-20', '05:50:00', '07:10:00'),
(2, 2, '2024-10-20', '06:50:00', '08:05:00'),
(3, 3, '2024-10-20', '06:20:00', '07:40:00'),
(4, 4, '2024-10-21', '07:55:00', '09:05:00'),
(5, 5, '2024-10-21', '05:55:00', '07:10:00');

-- Queries
SELECT M.M_ID, M.M_Name, M.M_Age, M.M_Trainer, T.T_Name AS Trainer_Name, T.T_Speciality
FROM Members M LEFT JOIN Trainer T ON M.T_ID = T.T_ID ORDER BY M.M_Name;

SELECT W.W_ID, M.M_Name AS Member_Name, T.T_Name AS Trainer_Name, W.W_Type, W.W_Date, W.W_StartTime, W.W_EndTime
FROM Workout W JOIN Members M ON W.M_ID = M.M_ID JOIN Trainer T ON W.T_ID = T.T_ID ORDER BY W.W_Date, W.W_StartTime;

SELECT T.T_Name AS Trainer_Name, COUNT(M.M_ID) AS Total_Members_Assigned
FROM Trainer T LEFT JOIN Members M ON T.T_ID = M.T_ID GROUP BY T.T_Name ORDER BY Total_Members_Assigned DESC;

SELECT A.A_ID, M.M_Name, A.A_Date, A.Check_In, A.Check_Out
FROM Attendance A JOIN Members M ON A.M_ID = M.M_ID WHERE A.A_Date = '2024-10-23' ORDER BY A.Check_In;

SELECT M.M_Name, T.T_Name AS Trainer_Name, W.W_Type, W.W_Date, W.W_StartTime, W.W_EndTime
FROM Members M JOIN Trainer T ON M.T_ID = T.T_ID JOIN Workout W ON M.M_ID = W.M_ID WHERE M.M_Trainer = TRUE ORDER BY W.W_Date;
