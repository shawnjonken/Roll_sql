CREATE DATABASE Roll;

USE Roll;
CREATE TABLE users(
user_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
userName VARCHAR(100) NOT NULL,
passwordd VARCHAR (355) NOT NULL,
email VARCHAR(355)
);

CREATE TABLE category(
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
name VARCHAR(355) NOT NULL,
icon VARCHAR (100),
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

UNIQUE(user_id,name),

FOREIGN KEY (user_id) REFERENCES users(user_id)
     ON DELETE CASCADE
);


CREATE TABLE transactions(
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
category_id INT,
amount DECIMAL(10,2) NOT NULL,
transaction_type ENUM('income','expense') NOT NULL,
description TEXT,
date DATETIME DEFAULT CURRENT_TIMESTAMP ,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

INDEX idx_user_date (user_id, date),
INDEX idx_category_type(category_id ,transaction_type),

FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE SET NULL 
);


CREATE TABLE budget(
id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
user_id INT NOT NULL,
category_id INT NOT NULL,
`limit` DECIMAL(10,2) NOT NULL,
spent_amount DECIMAL(10,2) DEFAULT 0,
month INT NOT NULL,
year INT NOT NULL,
threshhold_alert INT DEFAULT 80,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

UNIQUE (user_id, category_id, month,year),

FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE
);

CREATE TABLE savings_goal(
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL ,
currentAmount  DECIMAL(10,2) DEFAULT 0 NOT NULL,
status ENUM('active', 'completed' , 'paused') DEFAULT 'active',
TargetAmount DECIMAL(10,2) NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE

);