# fitness_Application
Developed for Link Academy certification's exam 

Application that helps people embrace fitness by providing useful indications in order to start and maintain a healtier and more active life depending on their personal goals.

## Run locally

Requires Java 11+. The original MySQL server is no longer reachable, so the `local` profile uses an
H2 database stored on disk in `./data/` (created automatically on first start, ignored by git).

```bash
./mvnw spring-boot:run -Dspring-boot.run.profiles=local
```

Then open http://localhost:8080, create an account (password of at least 10 characters) and log in.
Accounts and saved articles are kept between restarts. Delete the `data/` folder to start fresh.
You can inspect the database at http://localhost:8080/h2-console (JDBC URL `jdbc:h2:file:./data/fitness`, user `sa`, no password).

### Adding articles

Articles live in `src/main/resources/templates/articles/<News|Workouts|Nutrition>/` as HTML fragments,
with a cover image (`.png` or `.svg`) of the same name in `src/main/resources/static/assets/img/articles/`.
After adding one, regenerate the seed data and restart the app:

```bash
python3 tools/generate_seed_data.py
```
