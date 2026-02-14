USE `restful`;

SET FOREIGN_KEY_CHECKS = 0;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE article_category(
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    name VARCHAR(30)
);

CREATE TABLE article_img(
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    article_id INT NOT NULL,
    name VARCHAR(50),
    FOREIGN KEY(article_id) REFERENCES articles(id)
);

CREATE TABLE articles(
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    title VARCHAR(255),
    content LONGTEXT,
    author VARCHAR(100),
    article_category_id INT NOT NULL,
    published_date DATETIME,
    ended_date DATETIME,
    FOREIGN KEY(article_category_id) REFERENCES article_category(id)
);

CREATE TABLE article_tracking (
    id INT AUTO_INCREMENT PRIMARY KEY,
    article_id INT NOT NULL,
    user_id INT NULL,
    event_type ENUM('view', 'like', 'share') NOT NULL,
    event_data JSON,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (article_id) REFERENCES article (id),
    FOREIGN KEY (user_id) REFERENCES user (id)
);
