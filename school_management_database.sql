drop table if exists enrollments cascade;
drop table if exists instructors cascade;
drop table if exists courses cascade;
drop table if exists students cascade;

-- Students table
create table students (
    student_id int primary key,
    first_name varchar(30),
    last_name varchar(30),
    date_of_birth date,
    enrollment_date date,
    major varchar(50)
);

-- Courses table
create table courses (
    course_id int primary key,
    course_name varchar(50),
    credits int check (credits > 0),
    department varchar(50)
);

-- Instructors table
create table instructors (
    instructor_id int primary key,
    first_name varchar(30),
    last_name varchar(30),
    hire_date date,
    department varchar(50)
);

-- Enrollments table
create table enrollments (
    enrollment_id int primary key,
    student_id int,
    course_id int,
    semester varchar(10),
    year int,
    grade varchar(2),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

-- Insert students
insert into students values
(1, 'John', 'Smith', '2000-03-12', '2019-09-01', 'Computer Science'),
(2, 'Mary', 'Johnson', '2001-07-24', '2020-09-01', 'Mathematics'),
(3, 'David', 'Brown', '1999-11-05', '2018-09-01', 'Physics'),
(4, 'Sarah', 'Williams', '2002-01-10', '2021-09-01', 'Chemistry'),
(5, 'James', 'Jones', '2000-05-17', '2019-09-01', 'Biology'),
(6, 'Emily', 'Garcia', '2001-09-23', '2020-09-01', 'Economics'),
(7, 'Michael', 'Martinez', '1999-02-14', '2018-09-01', 'History'),
(8, 'Sophia', 'Davis', '2002-06-19', '2021-09-01', 'English'),
(9, 'Daniel', 'Lopez', '2000-12-30', '2019-09-01', 'Engineering'),
(10, 'Olivia', 'Miller', '2001-04-07', '2020-09-01', 'Philosophy');

insert into courses values
(101, 'Introduction to Computer Science', 4, 'Computer Science'),
(102, 'Calculus I', 3, 'Mathematics'),
(103, 'General Physics', 4, 'Physics'),
(104, 'Organic Chemistry', 3, 'Chemistry'),
(105, 'Cell Biology', 4, 'Biology'),
(106, 'Principles of Economics', 3, 'Economics'),
(107, 'World History', 3, 'History'),
(108, 'English Literature', 3, 'English');

insert into instructors values
(201, 'Alice', 'Johnson', '2015-08-15', 'Computer Science'),
(202, 'Robert', 'Wilson', '2010-09-01', 'Mathematics'),
(203, 'Karen', 'Lee', '2018-01-10', 'Physics'),
(204, 'William', 'Taylor', '2012-03-20', 'Chemistry'),
(205, 'Jessica', 'Anderson', '2016-07-05', 'Biology');

insert into enrollments values
(301, 1, 101, 'Fall', 2019, 'A'),
(302, 1, 102, 'Fall', 2019, 'B'),
(303, 2, 103, 'Spring', 2020, 'A'),
(304, 2, 104, 'Spring', 2020, 'B'),
(305, 3, 105, 'Fall', 2018, 'C'),
(306, 3, 106, 'Fall', 2018, 'B'),
(307, 4, 107, 'Spring', 2021, 'A'),
(308, 4, 108, 'Spring', 2021, 'B'),
(309, 5, 101, 'Fall', 2019, 'A'),
(310, 5, 104, 'Fall', 2019, 'C'),
(311, 6, 106, 'Fall', 2020, 'B'),
(312, 6, 102, 'Fall', 2020, 'A'),
(313, 7, 103, 'Fall', 2018, 'B'),
(314, 7, 107, 'Fall', 2018, 'A'),
(315, 8, 108, 'Spring', 2021, 'A'),
(316, 8, 105, 'Spring', 2021, 'B'),
(317, 9, 101, 'Fall', 2019, 'B'),
(318, 9, 103, 'Fall', 2019, 'C'),
(319, 10, 106, 'Fall', 2020, 'A'),
(320, 10, 108, 'Fall', 2020, 'B');

select * from students;

select * from courses
where credits > 3;

select * from instructors
where department = 'Biology';




