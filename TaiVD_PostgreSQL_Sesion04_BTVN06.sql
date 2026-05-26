CREATE TABLE books
(
    id           SERIAL PRIMARY KEY,
    title        VARCHAR(255),
    author       VARCHAR(100),
    category     VARCHAR(50),
    publish_year INT,
    price        INT,
    stock        INT
);

INSERT INTO books (title, author, category, publish_year, price, stock)
VALUES ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
       ('Học SQL qua ví dụ', 'Trần Thị Hạnh', 'CSDL', 2020, 125000, 12),
       ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
       ('Phân tích dữ liệu với Python', 'Lê Quốc Bảo', 'CNTT', 2022, 180000, NULL),
       ('Quản trị cơ sở dữ liệu', 'Nguyễn Thị Minh', 'CSDL', 2021, 150000, 5),
       ('Học máy cho người mới bắt đầu', 'Nguyễn Văn Nam', 'AI', 2023, 220000, 8),
       ('Khoa học dữ liệu cơ bản', 'Nguyễn Văn Nam', 'AI', 2023, 220000, NULL);

--1. Cập nhật giá:
--a. Tăng giá 10% cho những sách xuất bản từ năm 2021 trở đi và có price < 200000
UPDATE books
SET price = price * 1.1
WHERE publish_year > 2021
  AND price < 200000;

--2. Xử lý lỗi nhập:
--a. Với những sách có stock IS NULL, cập nhật stock = 0
UPDATE books
SET stock = 0
WHERE stock IS NULL;

--3. Truy vấn nâng cao:
--a. Liệt kê danh sách sách thuộc chủ đề CNTT hoặc AI có giá trong khoảng 100000 - 250000
--b. Sắp xếp giảm dần theo price, rồi tăng dần theo title
SELECT *
FROM books
WHERE category IN ('CNTT', 'AI')
  AND price BETWEEN 100000 AND 250000
ORDER BY price DESC, title;

--4. Tìm kiếm tự do:
--a. Tìm các sách có tiêu đề chứa từ “học” (không phân biệt hoa thường)
--b. Gợi ý: dùng ILIKE '%học%'
SELECT *
FROM books
WHERE title ILIKE '%học%';

--5. Thống kê chuyên mục:
--a. Liệt kê các thể loại duy nhất (DISTINCT) có ít nhất một cuốn sách xuất bản sau năm 2020
SELECT DISTINCT category
FROM books
WHERE publish_year > 2020;

--6. Phân trang kết quả:
--a. Chỉ hiển thị 2 kết quả đầu tiên, bỏ qua 1 kết quả đầu tiên (dùng LIMIT + OFFSET)
SELECT *
FROM books
LIMIT 2 OFFSET 1;

select *
from public.books
ORDER BY id;