# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Status

Rails 8.1 / Ruby 3.4.6 app, generated as a full Rails app (with views, Hotwire, Propshaft, Importmap) — **not** `rails new --api`. The project is a practice exercise from The Odin Project; assignment lives in `docs/assignment.md`, progress tracker in `docs/todo.md`.

**Domain:** single `Kitten` resource (`name`, `age`, `cuteness`, `softness`) with all 7 RESTful actions and ERB views. Both parts of the assignment are complete: Part 1 (HTML CRUD with flash and form errors) and Part 2 (JSON API on `index` / `show` via `respond_to`, with `httparty` available for console smoke-tests). `create` / `update` / `destroy` are intentionally HTML-only — CSRF blocks JSON writes and the assignment does not require them.

Seed data: `bin/rails db:seed` loads 10 example kittens (idempotent via `find_or_create_by!`).

## Common commands

```bash
bin/setup                  # bundle install + db:prepare + clear logs/tmp, then exec bin/dev
bin/setup --skip-server    # same, but don't boot a server (used by CI)
bin/dev                    # start the dev server (delegates to bin/rails server)

bin/rails test                              # run the Minitest suite (parallelized: workers = CPU count)
bin/rails test test/models/foo_test.rb      # run a single file
bin/rails test test/models/foo_test.rb:42   # run the test at line 42
bin/rails test:system                       # Capybara/Selenium system tests (not in CI by default)

bin/rubocop                # lint (rubocop-rails-omakase ruleset; see .rubocop.yml)
bin/rubocop -A             # auto-fix
bin/brakeman               # static security scan
bin/bundler-audit          # gem CVE audit
bin/importmap audit        # JS dependency vuln audit

bin/ci                     # full CI pipeline (style + 3 security scans + tests + seed replant)
```

`bin/ci` is the canonical pre-merge check; it runs the same steps as `.github/workflows/ci.yml`. Definition lives in `config/ci.rb` (uses `ActiveSupport::ContinuousIntegration`) — edit there to add/remove steps.

## Architecture notes specific to this stack

**"Solid Trifecta" + SQLite, no Redis.** Rails 8 defaults: `solid_queue` (Active Job), `solid_cache` (Rails.cache), `solid_cable` (Action Cable) all back onto SQLite. Production uses **four separate SQLite databases** (primary, cache, queue, cable) — see `config/database.yml`. Each has its own migrations path (`db/cache_migrate`, `db/queue_migrate`, `db/cable_migrate`); only the primary uses `db/migrate`. Schemas for the auxiliary DBs are checked in as `db/{cache,queue,cable}_schema.rb`. When adding a migration, target the right database (`bin/rails g migration ... --database=queue` etc.) or it will land in the primary.

**Asset pipeline = Propshaft + Importmap (no Node, no bundler).** JS dependencies are pinned in `config/importmap.rb` and served as ESM directly to the browser. There is no `package.json`, no webpack, no esbuild. To add a JS package: `bin/importmap pin <name>`. CSS goes through Propshaft (no Sprockets).

**Hotwire (Turbo + Stimulus) is wired up by default.** If this project will become a JSON API only, Turbo/Stimulus/Jbuilder/views can be removed — but they are present today.

**Deployment via Kamal + Thruster.** `config/deploy.yml` and `.kamal/` configure container deploys; `bin/thrust` fronts Puma in the Docker image (HTTP caching, compression, X-Sendfile). The `Dockerfile` is production-only — for containerized dev, use Dev Containers, not this Dockerfile.

**Lint baseline is Omakase.** `.rubocop.yml` inherits `rubocop-rails-omakase` — match its style (double quotes, no frozen-string-literal magic comments, etc.) rather than introducing a different convention. Add house-style overrides in `.rubocop.yml`, don't fight the gem.

**Autoload.** `config/application.rb` autoloads `lib/` except `lib/assets` and `lib/tasks`. Add other non-Ruby `lib/` subdirs to the ignore list when creating them.

**Secrets.** `config/credentials.yml.enc` is the encrypted store; `config/master.key` is gitignored and required to decrypt. Use `bin/rails credentials:edit` to modify.
