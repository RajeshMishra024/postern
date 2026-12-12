# Decision log

Small decisions that do not need a full ADR. Big ones live in `docs/adr/`.

## Milestone M0

| Area | Decision | Why |
| --- | --- | --- |
| License | MIT, copyright Rajesh Mishra | Permissive and familiar to employers |
| Branches | `main` holds releases, `develop` integrates, work happens on `feature/*` and `bugfix/*`; a ruleset protects both long-lived branches | Even a solo project should practise a review-shaped flow |
| Merge methods | Rebase and merge into `develop`; merge commit from `develop` into `main` | Linear feature history; releases keep both branches connected |
| Commits | `type(scope): summary` plus a `Refs:` line | Readable history and changelog |
| Build layout | Aggregator root POM; module `postern-server` | The Spring Boot parent stays in charge of versions |
| Dependencies | Added when the first code needs them | Smaller changes, clear reasons |
| Database in tests | Testcontainers with `postgres:17`, never H2 | Tests use the production engine |
| Schema | Flyway owns it; Hibernate validates only; `open-in-view` is off | No silent schema drift, no lazy loading in the web layer |
| Configuration | Dev credentials only in `application-dev.yml`; production settings come from environment variables | No secrets in Git |
| Request IDs | Accept client IDs of 1 to 64 letters, digits, `.`, `_`, `-`; otherwise generate a UUID | Prevents log injection |
| 500 errors | Generic message plus request ID; details only in the log | No internals leaked |
| Controller tests | Standalone MockMvc | Fast, no application context |
| Architecture tests | ArchUnit 1.5.x; rules for packages that do not exist yet may match nothing | Rules protect packages from the day they appear |
| Time zone | The JVM runs in UTC in tests, the dev server and the image | The PostgreSQL 17 container rejects the legacy name `Asia/Calcutta` |
| Line endings | `.gitattributes` forces LF for the Maven wrapper script | Scripts break with Windows line endings |
| Git settings | `pull.ff only`; VS Code as the commit editor | No surprise merge commits, no Vim |
| CI | `build` and `docker` are required checks; Dependabot updates Actions weekly | Nothing red reaches `develop` or `main` |
| Container | Multi-stage build, JRE-only runtime, non-root user, JVM capped for 512 MB | Small, safer, fits the free host |
| Hosting | Render (app) and Neon (database), Singapore, free plans (ADR 0014) | Free, no database expiry, Docker support |
| Working environment | One reused 2-core GitHub Codespace, stopped after each session | Docker Desktop was too heavy locally; protects free hours |

| Package and group ID | `io.github.ryzenix.postern`, matching the GitHub account | The reverse-domain name follows the account name; renamed before any feature code existed |