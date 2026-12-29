# Urban Atlas · ARA 6099

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Urban Atlas logo">

**Trilingual catalog of the 60xx Neighborhood, City & Urban Life family agents (ara6001–ara6098), with search and theme/role filters.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Trilingual catalog of the 60xx Neighborhood, City & Urban Life family agents (ara6001–ara6098), with search and theme/role filters. The demo is offline and deterministic: same input, same output, every time.

The catalog covers all 98 agents ara6001–ara6098 across 20 themes (My Neighborhood, Urban Transport, City Fairs & Markets, Squares & Parks, Public Services, Housing & Condominium, Local Commerce, Culture in the City, Urban Sport, Safety & Lighting, Cleaning & Collection, Trees & Urban Green, Water & Urban Floods, Neighborhood Schools & Courses, Health in the Neighborhood, Work & Income in the City, Urban History & Heritage, Neighborhood Festivals & Traditions, Walking & Cycling Mobility, Urban Life) and the five roles (Planner, Organizer, Chronicler, Guide, Curator), each linking to its `allyxzs/araNNNN` repository. Search plus theme/role filters and per-theme/per-role counters run entirely in the embedded page; `GET /api/agents` returns the same catalog as JSON.

- Ninety-eight small tools, one neighborhood at a time: search by street-level words or filter by theme and role to find the agent for the job.
- Planner, Organizer, Chronicler, Guide, Curator: the five roles repeat across twenty city themes, so the map is easy to learn and hard to get lost in.
- Every agent is local-first Crystal with the same trilingual promise: English by default, Portuguese and Spanish one tap away, nothing phoning home.
- Everything stays on this device: export a local JSON backup you control; the catalog itself works fully offline.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60990> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Agents in the 60xx family** = `98.0`
- **Agents catalogued** = `98.0`
- **New agents per week** = `1.0`
- **Weeks** = `1.0`

Outputs:

- **Still to catalogue**: `0.0`
- **Needed per week**: `0.0`
- **Projected catalogued**: `98.0`
- **Catalogue coverage (%)**: `100.0`

```console
$ ./bin/ara6099 demo
Urban Atlas
{"agent":"ara6099","name":"Urban Atlas","inputs":[98.0,98.0,1.0,1.0],"result":[0.0,0.0,98.0,100.0]}
$ ./bin/ara6099 calculate 98.0 98.0 1.0 1.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6099","port":60990}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. Planner, Organizer, Chronicler, Guide, Curator: the five roles repeat across twenty city themes, so the map is easy to learn and hard to get lost in.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
