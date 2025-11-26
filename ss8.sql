
-- bài 1 --
CREATE DATABASE cua_hang_ban_le;
USE cua_hang_ban_le;
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock_quantity int
); 
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    city VARCHAR(100)
);
CREATE TABLE DON_HANG (
   order_id INT PRIMARY KEY,
   customer_id DATE,
   tong_so_tien DECIMAL(12,2),
   FOREIGN KEY (customer_id) references customers (customer_id)
);
INSERT INTO products 
VALUES ( 'ban phim co', 678000, 50) , 
 ( 'chuot may tinh', 202000, 120),
 ('tai nghe gaming', 405050, 80),
 ('lot chuot xin', 150000, 30);
INSERT INTO products values 
(1, 'hoang kim hue', 'Lang Son'),
(2, 'hoang cam ly', 'ha noi'),
(3, 'ha thuy duong', 'Ninh Binh'),
(4, 'nguyen thi trang', 'nghe an');
INSERT INTO Don_hang values
(101, 1, '2025-24-3', 1500000),
(102, 2, '2025-03-03', 350000),
(103, 3, '2025-17-08',290000),
(104, 1, '2025-18-12',520000);
SELECT COUNT(*) AS Total_products
FROM Products;
-- tổng giá trị tất cả đơn hàng 
SELECT SUM(Tong_so_tien) AS Total_reveue
FROM Don_hang;
-- giá bán trung bình của sản phẩm 
SELECT AVG(price) AS Averge_price
FROM Products;
-- giá trị đơn hàng lớn nhất và nhỏ nhất 
-- đơn hàng lớn nhất 
SELECT MAX(tong_so_tien) AS max_order_amount
FROM Don_hang;
-- đơn hàng nhỏ nhất 
SELECT MIN(tong_so_tien) AS min_order_amount
FROM don_hang;
-- số kh ở HN
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
where city = 'HÀ NỘI';
-- bai2--
-- Xóa bảng Employees nếu nó đã tồn tại để chạy lại dễ dàng
DROP TABLE IF EXISTS Employees;
-- Tạo bảng Employees
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE
);
-- Chèn dữ liệu mẫu
INSERT INTO Employees (employee_id, full_name, department, salary, hire_date) VALUES
(1, 'Nguyen Van A', 'Sales', 5000.00, '2020-01-15'),
(2, 'Tran Thi B', 'IT', 6500.00, '2018-03-10'),
(3, 'Le Van C', 'HR', 4500.00, '2021-06-22'),
(4, 'Pham Thi D', 'IT', 7200.00, '2019-11-01'),
(5, 'Hoang Van E', 'Sales', 5100.00, '2022-09-30'),
(6, 'Dao Thi F', 'IT', 6800.00, '2023-01-05');
SELECT COUNT(employee_id) AS number_of_employees
FROM Employees;
SELECT SUM(salary) AS total_monthly_salary
FROM Employees;
SELECT AVG(salary) AS average_salary
FROM Employees;
SELECT MAX(salary) AS highest_salary
FROM Employees;
SELECT MIN(salary) AS lowest_salary
FROM Employees;
SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;
SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';
-- bai3 
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(100),
    publication_year INT,
    pages INT
);
-- Tạo bảng BorrowingRecords (Hồ sơ vay mượn)
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY,
    book_id INT,
    loan_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
-- Chèn dữ liệu mẫu vào bảng Books
INSERT INTO Books (book_id, title, author, publication_year, pages) VALUES
(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 1941, 100),
(2, 'Số đỏ', 'Vũ Trọng Phụng', 1936, 250),
(3, 'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 1997, 309),
(4, 'The Hobbit', 'J.R.R. Tolkien', 1937, 310),
(5, 'The Da Vinci Code', 'Dan Brown', 2003, 464),
(6, 'The Hunger Games', 'Suzanne Collins', 2008, 374);
-- Chèn dữ liệu mẫu vào bảng BorrowingRecords
INSERT INTO BorrowingRecords (record_id, book_id, loan_date) VALUES
(1, 1, '2023-01-10'),
(2, 3, '2023-01-15'),
(3, 5, '2023-02-01'),
(4, 2, '2023-02-14'),
(5, 6, '2023-03-01');
SELECT COUNT(book_id) AS Total_books
FROM Books;
SELECT SUM(pages) AS Total_pages_in_library
FROM Books;
SELECT AVG(pages) AS Average_pages_per_book
FROM Books;
SELECT MIN(publication_year) AS old_book_year
FROM Books;
SELECT MAX(publication_year) AS new_book_year
FROM Books;
SELECT MIN(loan_date) AS first_borrow_date
FROM BorrowingRecords;
SELECT COUNT(book_id) AS books_after_2000
FROM Books
WHERE publication_year > 2000;
 
 -- bai4 
 -- Tạo bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);
