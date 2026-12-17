CREATE DATABASE GameCenter;
USE GameCenter;


CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    wallet_balance DECIMAL(10,2) DEFAULT 0.00,
    created_at DATE
);

CREATE TABLE Games (
    game_id INT AUTO_INCREMENT PRIMARY KEY,
    game_name VARCHAR(100) NOT NULL,
    developer VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    release_date DATE,
    description TEXT
);

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Game_Categories (
    game_id INT,
    category_id INT,
    PRIMARY KEY (game_id, category_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Purchases (
    purchase_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    purchase_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);

CREATE TABLE Reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 10),
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id),
    UNIQUE (user_id, game_id)
);

INSERT INTO Users
(username, email, password, wallet_balance, created_at)
VALUES
('Alex', 'alex@gmail.com', 'pass123', 50.00, '2026-01-10'),
('John', 'john@gmail.com', 'pass456', 100.00, '2026-02-15'),
('Sarah', 'sarah@gmail.com', 'pass789', 25.00, '2026-03-20'),
('David', 'david@gmail.com', 'pass321', 75.00, '2026-04-05'),
('Emma', 'emma@gmail.com', 'pass654', 120.00, '2026-05-12'),
('Michael', 'michael@gmail.com', 'pass987', 80.00, '2026-06-18'),
('Sophia', 'sophia@gmail.com', 'pass111', 45.00, '2026-07-22');

INSERT INTO Games
(game_name, developer, price, release_date, description)
VALUES
('Cyberpunk 2077', 'CD PROJEKT RED', 59.99, '2020-12-09', 'Open world action RPG'),
('Counter-Strike 2', 'Valve', 0.00, '2023-09-27', 'Competitive multiplayer shooter'),
('Stardew Valley', 'ConcernedApe', 14.99, '2016-02-26', 'Farming and simulation game'),
('ELDEN RING', 'FromSoftware', 59.99, '2022-02-25', 'Open world action RPG'),
('Grand Theft Auto V', 'Rockstar Games', 29.99, '2015-04-14', 'Open world action adventure game'),
('Minecraft', 'Mojang Studios', 26.95, '2011-11-18', 'Sandbox survival and building game'),
('The Witcher 3', 'CD PROJEKT RED', 39.99, '2015-05-18', 'Fantasy open world RPG'),
('Portal 2', 'Valve', 9.99, '2011-04-19', 'Puzzle platform adventure game');

INSERT INTO Categories
(category_name)
VALUES
('Action'),
('Adventure'),
('RPG'),
('Shooter'),
('Simulation'),
('Indie'),
('Open World'),
('Puzzle'),
('Survival'),
('Sandbox');

INSERT INTO Game_Categories
(game_id, category_id)
VALUES
(1, 1),
(1, 3),
(1, 7),
(2, 1),
(2, 4),
(3, 5),
(3, 6),
(4, 1),
(4, 2),
(4, 3),
(4, 7),
(5, 1),
(5, 2),
(5, 7),
(6, 9),
(6, 10),
(7, 2),
(7, 3),
(7, 7),
(8, 2),
(8, 8);

INSERT INTO Purchases
(user_id, game_id, purchase_date, amount)
VALUES
(1, 1, '2026-05-01', 59.99),
(1, 2, '2026-05-02', 0.00),
(2, 4, '2026-05-03', 59.99),
(3, 3, '2026-05-04', 14.99),
(4, 1, '2026-05-05', 59.99),
(5, 2, '2026-05-06', 0.00),
(2, 3, '2026-05-07', 14.99);

INSERT INTO Reviews
(user_id, game_id, rating, review_text, review_date)
VALUES
(1, 1, 9, 'Amazing graphics and storyline', '2026-05-10'),
(2, 4, 10, 'Excellent gameplay and world', '2026-05-11'),
(3, 3, 8, 'Very relaxing game', '2026-05-12'),
(4, 1, 9, 'Great open world experience', '2026-05-13'),
(5, 2, 8, 'Good competitive gameplay', '2026-05-14'),
(1, 2, 9, 'Enjoyable multiplayer game', '2026-05-15'),
(2, 3, 9, 'Excellent story and characters', '2026-06-05'),
(3, 4, 10, 'Beautiful world and challenging combat', '2026-06-10');

