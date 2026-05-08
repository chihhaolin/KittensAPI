# Kittens API

A small Ruby on Rails app built as a practice exercise from [The Odin Project](https://www.theodinproject.com/) Ruby on Rails curriculum. The goal is to build a vanilla RESTful resource that serves both an HTML interface and a JSON API.

See [`docs/assignment.md`](docs/assignment.md) for the original assignment, and [`docs/todo.md`](docs/todo.md) for progress tracking.

## What it does

- CRUD interface for managing kittens (`name`, `age`, `cuteness`, `softness`)
- All 7 RESTful actions backed by ERB views, with a shared `_form` partial for new/edit
- Flash messages on create / update / delete, plus form-error feedback
- Cuteness and softness rendered as progress bars on the index and show pages
- _Coming up:_ JSON API on `index` and `show` (Part 2 of the assignment)

## Stack

- Ruby 3.4.6, Rails 8.1
- SQLite + Solid Queue / Solid Cache / Solid Cable
- Propshaft + Importmap (no Node toolchain)

## Getting started

```bash
bin/setup              # install gems, prepare DB, start the server
```

Or step by step:

```bash
bundle install
bin/rails db:prepare
bin/rails db:seed      # 10 example kittens
bin/dev                # http://localhost:3000
```

## Tests & lint

```bash
bin/rails test         # Minitest suite
bin/rubocop            # Omakase style
bin/ci                 # full pre-merge pipeline (style + security + tests)
```

See [`CLAUDE.md`](CLAUDE.md) for architecture notes and more commands.
