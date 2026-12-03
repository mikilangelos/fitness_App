
CREATE TABLE IF NOT EXISTS `user` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255),
    chosen_option INT
);

CREATE TABLE IF NOT EXISTS article (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description VARCHAR(1000),
    content VARCHAR(255),
    photoFile VARCHAR(255),
    category_id INT,
    chosen_option INT,
    CONSTRAINT uq_article_content UNIQUE (content)
);

CREATE TABLE IF NOT EXISTS articleArchive (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description VARCHAR(1000),
    content VARCHAR(255),
    photoFile VARCHAR(255),
    user_id INT,
    category_id INT
);
