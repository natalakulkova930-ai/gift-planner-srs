INSERT INTO Users (username, email) VALUES 
('natalia', 'natalia@example.com');

INSERT INTO Recipients (name, birthday, notes, user_id) VALUES 
('Мама', '1970-05-15', 'Любит книги и цветы', 1),
('Друг Алексей', '1995-11-20', 'Увлекается гаджетами', 1);

INSERT INTO Events (event_name, event_date, recipient_id) VALUES 
('День рождения мамы', '2026-05-15', 1),
('Новый год', '2026-12-31', 2);

INSERT INTO Categories (name, description) VALUES 
('Книги', 'Художественная и профессиональная литература'),
('Электроника', 'Гаджеты, аксессуары');

INSERT INTO Gifts (title, price, status, recipient_id, event_id) VALUES 
('Роман "Мастер и Маргарита"', 1500, 'idea', 1, 1),
('Умные часы', 12000, 'idea', 2, 2);

INSERT INTO Gift_Categories (gift_id, category_id) VALUES 
(1, 1), 
(2, 2);
