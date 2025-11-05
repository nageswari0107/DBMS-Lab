use ub;
CREATE TABLE univ_denorm (
StudentID INTEGER, studentName TEXT, Major TEXT,
CourseID TEXT, CourseName TEXT, Credits INTEGER,
EnrollmentDate TEXT,
InstructorID INTEGER, InstructorName TEXT, Phone TEXT
);
select * from univ_denorm;
INSERT INTO univ_denorm VALUES
(1, 'Alice Smith', 'Computer Science', 'C101', 'Intro to CS', 3, '2025-09-01', 10, 'Dr.Adams','555-0100'),
(1, 'Alice Smith', 'Computer Science', 'C101', 'Intro to CS', 3, '2025-09-01', 10, 'Dr.Baker','555-0111'),
(2, 'Bob Jones', 'Mathematics', 'C101', 'Intro to CS', 3, '2025-09-03', 10, 'Dr.Adams','555-0100'),
(2, 'Bob Jones', 'Mathematics', 'C101', 'Intro to CS', 3, '2025-09-03', 11, 'Dr.Adams','555-0111'),
(1, 'Alice Smith', 'Computer Science', 'C102', 'Calculus I', 4, '2025-09-02', 10, 'Dr.Baker','555-0111'),
(3, 'Carol Lee', 'physics', 'C103', 'Physics I', 4, '2025-09-04', 12, 'Dr.Clark','555-0122'),
(3, 'Carol Lee', 'physics', 'C104', 'Modern Physics', 3, '2025-09-05', 13, 'Dr.Daniels','555-0122'),
(4, 'David Kim', 'Electrical Engineering', 'C105', 'Circuits I', 4, '2025-09-06', 14, 'Dr. Evans', '555-0144'),
(4, 'David Kim', 'Electrical Engineering', 'C106', 'Signals and Systems', 3, '2025-09-07', 15, 'Dr. Foster', '555-0155'),
(2, 'Bob Jones', 'Mathematics', 'C107', 'Linear Algebra', 3, '2025-09-03', 16, 'Dr. Green', '555-0166'),
(1, 'Alice Smith', 'Computer Science', 'C108', 'Data Structures', 4, '2025-09-08', 17, 'Dr. Hill', '555-0177'),
(3, 'Carol Lee', 'Physics', 'C108', 'Data Structures', 4, '2025-09-08', 17, 'Dr. Hill','555-0177');

SELECT * FROM univ_denorm ORDER BY StudentID, CourseID, InstructorID;

CREATE TABLE Students1 AS
SELECT DISTINCT StudentID, StudentName, Major FROM univ_denorm;
select * from Students1;

CREATE TABLE Courses AS
SELECT DISTINCT CourseID, CourseName, Credits FROM univ_denorm;
select * from courses;

CREATE TABLE Instructors AS
SELECT DISTINCT InstructorID, InstructorName, Phone FROM univ_denorm;
select * from Instructors;

CREATE TABLE Enrollments AS
SELECT DISTINCT StudentID, CourseID, EnrollmentDate FROM univ_denorm;
select * from Enrollments;

CREATE TABLE Course_Instructors AS
SELECT DISTINCT StudentID, CourseID, InstructorID FROM univ_denorm;
select * from Course_Instuctors;

SELECT e.StudentID, s.StudentName, s.Major,
       e.CourseID, c.CourseName, c,Credits, e.EnrollmentDate,
       ci.InstructorID, i.InstructorName, i.Phone
FROM Enrollments e
JOIN Studentss s ON e.StudentID = s.StudentID
JOIN Courses c ON e.courseID = c.CourseID
JOIN Course_Instructors ci ON c.CourseID = ci.CourseID
JOIN Instructors i ON ci.InstructorID = i.InstructorID
ORDER BY e.StudentID, e,CourseID, ci.InstructorID;       

