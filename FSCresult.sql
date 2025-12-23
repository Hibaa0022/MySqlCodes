CREATE DATABASE FSCRESULTS;
USE FSCRESULTS;
CREATE TABLE MARKS (
    SubjectName VARCHAR(50),
    MarksObtained INT
);
INSERT INTO MARKS (SubjectName, MarksObtained) VALUES
('Physics', 85),
('Chemistry', 78),
('Biology', 92);

SELECT * FROM MARKS;
SELECT
SUM(MARKSOBTAINED),
AVG(MarksObtained),
MAX(MarksObtained),
MIN(MarksObtained),
(SUM(MarksObtained) / (3 * 100.0)) * 100
FROM MARKS;


SELECT
    SUM(MarksObtained) AS TotalMarks,
    SUM(MarksObtained) * 1.1 AS IncreasedBy10
FROM MARKS;

SELECT
    SUM(MarksObtained) AS TotalMarks,
    ROUND(SUM(MarksObtained) * 1.1) AS IncreasedBy10Rounded
FROM MARKS;