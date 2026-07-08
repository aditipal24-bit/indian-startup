CREATE DATABASE startup_analysis;
USE startup_analysis;
SHOW DATABASES;
SELECT 1;
SHOW DATABASES;
CREATE TABLE startup_funding (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funding_date VARCHAR(50),
    startup_name VARCHAR(255),
    industry_vertical VARCHAR(255),
    subvertical VARCHAR(255),
    city_location VARCHAR(255),
    investors_name TEXT,
    investment_type VARCHAR(100),
    amount_usd VARCHAR(100),
    remarks TEXT
);
USE startup_analysis;
SELECT DATABASE();
CREATE TABLE startup_funding (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funding_date VARCHAR(50),
    startup_name VARCHAR(255),
    industry_vertical VARCHAR(255),
    subvertical VARCHAR(255),
    city_location VARCHAR(255),
    investors_name TEXT,
    investment_type VARCHAR(100),
    amount_usd VARCHAR(100),
    remarks TEXT
);
SHOW TABLES;
CREATE TABLE startup_funding (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funding_date VARCHAR(50),
    startup_name VARCHAR(255),
    industry_vertical VARCHAR(255),
    subvertical VARCHAR(255),
    city_location VARCHAR(255),
    investors_name TEXT,
    investment_type VARCHAR(100),
    amount_usd VARCHAR(100),
    remarks TEXT
);
SHOW TABLES;
LOAD DATA LOCAL INFILE 'C:/Users/palad/OneDrive/Desktop/startup_funding_clean.csv'
INTO TABLE startup_funding
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(funding_date,
startup_name,
industry_vertical,
subvertical,
city_location,
investors_name,
investment_type,
amount_usd,
remarks);
DROP TABLE IF EXISTS startup_funding;
CREATE TABLE startup_funding (
    sr_no INT,
    funding_date VARCHAR(50),
    startup_name VARCHAR(255),
    industry_vertical VARCHAR(255),
    subvertical VARCHAR(255),
    city_location VARCHAR(255),
    investors_name TEXT,
    investment_type VARCHAR(100),
    amount_usd VARCHAR(100),
    remarks TEXT
);
SELECT COUNT(*)
FROM startup_funding;
SELECT COUNT(*)
FROM startup_funding;
SELECT startup_name,
       COUNT(*) AS funding_rounds
FROM startup_funding
GROUP BY startup_name
ORDER BY funding_rounds DESC
LIMIT 15;
SHOW COLUMNS FROM startup_funding;
SELECT `Startup Name`,
       COUNT(*) AS funding_rounds
FROM startup_funding
GROUP BY `Startup Name`
ORDER BY funding_rounds DESC
LIMIT 15;
SELECT `City location`,
       COUNT(*) AS total_fundings
FROM startup_funding
GROUP BY `City location`
ORDER BY total_fundings DESC
LIMIT 15;
SHOW COLUMNS FROM startup_funding;
SELECT `City  Location`,
       COUNT(*) AS total_fundings
FROM startup_funding
GROUP BY `City  Location`
ORDER BY total_fundings DESC
LIMIT 15;
SELECT `Startup Name`,
       COUNT(*) AS funding_rounds
FROM startup_funding
GROUP BY `Startup Name`
ORDER BY funding_rounds DESC
LIMIT 15;
SELECT `City  Location`,
       COUNT(*) AS total_fundings
FROM startup_funding
GROUP BY `City  Location`
ORDER BY total_fundings DESC
LIMIT 15;
SELECT `Industry Vertical`,
       COUNT(*) AS total_fundings
FROM startup_funding
GROUP BY `Industry Vertical`
ORDER BY total_fundings DESC
LIMIT 15;
SELECT `Investors Name`,
       COUNT(*) AS investments
FROM startup_funding
GROUP BY `Investors Name`
ORDER BY investments DESC
LIMIT 15;