# 0014. Host on Render (app) and Neon (database), both on free plans

- Status: accepted
- Date: 2026-12-06

## Context

Postern needs a public URL for the portfolio, at no cost, running a Docker image with
PostgreSQL 17. The free plan must not expire, and a credit card should not be required.

## Options considered

- Render web service + Render Postgres: the free database expires after 30 days.
- Koyeb: the free plan is closed to new accounts since February 2026.
- Google Cloud Run + Neon: technically the best, but needs a billing account and card.
- Fly.io: the new free plan asks for a card after a short trial.
- Render web service + Neon Postgres: free, no database expiry, Docker supported.

## Decision

Run the container on a Render free web service and use a Neon free PostgreSQL project,
both in the Singapore region. Configuration comes only from environment variables
(twelve-factor), so moving to Cloud Run or another host later means changing settings,
not code.

## Consequences

- The free web service sleeps after 15 idle minutes; the first request can take about
  a minute. The README says so.
- The free instance has 512 MB RAM and a fraction of a CPU, so the JVM is capped
  (see the Dockerfile) and the pool is small (application-prod.yml).
- Neon suspends an idle database after 5 minutes; the connection pool recycles
  connections every 4 minutes.
- Revisit if the project needs always-on availability: move to Cloud Run.