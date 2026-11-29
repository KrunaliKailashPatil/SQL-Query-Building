CREATE TABLE student_marks (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(30),
    city VARCHAR(30),
    marks INT
);

INSERT INTO student_marks VALUES
(1, 'Aarav', 'SQL', 'Pune', 85),
(2, 'Diya', 'Python', 'Mumbai', 92),
(3, 'Rahul', 'SQL', 'Surat', 76),
(4, 'Meera', 'Python', 'Pune', 88),
(5, 'Arjun', 'Excel', 'Mumbai', 67),
(6, 'Kavya', 'SQL', 'Pune', 95),
(7, 'Ishaan', 'Excel', 'Surat', 72),
(8, 'Anaya', 'Python', 'Mumbai', 81),
(9, 'Dev', 'Excel', 'Pune', 90),
(10, 'Sana', 'SQL', 'Mumbai', 65);

select * from student_marks;

-- Q1. Question: Display each student's marks and the total number of students.
select student_name,marks,
count(*)over()as total_student
from student_marks;

-- Q2. Question: Display each student's marks and the minimum marks in the entire table.
select student_name,marks,
min(marks)over()as min_marks
from student_marks;

-- Q3. Question: Display each student's marks and the highest marks in the table.
select student_name,marks,
max(marks)over()as max_marks
from student_marks; 

-- Q4. Question: Calculate the relative rank of each student based on marks, from lowest to highest.
select student_name,marks,
PERCENT_RANK()over(order by marks desc)as percent_rank
from student_marks;

-- Q5. Question: Calculate the cumulative distribution of students based on marks, highest first.
select student_name,marks,
CUME_DIST()over(order by marks desc) as [cumulative distribution]
from student_marks;

-- Q6. Question: Display the second-highest marks for every student.
select * from (select *,
DENSE_RANK()over(order by marks desc) as sec_high_marks
from student_marks)
as ranked
where sec_high_marks = 2;

-- Q7. Question: Display each student and the number of students enrolled in their course.
select *,
count(*)over(partition by course) as students_course
from student_marks;

-- Q8. Question: Display each student's marks and the total marks for their course.
select *,
sum(marks)over(partition by course) as course_total
from student_marks;

-- Q9. Question: Display each student's marks and the average marks of their course.
select *,
avg(marks)over(partition by course) as course_total
from student_marks;

-- Q10. Question: Assign a separate row number to students within each course, ordered by marks from highest to lowest.
select *,
ROW_NUMBER()over(partition by course order by marks desc)
from student_marks;