# Displays all records

SELECT * FROM Users;

SELECT * FROM Games;

SELECT * FROM Categories;

SELECT * FROM Game_Categories;

SELECT * FROM Purchases;

SELECT * FROM Reviews;

# Displays users and their purchased games

select                            
    Users.username,
    Games.game_name,
    Purchases.purchase_date,
    Purchases.amount
FROM Purchases
JOIN Users ON Purchases.user_id = Users.user_id
JOIN Games ON Purchases.game_id = Games.game_id;

# Displays games and their categories

SELECT
    Games.game_name,
    Categories.category_name
FROM Game_Categories
JOIN Games ON Game_Categories.game_id = Games.game_id
JOIN Categories ON Game_Categories.category_id = Categories.category_id;

# Displays game reviews with usernames

SELECT
    Users.username,
    Games.game_name,
    Reviews.rating,
    Reviews.review_text,
    Reviews.review_date
FROM Reviews
JOIN Users ON Reviews.user_id = Users.user_id
JOIN Games ON Reviews.game_id = Games.game_id;

# Calculates average rating for each game

SELECT
    Games.game_name,
    AVG(Reviews.rating) AS average_rating,
    COUNT(Reviews.review_id) AS total_reviews
FROM Games
LEFT JOIN Reviews ON Games.game_id = Reviews.game_id
GROUP BY Games.game_id, Games.game_name;

# Calculates total money spent by each user

SELECT
    Users.username,
    SUM(Purchases.amount) AS total_spent
FROM Users
LEFT JOIN Purchases ON Users.user_id = Purchases.user_id
GROUP BY Users.user_id, Users.username;

# Finds the most expensive games

SELECT
    game_name,
    price
FROM Games
ORDER BY price DESC;

# Finds free games

SELECT
    game_name,
    developer
FROM Games
WHERE price = 0;

# Finds users with wallet balance above 50

SELECT
    username,
    wallet_balance
FROM Users
WHERE wallet_balance > 50;

# Counts total purchases for each game

SELECT
    Games.game_name,
    COUNT(Purchases.purchase_id) AS total_purchases
FROM Games
LEFT JOIN Purchases ON Games.game_id = Purchases.game_id
GROUP BY Games.game_id, Games.game_name
ORDER BY total_purchases DESC;

# Finds the highest-rated games

SELECT
    Games.game_name,
    MAX(Reviews.rating) AS highest_rating
FROM Games
JOIN Reviews ON Games.game_id = Reviews.game_id
GROUP BY Games.game_id, Games.game_name
ORDER BY highest_rating DESC;

# Counts total users, games, purchases and reviews

SELECT
    (SELECT COUNT(*) FROM Users) AS total_users,
    (SELECT COUNT(*) FROM Games) AS total_games,
    (SELECT COUNT(*) FROM Purchases) AS total_purchases,
    (SELECT COUNT(*) FROM Reviews) AS total_reviews;

# Constraints

ALTER TABLE Users ADD CHECK (wallet_balance >= 0);
ALTER TABLE Games ADD CHECK (price >= 0);
ALTER TABLE Purchases ADD UNIQUE (user_id, game_id);

# Indexes

SHOW INDEX FROM Games;
SHOW INDEX FROM Purchases;

# Business logic: Michael buys ELDEN RING

START TRANSACTION;
UPDATE Users SET wallet_balance = wallet_balance - 59.99 WHERE user_id = 6;
INSERT INTO Purchases (user_id, game_id, purchase_date, amount)
VALUES (6, 4, CURDATE(), 59.99);
COMMIT;

# Update

UPDATE Games SET price = 19.99 WHERE game_id = 5;


# Delete

DELETE FROM Reviews WHERE user_id = 3 AND game_id = 4;

# Complex filter: well-rated games with at least 2 reviews

SELECT g.game_name, AVG(r.rating) AS average_rating, COUNT(*) AS total_reviews
FROM Games g
JOIN Reviews r ON g.game_id = r.game_id
GROUP BY g.game_id, g.game_name
HAVING AVG(r.rating) >= 9 AND COUNT(*) >= 2; 


