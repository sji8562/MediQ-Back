
-- H2 (MSSQL mode) compatible DDL
-- Use DROP TABLE IF EXISTS so scripts can be re-run in H2
DROP TABLE IF EXISTS user_tb;
DROP TABLE IF EXISTS patient_tb;
DROP TABLE IF EXISTS notice_tb;
DROP TABLE IF EXISTS first_category_tb;
DROP TABLE IF EXISTS second_category_tb;
DROP TABLE IF EXISTS question_tb;

CREATE TABLE user_tb (
    user_idx INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    user_id NVARCHAR(255),
    password NVARCHAR(255),
    name NVARCHAR(255),
    tel NVARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by NVARCHAR(255),
    updated_at TIMESTAMP,
    updated_by NVARCHAR(255)
);

CREATE TABLE patient_tb (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    tel NVARCHAR(50),
    username NVARCHAR(255),
    pic_url NVARCHAR(2048),
    category_id INT,
    gender CHAR(1),
    level INT, -- 1: 일하는사람, 9: 관리자
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notice_tb (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    title NVARCHAR(255),
    content VARCHAR(8000),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE first_category_tb (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    name NVARCHAR(255) -- 1: 가사도우미, 2: 사무실청소, 3: 가전/침대청소, 4: 이사청소
);

CREATE TABLE second_category_tb (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    first_category_id INT,
    name NVARCHAR(255) -- 1: 서비스 시간, 2: 공급 면적, 3: 에어컨, 4: 세탁기, 5: 메트릭스
);

CREATE TABLE question_tb (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    from_id INT,
    to_id INT,
    subject NVARCHAR(255),
    status NVARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


