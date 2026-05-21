-- 1. CREATE TABLES

CREATE TABLE Department (
    dept_id NUMBER(6) ,
    dept_name VARCHAR2(100) NOT NULL,
    office_loc VARCHAR2(100) DEFAULT 'Building C',

    CONSTRAINT pk_department_dept_id PRIMARY KEY (dept_id),
    CONSTRAINT uq_department_name UNIQUE (dept_name)
);


CREATE TABLE Student (
    stu_id NUMBER(6),
    first_name VARCHAR2(50) NOT NULL,
    middle_name VARCHAR2(50),
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    age NUMBER(2),
    level_no NUMBER(1) DEFAULT 1,
    dept_id NUMBER(6),

    CONSTRAINT pk_student_stu_id PRIMARY KEY (stu_id),
    CONSTRAINT uq_student_email UNIQUE (email),
    CONSTRAINT ck_student_age CHECK (age >= 18 AND age <= 30),
    CONSTRAINT ck_student_level CHECK (level_no BETWEEN 1 AND 4),
    CONSTRAINT fk_student_department FOREIGN KEY (dept_id)
        REFERENCES Department(dept_id)
        ON DELETE CASCADE
);


CREATE TABLE Instructor (
    instructor_id NUMBER(6),
    first_name VARCHAR2(50) NOT NULL,
    middle_name VARCHAR2(50),
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    hire_date DATE DEFAULT SYSDATE,
    dept_id NUMBER(6),

    CONSTRAINT pk_instructor PRIMARY KEY (instructor_id),
    CONSTRAINT uq_instructor_email UNIQUE (email),
    CONSTRAINT fk_instructor_department FOREIGN KEY (dept_id)
        REFERENCES Department(dept_id)
);


CREATE TABLE Course (
    course_id NUMBER(6),
    course_name VARCHAR2(100) NOT NULL,
    credit_hour NUMBER(1) DEFAULT 3,
    dept_id NUMBER(6),

    CONSTRAINT pk_course PRIMARY KEY (course_id),
    CONSTRAINT uq_course_name UNIQUE (course_name),
    CONSTRAINT ck_course_credit CHECK (credit_hour BETWEEN 1 AND 6),
    CONSTRAINT fk_course_department FOREIGN KEY (dept_id)
        REFERENCES Department(dept_id)
);


CREATE TABLE Semester (
    semester_id NUMBER(6),
    semester_name VARCHAR2(50) NOT NULL,
    academic_year VARCHAR2(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    CONSTRAINT pk_semester PRIMARY KEY (semester_id),
    CONSTRAINT ck_semester_dates CHECK (end_date > start_date)
);


CREATE TABLE Enrollment (
    enrollment_id NUMBER(6),
    student_id NUMBER(6),
    course_id NUMBER(6),
    semester_id NUMBER(1),
    grade VARCHAR2(2) DEFAULT 'IP',

    CONSTRAINT pk_enrollment PRIMARY KEY (enrollment_id),
    CONSTRAINT ck_enrollment_grade CHECK (
        grade IN ('A','B','C','D','F','IP')
    ),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES Student(stu_id),
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES Course(course_id),
    CONSTRAINT fk_enrollment_semester FOREIGN KEY (semester_id)
        REFERENCES Semester(semester_id)
);


CREATE TABLE Teaching_Assignment (
    teaching_assignment_id NUMBER(6),
    course_id NUMBER(6),
    instructor_id NUMBER(6),
    semester_id NUMBER(1),

    CONSTRAINT pk_teaching_assignment PRIMARY KEY (teaching_assignment_id),
    CONSTRAINT fk_teaching_course FOREIGN KEY (course_id)
        REFERENCES Course(course_id),
    CONSTRAINT fk_teaching_instructor FOREIGN KEY (instructor_id)
        REFERENCES Instructor(instructor_id),
    CONSTRAINT fk_teaching_semester FOREIGN KEY (semester_id)
        REFERENCES Semester(semester_id)
);


-- 2. SAMPLE DATA

INSERT INTO Department VALUES (1, 'Computer Science', 'Building A');
INSERT INTO Department VALUES (2, 'Information Technology', 'Building B');
INSERT INTO Department VALUES (3, 'Artificial Intelligence', 'Building C');


INSERT INTO Student VALUES (
101,
'Amr',
'Ahmed',
'Ali',
'amr101@uni.com',
DATE ('2004-05-05'),
21,
3,
1
);

INSERT INTO Student VALUES (
102,
'Mohamed',
'Samy',
'Hassan',
'moh102@uni.com',
DATE '2003-08-10',
22,
4,
2
);

INSERT INTO Student VALUES (
103,
'Sara',
'Adel',
'Ibrahim',
'sara103@uni.com',
DATE '2005-01-20',
20,
2,
3
);


INSERT INTO Instructor VALUES (
201,
'Ahmed',
'Mahmoud',
'Khaled',
'ahmed201@uni.com',
DATE '2020-09-01',
1
);

INSERT INTO Instructor VALUES (
202,
'Mona',
'Fathy',
'Salem',
'mona202@uni.com',
DATE '2019-02-15',
2
);


INSERT INTO Course VALUES (
301,
'Database Systems',
3,
1
);

INSERT INTO Course VALUES (
302,
'Computer Networks',
4,
2
);

INSERT INTO Course VALUES ( 303, 'Artificial Intelligence', 3, 3 );


INSERT INTO Semester VALUES ( 401, 'Fall', '2025/2026', DATE '2025-09-15', DATE '2026-01-15' );

INSERT INTO Semester VALUES ( 402, 'Spring', '2025/2026', DATE '2026-02-10', DATE '2026-06-10' );

INSERT INTO Enrollment VALUES ( 501, 101, 301, 401, 'A' );

INSERT INTO Enrollment VALUES ( 502, 102, 302, 401, 'B' );

INSERT INTO Enrollment VALUES (
503,
103,
303,
402,
'IP'
);


INSERT INTO Teaching_Assignment VALUES (
601,
301,
201,
401
);

INSERT INTO Teaching_Assignment VALUES (
602,
302,
202,
401
);






--3. CONSTRAINT DEMO


-- NOT NULL CONSTRAINT 
INSERT INTO Student (
    stu_id,
    middle_name,
    last_name,
    email,
    date_of_birth,
    age,
    level_no,
    dept_id
)
VALUES (
    104,
    'Ali',
    'Hassan',
    'test104@uni.com',
    DATE '2004-05-10',
    21,
    2,
    1
);



-- UNIQUE CONSTRAINT 
INSERT INTO Student VALUES (
105,
'Khaled',
'Adel',
'Mostafa',
'amr101@uni.com',
DATE '2004-07-12',
20,
2,
1
);



-- CHECK CONSTRAINT 
INSERT INTO Course VALUES (
304,
'Cloud Computing',
10,
1
);



--FOREIGN KEY CONSTRAINT */
INSERT INTO Enrollment VALUES (
504,
999,
301,
401,
'A'
);

/* Oracle Error:
ORA-02291: integrity constraint violated - parent key not found
*/

/* Explanation:
Student ID 999 does not exist in Student table.
*/



--4. UPDATE MORE THAN ONE ROW


UPDATE Student
SET level_no = level_no + 1
WHERE dept_id = 1;



--5. DELETE MORE THAN ONE ROW

DELETE FROM Enrollment
WHERE semester_id = 401;


--