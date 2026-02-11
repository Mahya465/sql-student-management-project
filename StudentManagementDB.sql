-- =====================================================================
-- پروژه: سیستم مدیریت دانشجویان 
--  نمایش مهارت کار با اس کیو ال برای موقعیت پشتیبانی 
-- محیا نصیرزاده
-- =====================================================================

CREATE DATABASE StudentManagementDB;


USE StudentManagementDB;

CREATE TABLE Students (
	Student_id INT PRIMARY KEY IDENTITY (100,1),
	Firstname NVARCHAR(50)NOT NULL ,
	Lastname NVARCHAR(50) NOT NULL,
	Student_Number  NVARCHAR(12) UNIQUE,
	Major  NVARCHAR(100),
	Age INT CHECK(Age >= 18 AND Age <= 40),
	Grade DECIMAL(4,2) CHECK(Grade >= 0 AND Grade <= 20),
	IsActive BIT DEFAULT 1,
	InsertDate DATETIME DEFAULT GETDATE(),
	Updated DATETIME NULL
)

INSERT INTO Students (Firstname,Lastname,Student_Number,Major,Age,Grade,IsActive)
VALUES (N'Ali',N'Ahmadi',N'99345678',N'ComputerEngineering',22,16.30,1),
(N'Mona',N'Karimi',N'99412345',N'ElectricalEngineering',20,15.20,1),
(N'Nima',N'Yavari',N'99298765',N'AppliedMathematics',19,13,0),
(N'Asena',N'Mahdavi',N'99567890',N'ComputerEngineering',24,19.75,1),
(N'Mohammad',N'Mohammadi',N'99123456',N'IndustrialEngineering',21,17.45,1)



SELECT Student_Number , Firstname +N' '+ Lastname AS 'FullName',
Major ,Grade FROM Students
WHERE IsActive = 1
ORDER BY Grade DESC 



SELECT Major , COUNT(*)AS'Count', ROUND(AVG(Grade),2) AS 'Avg'
FROM Students
WHERE IsActive = 1
GROUP BY Major