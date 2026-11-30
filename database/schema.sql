PRAGMA foreign_keys = ON;

-- 1. Пользователи (владельцы планировщика)
CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TEXT DEFAULT (datetime('now'))
);

-- 2. Получатели (друзья и родные)
CREATE TABLE Recipients (
    recipient_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    birthday TEXT,
    notes TEXT,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 3. События (День рождения, Новый год и т.д.)
CREATE TABLE Events (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_name TEXT NOT NULL,
    event_date TEXT NOT NULL,
    recipient_id INTEGER NOT NULL,
    FOREIGN KEY (recipient_id) REFERENCES Recipients(recipient_id) ON DELETE CASCADE
);

-- 4. Категории подарков (Книги, Электроника, Handmade)
CREATE TABLE Categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    description TEXT
);

-- 5. Подарки (Основная сущность)
CREATE TABLE Gifts (
    gift_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    price REAL DEFAULT 0,
    status TEXT DEFAULT 'idea' CHECK(status IN ('idea', 'bought')),
    created_at TEXT DEFAULT (datetime('now')),
    recipient_id INTEGER NOT NULL,
    event_id INTEGER,
    FOREIGN KEY (recipient_id) REFERENCES Recipients(recipient_id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES Events(event_id) ON DELETE SET NULL
);

-- 6. Таблица связи M:N для Подарков и Категорий
CREATE TABLE Gift_Categories (
    gift_id INTEGER,
    category_id INTEGER,
    PRIMARY KEY (gift_id, category_id),
    FOREIGN KEY (gift_id) REFERENCES Gifts(gift_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

-- ИНДЕКСЫ ДЛЯ ОПТИМИЗАЦИИ
CREATE INDEX idx_gifts_recipient_id ON Gifts(recipient_id);
CREATE INDEX idx_gifts_status ON Gifts(status);
CREATE INDEX idx_events_date ON Events(event_date);