-- Tạo bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2)
);
-- Chèn dữ liệu mẫu vào bảng Products
INSERT INTO Products (product_id, product_name, category, price) VALUES
(1, 'Laptop Gaming', 'Electronics', 1500.00),
(2, 'Tủ lạnh', 'Electronics', 800.00),
(3, 'Áo phông nam', 'Clothing', 25.00),
(4, 'Sách kinh doanh', 'Books', 30.00),
(5, 'Điện thoại di động', 'Electronics', 900.00),
(6, 'Máy ảnh DSLR', 'Electronics', 1200.00),
(7, 'Áo khoác nữ', 'Clothing', 75.00),
(8, 'Giày thể thao', 'Clothing', 100.00),
(9, 'Bàn phím cơ', 'Electronics', 150.00),
(10, 'Sách tiểu thuyết', 'Books', 20.00),
(11, 'Chuột không dây', 'Electronics', 40.00),
(12, 'Tai nghe Bluetooth', 'Electronics', 80.00),
(13, 'Quần Jeans', 'Clothing', 50.00);
-- Chèn dữ liệu mẫu vào bảng Orders
INSERT INTO Orders (order_id, customer_id, order_date, total_amount) VALUES
(101, 1, '2025-01-10', 1500.00),
(102, 2, '2025-01-11', 800.00),
(103, 1, '2025-01-12', 900.00),
(104, 3, '2025-01-13', 25.00),
(105, 2, '2025-01-14', 1200.00),
(106, 4, '2025-01-15', 100.00),
(107, 5, '2025-01-16', 75.00),
(108, 1, '2025-01-17', 150.00),
(109, 3, '2025-01-18', 50.00),
(110, 5, '2025-01-19', 40.00),
(111, 2, '2025-01-20', 80.00),
(112, 1, '2025-01-21', 250.00); 
SELECT category, COUNT(product_id) AS product_count
FROM Products
GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;
SELECT
    category,
    COUNT(product_id) AS product_count,
    AVG(price) AS average_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM Products
GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;
SELECT category, COUNT(product_id) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(product_id) > 5;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;
-- bai 5
-- Tạo bảng Sales
CREATE TABLE Sales (
    transaction_id INT,
    transaction_date DATE,
    customer_id INT,
    total_amount DECIMAL(10, 2)
);
-- Chèn dữ liệu mẫu (sử dụng dấu chấm cho phần thập phân theo chuẩn SQL)
INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount) VALUES
(101, '2023-10-02', 21, 75000.00),
(102, '2023-10-02', 35, 120000.00),
(103, '2023-10-03', 42, 350000.00),
(104, '2023-10-05', 21, 55000.00),
(105, '2023-10-07', 50, 210000.00),
(106, '2023-10-10', 35, 85000.00),
(107, '2023-10-11', 61, 450000.00),
(108, '2023-10-15', 21, 150000.00),
(109, '2023-10-18', 73, 95000.00),
(110, '2023-10-20', 42, 25000.00),
(111, '2023-10-22', 50, 320000.00),
(112, '2023-10-25', 21, 110000.00),
(113, '2023-10-27', 88, 180000.00),
(114, '2023-10-29', 35, 65000.00),
(115, '2023-10-30', 91, 295000.00);
SELECT SUM(total_amount) AS total_revenue_monthly
FROM Sales;
SELECT COUNT(transaction_id) AS total_transactions_count
FROM Sales;
SELECT AVG(total_amount) AS average_invoice_value
FROM Sales;
-- Giá trị cao nhất
SELECT MAX(total_amount) AS highest_invoice_value
FROM Sales;
-- Giá trị thấp nhất
SELECT MIN(total_amount) AS lowest_invoice_value
FROM Sales;
-- Ngày giao dịch đầu tiên (ngày sớm nhất)
SELECT MIN(transaction_date) AS first_transaction_date
FROM Sales;
-- Ngày giao dịch cuối cùng (ngày muộn nhất)
SELECT MAX(transaction_date) AS last_transaction_date
FROM Sales;
-- bai 6
-- Tạo bảng DangKyGoi
CREATE TABLE DangKyGoi (
    ma_dang_ky INT,
    ma_khach_hang INT,
    ten_goi VARCHAR(50),  -- 'Cơ Bản', 'Tiêu Chuẩn', 'Cao Cấp'
    phi_hang_thang DECIMAL(10, 2),
    ngay_bat_dau DATE
);
-- Chèn dữ liệu mẫu (sử dụng dấu chấm cho phần thập phân theo chuẩn SQL)
INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES
(1, 101, 'Cơ Bản', 99000.00, '2022-01-15'),
(2, 102, 'Cao Cấp', 259000.00, '2021-06-20'),
(3, 103, 'Tiêu Chuẩn', 179000.00, '2023-03-10'),
(4, 101, 'Tiêu Chuẩn', 179000.00, '2023-05-20'),
(5, 104, 'Cao Cấp', 259000.00, '2021-11-01'),
(6, 102, 'Tiêu Chuẩn', 179000.00, '2023-01-30'),
(7, 105, 'Cơ Bản', 99000.00, '2023-08-12'),
(8, 104, 'Cao Cấp', 259000.00, '2022-11-01'),
(9, 102, 'Cơ Bản', 99000.00, '2023-09-05'),
(10, 104, 'Tiêu Chuẩn', 179000.00, '2023-02-15'),
(11, 101, 'Cao Cấp', 259000.00, '2023-10-01');
SELECT
    ten_goi AS name_of_service_package,
    COUNT(ma_dang_ky) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu_thang_hien_tai
FROM
    DangKyGoi
GROUP BY
    ten_goi;
SELECT
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu_hien_tai,
    COUNT(ma_dang_ky) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM
    DangKyGoi
GROUP BY
    ma_khach_hang
ORDER BY
    tong_chi_tieu_hien_tai DESC,
    ngay_tham_gia_dau_tien ASC; -- Sắp xếp để thấy ai chi nhiều nhất và tham gia sớm nhất
