# Five-minute pitch and Q&A — Almaty Travel

Adjust the member labels to the actual team members. Every student must speak and explain their own code.

## Pitch (5 minutes)

**0:00–0:30 — Idea and Home (Member 1)**

Hello. Our project is Almaty Travel, a travel agency website. Visitors can explore destinations, compare tours and send a booking request. We built the frontend with HTML, CSS and JavaScript. Our server uses Node.js and Express, and PostgreSQL stores the tours and bookings.

**0:30–1:20 — Tours (Member 2)**

The Tours page loads its cards with `fetch` from `GET /api/tours`. The server reads the tours from the PostgreSQL table. We have twelve sample destinations. Visitors can search by name or region, filter by category and sort by price or name. The JavaScript creates the cards with DOM methods and `textContent`.

**1:20–2:10 — Contact (Member 4)**

The Contact form checks the visitor's name, phone, email, date and number of travellers in the browser. It also has a 300-character counter. After the browser validation, `fetch` sends JSON with POST to `/api/bookings`. The server validates the data again. If a required field is wrong, it returns status 400 and a JSON error. If the data is correct, it saves the booking in PostgreSQL and returns status 201.

**2:10–3:00 — About and Admin (Member 3)**

The admin page has the three required blocks. First, we can see visitor submissions. Second, we can add a tour. Third, we can delete a tour. Adding a tour uses `POST /api/tours`, and deleting uses `DELETE /api/tours/:id`. The admin page is opened directly at `/admin.html`; the assessment says that login is not required. On the About page, we demonstrate the modal and the responsive burger menu.

**3:00–4:30 — Server and database (shared)**

The browser sends HTTP requests to our Express server. Express uses the `pg` package and a Pool to connect to PostgreSQL. The database has two tables: `tours` and `bookings`. We use `SERIAL PRIMARY KEY`, `VARCHAR`, `TEXT`, `INTEGER`, `DATE` and `TIMESTAMP`. We use `NOT NULL` and `CHECK` rules to protect the data. SQL placeholders such as `$1` and `$2` keep visitor input separate from the SQL query and help prevent SQL injection. The database password is stored in `.env`, which is ignored by Git.

**4:30–5:00 — Closing (Member 1)**

The most important thing we learned was how to connect a website, an Express server and a real database. Our data remains saved after the server restarts. Thank you.

## Sample Q&A

**What does `req.params` contain?**

It contains values from the route path. For example, in `DELETE /api/tours/5`, `req.params.id` is `5`.

**What does `req.body` contain?**

It contains the JSON data sent by the browser in a POST request. For example, the new tour fields or the contact form fields.

**Why do we use `$1` and `$2`?**

They are PostgreSQL placeholders. The values are sent separately from the SQL text. This helps prevent SQL injection.

**What is SQL injection?**

It is an attack where someone tries to change an SQL query by entering SQL code as user input. Placeholders help prevent this.

**Why do we validate the form on the server if we already validate it in JavaScript?**

Browser validation can be bypassed. The server must check the data again before saving it.

**What does `await` do?**

It waits for a Promise to finish inside an async function, so we can use the result before continuing.

**Why do we check `response.ok`?**

`fetch` does not automatically throw an error for HTTP 400 or 500. We check `response.ok` to handle unsuccessful responses.

**Where is the database password?**

It is in the local `.env` file. We do not upload `.env` to GitHub. We provide `.env.example` with a fake value.

**What happens if the name is empty?**

The browser shows a validation message. If someone bypasses the browser check, the server returns status 400 with a JSON error.

**What happens if the server is stopped?**

The website cannot load tours or save bookings. The frontend shows an error message. The records already saved in PostgreSQL remain in the database.

**Why do we use two tables?**

The `tours` table stores the tour cards. The `bookings` table stores requests sent by visitors. They have different types of data and different purposes.

**What does status 201 mean?**

The server successfully created a new record.

**What does status 204 mean?**

The server successfully deleted the tour and sends no response body.
