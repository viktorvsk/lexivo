# Lexivo

A vocabulary trainer for building your own word lists and learning them through spaced repetition.

Add words you come across, **triage** each one (mark it as *known*, *learning*, or *skip*), and then **review** your learning pile and rate how well you recalled each word. Lexivo schedules what to show you next so you spend time on the words that aren't sticking yet.

## Features

- Capture words into a personal list (`/`)
- Triage queue — sweep through new words as *known* / *learning* / *skip* (`/filter`)
- Review session with self-rating to drive spaced repetition (`/review`)
- Installable PWA with a dark, mobile-friendly UI

## Tech

Built on a Rails 8.1 + Hotwire (Turbo/Stimulus) stack with Tailwind v4 / DaisyUI, PostgreSQL, Solid Queue/Cache/Cable, and AnyCable for real-time updates.

## Getting started

```sh
cp env.example .env   # adjust DB / secrets as needed
docker compose up
```

The `setup` container prepares the database and seeds sample data before the app boots. Then open http://localhost:3000.

To run it the plain Rails way instead:

```sh
bin/setup
bin/dev
```
