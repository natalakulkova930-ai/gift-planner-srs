# Тестирование API — Gift Planner

## Назначение
Лабораторная работа № 6 адаптирована к фактическому проекту «Планировщик подарков». Структура данных взята из `database/schema.sql`: Users, Recipients, Events, Categories, Gifts и Gift_Categories. Допустимые статусы подарка — `idea` и `bought`.

**Важно:** в репозитории отсутствует серверная реализация REST API. Поэтому маршруты и JSON-ответы в этой работе — согласованный тестовый контракт для Postman Mock Server, а не работающий backend. Авторизация также демонстрационная: таблица Users не содержит паролей.

## Артефакты
- `postman/Gift-Planner-API.postman_collection.json` — коллекция Postman v2.1, запросы, Post-response tests и Examples.
- `postman/Gift-Planner-Local.postman_environment.json` — окружение.
- `docs/api/README.md` — документация.

## Запросы коллекции

### Authentication
- `POST /auth/login?username=natalia` — демонстрационный вход; пример 200 и ошибка 401.

### Gifts Management
- `GET /gifts?recipient_id={id}&status=idea` — список подарков; примеры непустого и пустого списка.
- `POST /gifts` — создание подарка; примеры 201 и ошибка валидации 400.
- `PATCH /gifts/{gift_id}` — частичное обновление, например `status: bought`; примеры 200 и 404.
- `DELETE /gifts/{gift_id}` — удаление; примеры 200 и 404.

Пример тела POST:
```json
{
  "title": "Настольная игра",
  "price": 3200,
  "status": "idea",
  "recipient_id": 1,
  "event_id": 1,
  "category_ids": [1]
}
```

### Recipients and Events
- `GET /recipients?user_id={id}` — получатели пользователя.
- `GET /events?recipient_id={id}` — события получателя.

### Categories
- `GET /categories?include_deleted=false` — категории подарков.

## Переменные окружения
| Переменная | Назначение |
|---|---|
| `base_url` | URL Postman Mock Server |
| `user_id` | ID пользователя |
| `recipient_id` | ID получателя |
| `event_id` | ID события |
| `gift_id` | ID подарка; может обновляться тестами |
| `category_id` | ID категории |
| `auth_token` | демонстрационный токен Login |

## Настройка Mock Server
1. Импортируйте оба JSON-файла из `postman/` в Postman.
2. В меню коллекции выберите **More → Mock collection / Create Mock Server**.
3. Создайте mock server на основе коллекции и сохраните выданный URL в `base_url`.
4. Выберите окружение **Gift Planner Local**.
5. Для воспроизведения нужного ответа выбирайте соответствующий Example запроса.

Postman Mock Server возвращает сохранённые примеры и не выполняет бизнес-логику, не меняет SQLite и не заменяет backend.

## Автоматические проверки
В коллекцию включены Post-response tests: HTTP-статусы, структура JSON, массивы, типы полей и допустимые статусы подарка. Тесты Login и Get All Gifts сохраняют полученные идентификаторы/токен в окружение. Запуск — через **Collection Runner**. Негативные сценарии проверяются выбором Examples с кодами 400, 401 и 404.

## Ограничения
- API-контракт создан для учебного мок-тестирования; реальные маршруты backend ещё не реализованы.
- Login — заглушка, так как схема БД не содержит пароля или сессий.
- Связь подарков и категорий в SQLite реализована через Gift_Categories; для API используется массив `category_ids`.
- Перед интеграцией с backend нужно согласовать реальные URL, авторизацию, коды и формат ошибок.

## Экспорт
Оба JSON-файла можно импортировать в Postman через **Import**. Форматы: Collection v2.1 и Environment.
