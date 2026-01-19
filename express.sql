-- Active: 1743474099700@@127.0.0.1@3306@expressprogram
CREATE Table Couriers(
    cname VARCHAR(10) PRIMARY KEY,
    password VARCHAR(20) NOT NULL
)

CREATE Table users(
    uname VARCHAR(10) PRIMARY KEY,
    password VARCHAR(20) NOT NULL
)

SELECT uname,password FROM users WHERE uname = 'wxy' AND password = '123'