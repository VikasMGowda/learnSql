USE learningsql
--1 step
select * from Students

Select * from departments

select * from Teachers

--2 step


select firstname,lastname, email from Students

--3 step

select * from teachers

select firstname, lastname, designation, salary from teachers

--4 step 

select * from Students

select firstname+' '+lastname as Fullname , city from Students

--5 step

select * from Students

select studentid, feespaid /12 as monthlyfees  from Students

--6 step
 select top 1 * from teachers

 select teacherid as [Teachers ID], firstname as [FirstName] ,experienceyears as [Experience in Years] from teachers

 --7 step 
 select top 1 * from Students

 select  '+91' +' '+ phone as [Phone No] from Students


 --Home work 
 --1 Show every column of the Teachers table.
--      Table: Teachers

USE learningsql;
GO

 select  * from Teachers

 --2 The transport office needs each student's FirstName, LastName, City and State.
--      Table: Students

 select * from Students

 select firstname,lastname,city, state from Students

 --3 Show each department's DeptName and the Block it is located in.
--      Table: Departments

 select top 1 * from Departments

 select deptname, block from Departments

--4 Show each student's StudentId, FirstName, AdmissionYear and AdmissionType.
--      Table: Students

select top 1 * from Students

select studentid,FirstName,AdmissionYear ,AdmissionType from Students

--5 Show each teacher's FirstName and Phone. Display the Phone column with the heading [Contact Number].
--      Table: Teachers

select top 1 * from Teachers

select FirstName,Phone as[Contact Number] from Teachers 

--6 Fees are paid in two equal parts, one per semester. Show each student's FirstName, FeesPaid,
--      and the amount per semester in a column called FeesPerSemester.
--      Table: Students

select FirstName,FeesPaid /2 as[FeesPerSemester] from Students

--7 Show each teacher's FirstName, ExperienceYears, and their experience in months
--      in a column called ExperienceMonths.
--      Table: Teachers

select FirstName,ExperienceYears * 12 as[ExperienceMonths] from Teachers

--8 A BE degree takes 4 years. Show each student's FirstName, AdmissionYear, and the year
--      they are expected to graduate in a column called GraduationYear.
--      Table: Students

select FirstName,AdmissionYear + 4 as GraduationYear from Students

--9 Show each teacher's full name (first name, a space, last name) in one column called
--      TeacherName, along with their Designation.
--      Table: Teachers

select firstname+' '+lastname as TeachersName, Designation from Teachers

--10 For the notice board, show every department in one column called Department,
--       in the form  CSE - Computer Science and Engineering.
--       Table: Departments

select deptcode+' - '+deptname as Department from Departments


--11 Show each student's FirstName and LastName, and one column called Location
--       in the form  Mysuru, Karnataka.
--       Table: Students

select FirstName,LastName,city+', '+State as [Location] from Students

--12 House rent allowance (HRA) is 20% of the monthly salary. Show each teacher's FirstName,
--       Salary, the HRA amount in a column called HRA, and Salary plus HRA in a column called GrossSalary.
--       Table: Teachers

select FirstName,salary,salary*0.20 as HRA ,salary + salary*0.20 as[Grosssalary] from Teachers

--13 A month has 26 working days. Show each teacher's FirstName, monthly Salary, and the
--       salary per working day in a column called DailySalary.
--       Table: Teachers

select FirstName,salary as[Monthly salary] ,salary /26 as[DailySalary] from Teachers


--14 Next year every student gets a 10% fee concession. Show each student's FirstName,
--       FeesPaid this year, and the fee after the concession in a column called NextYearFees.
--       Table: Students

select FirstName,Feespaid, FeesPaid - (feespaid*0.10) as NextYearFees from Students

--15 Show each student's FirstName, LastName and Email with the headings
--       [First Name], [Last Name] and [Email ID].
--       Table: Students
 
 select FirstName as[First Name], LastName as[Last Name], Email as [Email ID] from Students

 --16 Make an email "To" line for every teacher in the form
--       Lakshmi Iyer <lakshmi.iyer@faculty.example.edu>  in a column called EmailTo.
--       Table: Teachers

select firstname+' '+lastname +'<'+email+'>' as EmailTo from Teachers

--17 Convert CGPA to a percentage with the formula  (CGPA - 0.75) x 10.
--       Show each student's FirstName, CGPA and the result in a column called Percentage.
--       Why is Percentage empty (NULL) for some students?
--       Table: Students

select FirstName,CGPA ,(CGPA -0.75)*10 as Percentage from Students

--18 Every teacher needs a staff code like T-101 (the text T- followed by the TeacherId).
--       Show TeacherId, FirstName and the code in a column called StaffCode.
--       Table: Teachers

select TeacherId, FirstName, concat('T-', TeacherId) as StaffCode  from Teachers

--19  Write one sentence per teacher in a column called JoiningInfo, like:
--       Lakshmi Iyer joined on 2001-08-01
--       Table: Teachers

select FirstName+' '+LastName + 'Joined on'+ CONVERT(VARCHAR(19), JoiningDate, 120) 
as JoiningInfo ,
CONVERT(VARCHAR(19), JoiningDate, 120) as Formateddate
from Teachers

--20 Make a one-line summary for every student in a column called Summary, like:
--       Faizan Gupta - 2023 batch - CGPA 8.42
--       (First-year students have no CGPA yet, so nothing will appear after the word CGPA for them.)
--       Table: Students

SELECT
    FirstName + ' ' + LastName+ ' - ' + CAST(AdmissionYear AS VARCHAR(4)) + ' batch - CGPA '
    + ISNULL(CAST(CGPA AS VARCHAR(10)), '') AS Summary FROM Students
