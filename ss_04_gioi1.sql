CREATE TABLE students
(
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(50),
    age   INT,
    major VARCHAR(50),
    gpa   DECIMAL(3, 2)
);

CREATE TABLE scholarships
(
    id         SERIAL PRIMARY KEY,
    student_id INT REFERENCES students (id),
    name       VARCHAR(50),
    amount     DECIMAL(10, 2),
    year       INT
);

INSERT INTO students (name, age, major, gpa)
VALUES ('An', 20, 'CNTT', 3.5),
       ('Bình', 21, 'Toán', 3.2),
       ('Cường', 22, 'CNTT', 3.8),
       ('Dương', 20, 'Vật lý', 3.0),
       ('Em', 21, 'CNTT', 2.9);

INSERT INTO scholarships (student_id, name, amount, year)
VALUES (1, 'Học bổng xuất sắc', 1000, 2025),
       (3, 'Học bổng xuất sắc', 1200, 2025),
       (2, 'Học bổng khuyến khích', 500, 2025),
       (4, 'Học bổng khuyến khích', 400, 2025);

--1. Thêm học bổng mới cho sinh viên "Em" với tên "Học bổng khuyến khích" và giá trị 450 cho năm 2025
insert into scholarships(student_id, name, amount, year)
select id, 'Học bổng khuyến khích', 450, 2025
from students
where name = 'Em';
--2. Cập nhật GPA của sinh viên có học bổng "Học bổng xuất sắc" lên 4.0
UPDATE students
SET gpa = 4.0
WHERE id IN (
    SELECT student_id
    FROM scholarships
    WHERE name = 'Học bổng xuất sắc'
);
--3.Xóa các học bổng của sinh viên có GPA < 3.0
DELETE FROM scholarships
WHERE student_id IN (
    SELECT id
    FROM students
    WHERE gpa < 3.0
);
--4.Liệt kê tên sinh viên, chuyên ngành, tên học bổng và số tiền của các học bổng năm 2025, sắp xếp theo số tiền giảm dần
SELECT s.name AS student_name, s.major, sc.name AS scholarship_name, sc.amount
FROM students s
         JOIN scholarships sc ON s.id = sc.student_id
WHERE sc.year = 2025
ORDER BY sc.amount DESC;
--5.Liệt kê các sinh viên có nhiều hơn 1 học bổng (sử dụng GROUP BY và HAVING)
SELECT s.name, COUNT(sc.id) AS scholarship_count
FROM students s
         JOIN scholarships sc ON s.id = sc.student_id
GROUP BY s.name
HAVING COUNT(sc.id) > 1;
--6. Liệt kê sinh viên có tên chứa chữ 'C' và nhận học bổng > 1000
SELECT s.name, s.major, sc.name AS scholarship_name, sc.amount
FROM students s
         JOIN scholarships sc ON s.id = sc.student_id
WHERE s.name ILIKE '%C%' AND sc.amount > 1000;
--7. Hiển thị 2 sinh viên đầu tiên theo GPA giảm dần, sử dụng LIMIT/OFFSET
SELECT *
FROM students
ORDER BY gpa DESC
LIMIT 2;
SELECT *
FROM students
ORDER BY gpa DESC
LIMIT 2 OFFSET 1;
