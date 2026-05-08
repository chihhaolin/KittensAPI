# Kittens API

A small Ruby on Rails app built as a practice exercise from [The Odin Project](https://www.theodinproject.com/) Ruby on Rails curriculum. The goal is to build a vanilla RESTful resource that serves both an HTML interface and a JSON API.

See [`docs/assignment.md`](docs/assignment.md) for the original assignment, and [`docs/todo.md`](docs/todo.md) for progress tracking.

## What it does

- CRUD interface for managing kittens (`name`, `age`, `cuteness`, `softness`)
- All 7 RESTful actions backed by ERB views, with a shared `_form` partial for new/edit
- Flash messages on create / update / delete, plus form-error feedback
- Cuteness and softness rendered as progress bars on the index and show pages
- JSON API on `index` and `show` — accessible via `.json` extension or `Accept: application/json`

## Trying the JSON API

```bash
# Browser / curl with .json extension
curl http://localhost:3000/kittens.json
curl http://localhost:3000/kittens/1.json

# Or with the Accept header (the form the assignment uses)
curl -H "Accept: application/json" http://localhost:3000/kittens
```

From a Rails console, using the bundled `httparty` gem:

```ruby
HTTParty.get("http://localhost:3000/kittens", headers: { "Accept" => "application/json" }).parsed_response
```

`create` / `update` / `destroy` are intentionally **not** exposed as JSON — CSRF protection blocks non-browser writes, and the assignment does not require API write support.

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
