# Final project verification notes

The project source was updated to match the lecturer's Final Assessment Requirements.

## Static checks performed

- `server.js`, `setup.js` and every frontend JavaScript file pass `node --check`.
- The server source contains exactly the five required API route definitions: GET and POST `/api/tours`, DELETE `/api/tours/:id`, POST and GET `/api/bookings`.
- The final schema defines only `tours` and `bookings`; the upgrade removes the optional `accounts` table and its booking reference without deleting existing tour or booking rows.
- All SQL statements that use visitor values use PostgreSQL placeholders.
- The contact form keeps client-side validation and sends JSON to the booking route.
- The admin page contains the three rubric blocks: visitor submissions, add a tour and delete a tour.
- The existing page-specific JavaScript remains separate: home, tours, about, contacts, with shared theme/navigation scripts.

## Required manual checks before submission

Run `START.bat` on the team's Windows laptop with PostgreSQL installed. Then:

1. Check that `GET /api/tours` returns 12 rows on a fresh database.
2. Send an empty booking request and confirm status 400 with JSON.
3. Submit a valid request from Contact and confirm it appears in Admin.
4. Add a tour in Admin and confirm it appears in Tours.
5. Delete the added tour and confirm it disappears from Tours.
6. Restart the server and confirm that the saved records remain.
7. Test all pages at 375px and check DevTools Console for red errors.

A full live PostgreSQL and Windows browser run was not available in this packaging environment. Complete the manual checks above on the team's computer and update this file with the actual results before submission.
