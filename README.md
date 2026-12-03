# fitness_Application
Developed for Link Academy certification's exam 

Application that helps people embrace fitness by providing useful indications in order to start and maintain a healtier and more active life depending on their personal goals.

## Run locally

The original MySQL server is no longer reachable, so a `local` profile uses an in-memory H2 database
seeded with all bundled articles (`schema-local.sql`, `data-local.sql`). Requires Java 11+.

```bash
./mvnw spring-boot:run -Dspring-boot.run.profiles=local
```

Then open http://localhost:8080, create an account (password of at least 10 characters) and log in.
Data resets every time the app restarts.
