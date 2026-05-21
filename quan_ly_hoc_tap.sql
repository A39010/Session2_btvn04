create database ElearningDB;
create schema elearning;

create table elearning.Students(
    student_id serial primary key ,
    first_name varchar(50) not null ,
    last_name varchar(50) not null ,
    email text not null unique
);

create table elearning.Instructors(
    instructor_id serial primary key ,
    first_name varchar(50) not null ,
    last_name varchar(50) not null ,
    email text not null unique
);

create table elearning.Courses(
    course_id serial primary key ,
    course_name varchar(100) not null ,
    instructor_id int,
    foreign key (instructor_id) references elearning.Instructors(instructor_id)
);

create table elearning.Enrollments(
    enrollment_id serial primary key ,
    enroll_date timestamp not null default current_timestamp,
    student_id int,
    course_id int,
    foreign key (student_id) references elearning.Students(student_id),
    foreign key (course_id) references elearning.Courses(course_id)
);

create table elearning.Assignments(
    assignment_id serial primary key ,
    title varchar(100) not null ,
    due_date date not null ,
    course_id int,
    foreign key (course_id) references elearning.Courses(course_id)

);

create table elearning.Submissions(
    submission_id serial primary key ,
    assignment_id int,
    student_id int,
    submission_date date not null ,
    grade numeric(5,2),
    foreign key (assignment_id) references elearning.Assignments(assignment_id),
    foreign key (student_id) references elearning.Students(student_id)
);
