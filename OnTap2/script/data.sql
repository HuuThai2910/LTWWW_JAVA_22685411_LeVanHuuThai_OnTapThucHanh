-- Dữ liệu Course
INSERT INTO course (course_code, course_name, credit, start_date)
VALUES
    ('CS101', 'Introduction to Computer Science', 3, '2024-01-10'),
    ('MATH201', 'Advanced Mathematics', 4, '2024-02-15'),
    ('PHY301', 'Physics Fundamentals', 3, '2024-03-20'),
    ('ENG202', 'English Writing', 2, '2024-01-05'),
    ('HIS101', 'World History', 3, '2023-12-12');

-- Dữ liệu Lecture
INSERT INTO lecture (lecture_name, specialization, email)
VALUES
    ('Nguyen Van A', 'Computer Science', 'a@gmail.com'),
    ('Le Thi B', 'Mathematics', 'b@gmail.com'),
    ('Tran Van C', 'Physics', 'c@gmail.com'),
    ('Pham Thi D', 'English', 'd@gmail.com'),
    ('Do Van E', 'History', 'e@gmail.com'),
    ('Nguyen Van F', 'Computer Science', 'f@gmail.com'),
    ('Le Thi G', 'Physics', 'g@gmail.com'),
    ('Tran Van H', 'Mathematics', 'h@gmail.com'),
    ('Pham Thi I', 'English', 'i@gmail.com'),
    ('Do Van K', 'History', 'k@gmail.com');

-- Dữ liệu liên kết COURSE_LECTURE
INSERT INTO course_lecture (course_code, lecture_id)
VALUES
    ('CS101', 1),
    ('CS101', 6),
    ('CS101', 2),
    ('CS101', 8),
    ('PHY301', 3),
    ('PHY301', 7),
    ('PHY301', 4),
    ('ENG202', 9),
    ('HIS101', 5),
    ('HIS101', 10);
