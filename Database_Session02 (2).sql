/*
    CREATE TABLE [table_name](
        -- Khai báo các cột
        column_name datatype constraints
    )
*/
/*
    Tạo bảng từ thực thể danh mục có các thuộc tính là:
        - Mã danh mục - Thuộc tính chính
        - Tên danh mục
        - Mô tả danh mục
        - Trạng thái danh mục
*/
CREATE SCHEMA ecomerce;
-- PRIMARY KEY = NOT NULL + UNIQUE
CREATE TABLE ecomerce.categories(
    catalog_id SERIAL PRIMARY KEY,
    catalog_name VARCHAR(100) NOT NULL UNIQUE,
    catalog_description TEXT,
    catalog_status  BOOLEAN DEFAULT (TRUE)
);
/*
    Tạo bảng từ thực thể sản phẩm gồm các thuộc tính:
        - Mã sản phẩm: Pxxx, thuộc tính chính
        - Tên sản phẩm
        - Giá sản phẩm - có giá trị lớn hơn 0
        - Tiêu đề sản phẩm
        - Trạng thái sản phẩm
    Danh mục 1:N Sản phẩm
*/
CREATE TABLE ecomerce.products(
    pro_id CHAR(4) PRIMARY KEY,
    pro_name VARCHAR(200) NOT NULL UNIQUE,
    pro_price NUMERIC(10,2) CHECK(pro_price>0),
    pro_title TEXT,
    pro_status BOOLEAN DEFAULT(TRUE),
    -- Khóa ngoại thể hiển liên kết 1-N
    -- Khai báo khóa ngoại
    catalog_id INT,
    -- Tạo khóa ngoại tham chiếu tới khóa chính của bảng categories
    FOREIGN KEY (catalog_id) references  ecomerce.categories(catalog_id)
);
/*
    THỂ HIỆN LIÊN KẾT 1:1
    - CÁCH 1: Tạo khóa ngoại ở bất cứ bảng nào và cho rằng buộc UNIQUE
    - CÁCH 2: Dùng khóa chính tạo thành khóa ngoại
*/
CREATE TABLE ecomerce.product_info(
    pro_info_id SERIAL PRIMARY KEY ,
    -- C2: FOREIGN KEY(pro_info_id) REFERENCES ecommerce.products(pro_id)
    pro_info_name VARCHAR(100) NOT NULL,
    pro_info_value FLOAT,
    -- C1: Khóa ngoại unique --> 1:1
    pro_id INT UNIQUE,
    FOREIGN KEY (pro_id) REFERENCES ecomerce.products(pro_id)
);

-- Thêm cột năm sản xuất vào bảng product
ALTER TABLE ecomerce.products
    ADD COLUMN pro_year INT;
-- Sửa dữ liệu cột pro_year thành char(4)
ALTER TABLE ecomerce.products
    ALTER COLUMN pro_year TYPE CHAR(4);
-- Xóa cột pro_year
ALTER TABLE ecomerce.products
    DROP COLUMN pro_year;

-- Xóa cấu trúc bảng
DROP TABLE ecomerce.product_info;
-- Xóa cấu trúc bảng categories
DROP TABLE ecomerce.categories;