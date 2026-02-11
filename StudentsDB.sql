CREATE DATABASE StudentsDB;

USE StudentsDB;
GO

CREATE TABLE Students (
	Student_id INT PRIMARY KEY IDENTITY (1,1),
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	Age INT CHECK(Age >=18 AND Age <= 50),
	Grade DECIMAL (4,2) CHECK (Grade>=0 AND Grade <= 20),
	InsertDate DATETIME DEFAULT GETDATE()

)
GO



INSERT INTO Students (FirstName,LastName,Age,Grade) VALUES 
(N'Ali',N'Rezaei',21,17.6),
(N'Maryam',N'Ahmadi',26,19),
(N'Hossein',N'Karimi',20,14.25)
GO


SELECT * FROM Students
GO
