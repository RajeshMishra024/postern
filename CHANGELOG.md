# Changelog

All notable changes are recorded here, newest first. The format follows Keep a Changelog and the versions follow Semantic Versioning.

## [Unreleased]
### Changed
- The Java package and the Maven group are now `io.github.ryzenix` (the GitHub account was renamed).

### Added
- Architecture decision records 0001, 0002, 0003, 0015 and 0016, a decision log and interview notes.
- Docker Compose can run the app together with the database (`--profile app`).

## [0.1.0] - 2026-12-07

### Added
- Spring Boot 4.2 service skeleton on Java 25 with PostgreSQL 17, Flyway and Testcontainers.
- `GET /v1/ping`, request IDs in logs and headers, and RFC 9457 Problem Details errors.
- Architecture tests (ArchUnit), a database smoke test and UTC build settings.
- GitHub Actions CI (`build` and `docker`), Dependabot for Actions and a multi-stage Dockerfile.
- First deployment on Render with a Neon database.