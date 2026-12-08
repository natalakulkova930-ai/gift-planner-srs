# Gift Planner API — Postman Testing

## 1. Purpose

This API testing package adapts Laboratory Work 6 to the existing **Gift Planner** repository. The data model is taken from `database/schema.sql` and sample records from `database/seed_data.sql`.

The database contains Users, Recipients, Events, Categories, Gifts and the many-to-many relation Gift_Categories. Gift status is restricted to `idea` or `bought`.

**Backend status:** this repository currently contains the database schema and a client-side application, but no implemented REST server. The endpoints and response bodies in this package therefore define a learning/testing contract for Postman Mock Server. A mock response does not execute SQL or persist changes.

## 2. Included files

- `postman/Gift-Planner-API.postman_collection.json` — Postman Collection v2.1 with requests, JavaScript Post-response tests and saved response examples.
- `postman/Gift-Planner-Local.postman_environment.json` — Postman environment variables.
- `docs/api/README.md` — this guide.

## 3. Collection structure and endpoints

### Authentication
- `POST /auth/login?username=natalia` — demo login for mock testing. The database schema has no password field or session table, so this is not production authentication.

Example request:
```json
{"username":"natalia","password":"testpass123"}
```

### Gifts Management
- `GET /gifts?recipient_id={id}&status=idea` — filter gifts by recipient and status.
- `POST /gifts` — create a gift.
- `PATCH /gifts/{gift_id}` — partially update a gift (e.g. mark as bought).
- `DELETE /gifts/{gift_id}` — delete a gift.

Example create body:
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
- `GET /recipients?user_id={id}` — recipients belonging to a user.
- `GET /events?recipient_id={id}` — events for a recipient.

### Categories
- `GET /categories` — available gift categories.

## 4. Environment variables

| Variable | Purpose |
|---|---|
| `base_url` | Postman Mock Server URL |
| `user_id` | Sample user id |
| `recipient_id` | Sample recipient id |
| `event_id` | Sample event id |
| `gift_id` | Gift id used in update/delete requests |
| `created_gift_id` | Id returned by Create Gift |
| `category_id` | Sample category id |
| `auth_token` | Demo token returned by Login |

After creating a Mock Server, replace `YOUR_MOCK_ID` in `base_url` with the URL assigned by Postman. Select the **Gift Planner Local** environment.

## 5. Create a Postman Mock Server

1. Import the collection and environment JSON files from `postman/`.
2. Open the collection menu and choose **More → Mock collection** (or **Create Mock Server**, depending on the Postman version).
3. Select the imported Gift Planner API collection.
4. Give the mock server a descriptive name, for example **Gift Planner Mock Server**.
5. Enable saving the mock URL to an environment variable if Postman offers this option.
6. Create the mock server, copy its URL into the environment variable `base_url`, and select **Gift Planner Local**.
7. For each request, select the saved Example that represents the desired response. Mock servers return saved examples; they do not implement application logic.

## 6. Saved response examples

The collection includes success and error examples:
- Login: 200 success, 401 invalid credentials.
- Get All Gifts: 200 with gifts, 200 empty list.
- Create Gift: 201 created, 400 validation error, 409 conflict.
- Update Gift: 200 updated, 404 not found.
- Delete Gift: 200 deleted, 404 not found.
- Get Recipients, Get Events and Get Categories: 200 success responses.

## 7. Automated Post-response tests

JavaScript tests are attached to the requests. They check:
- HTTP status codes;
- JSON response structure and expected arrays;
- required field types;
- allowed gift statuses (`idea`, `bought`);
- presence of success messages.

The Login test saves `auth_token` and `user_id`. Get All Gifts saves the first returned `gift_id`. Create Gift saves `created_gift_id` and updates `gift_id`.

Run the collection with **Collection Runner**. To test negative cases, choose the relevant saved Example (401, 400, 409 or 404) for the request. A test written for a success response will intentionally fail against an error example; this confirms the status assertion detects the error.

## 8. Data model notes and limitations

- Gift status values must be `idea` or `bought`, matching the SQL CHECK constraint.
- Gift categories are connected through `Gift_Categories`; the API contract accepts `category_ids` and maps them to that relation.
- A gift belongs to a recipient; an optional event may be linked to it.
- Login is a mock-only placeholder because the current Users table stores username and email but no password.
- The mock server does not read from or write to the SQLite database. A real backend must be implemented and the contract adjusted before production integration.

## 9. Export

The collection is exported as **Postman Collection v2.1** and the environment as **Postman Environment**. Both files can be imported using Postman's **Import** action.
