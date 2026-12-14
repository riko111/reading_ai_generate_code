-- 「受注0件」って何？　用のDB初期化SQL
-- データベース作成
create database if not exists `for_ai` default character set utf8mb4 collate utf8mb4_general_ci;

use for_ai;

-- 1. 顧客テーブル
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. 商品テーブル
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id VARCHAR(10) NOT NULL,
    unit_price INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. 受注テーブル
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    is_cancelled BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. 受注明細テーブル
CREATE TABLE order_details (
    order_id VARCHAR(10) NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- データ挿入
INSERT INTO customers VALUES 
('C001','A','2025-04-10'),
('C002','B','2025-05-15'),
('C003','C','2025-06-02'),
('C004','D','2025-07-18'),
('C005','E','2025-08-22'),
('C006','F','2025-09-05'),
('C007','G','2025-09-05');

INSERT INTO products VALUES 
('P001','ワイヤレスマウス','CAT01',2500),
('P002','メカニカルキーボード','CAT01',9800),
('P003','27インチ 4Kモニター','CAT01',38000),
('P004','USB-C ハブ 7in1','CAT02',4200),
('P005','ノートPCスタンド','CAT02',3100),
('P006','Webカメラ フルHD','CAT02',5400),
('P007','エルゴノミクスチェア','CAT03',29000),
('P008','デスクライト LED','CAT03',3600);

INSERT INTO `orders` VALUES 
('O001','C001','2026-01-05',0),
('O002','C002','2026-01-08',0),
('O003','C001','2026-01-15',0),
('O004','C003','2026-01-20',0),
('O005','C004','2026-01-25',0),
('O006','C005','2026-02-02',0),
('O007','C002','2026-02-07',0),
('O008','C006','2026-02-12',1),
('O009','C001','2026-02-18',0),
('O010','C003','2026-03-01',0),
('O011','C004','2026-03-10',0),
('O012','C005','2026-03-14',0),
('O013','C002','2026-03-19',0),
('O014','C006','2026-03-22',1),
('O015','C001','2026-03-28',0),
('O016','C003','2026-04-05',0);

INSERT INTO order_details VALUES 
('O001','P001',2),
('O001','P004',1),
('O002','P002',1),
('O003','P003',1),
('O003','P005',1),
('O004','P006',2),
('O005','P007',1),
('O005','P008',1),
('O006','P001',3),
('O007','P004',2),
('O007','P005',2),
('O008','P002',1),
('O009','P008',1),
('O010','P003',2),
('O011','P001',1),
('O011','P002',1),
('O011','P004',1),
('O012','P006',1),
('O013','P005',3),
('O014','P007',1),
('O015','P001',1),
('O016','P003',1),
('O016','P006',1);
