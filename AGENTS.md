# Repository Guidelines

## Project Structure & Module Organization

MailLens is a dependency-free Python 3.10+ CLI. All application code lives in `maillens.py`, including MBOX/ZIP import, SQLite persistence, Ollama requests, validation, statistics, and JSONL export. `README.md` documents supported workflows. Runtime files such as `mail.sqlite3`, SQLite sidecars, and exported `*.jsonl` data are ignored and must not be committed.

If the code grows, extract focused modules into a `maillens/` package and place tests under `tests/`. Keep mail parsing, storage, and model communication separate so each can be tested without Ollama.

## Build, Test, and Development Commands

No build step or third-party Python installation is required.

- `python3 maillens.py --help` checks CLI wiring and lists commands.
- `python3 -m py_compile maillens.py` performs a fast syntax check.
- `python3 maillens.py import /path/to/mail.mbox` imports an MBOX (ZIP files and directories are also supported).
- `python3 maillens.py stats` reports import and analysis status from `mail.sqlite3`.
- `python3 maillens.py analyze --model qwen2.5:7b --limit 10` runs a small local Ollama smoke test.
- `python3 maillens.py export --model qwen2.5:7b --output results.jsonl` exports successful analyses.

Use `--db /tmp/maillens-test.sqlite3` during development to avoid altering real data.

## Coding Style & Naming Conventions

Follow standard Python conventions: four-space indentation, `snake_case` for functions and variables, `UPPER_CASE` for constants, and `CapWords` for classes. Prefer standard-library solutions to preserve the zero-dependency design. Keep user-visible errors concise and never include message bodies or model output in logs. No formatter or linter is configured; keep changes consistent with nearby code and run the syntax check before submitting.

## Testing Guidelines

There is currently no automated test suite. New behavior should include `unittest` tests named `tests/test_<area>.py`; test methods should use `test_<behavior>`. Use temporary directories and synthetic MBOX messages, not personal email archives. Mock Ollama HTTP calls so tests remain local, deterministic, and offline. Run future tests with `python3 -m unittest discover -s tests`.

## Commit & Pull Request Guidelines

Git history is unavailable in this checkout. Use imperative commit subjects such as `Validate private Ollama endpoints`. Pull requests should explain the change, list commands run, note database or prompt-version implications, and link relevant issues. Include sanitized CLI output for workflow changes; never attach Takeout archives, databases, exports, or real message content.

## Security & Data Handling

Treat email as sensitive, untrusted input. Keep Ollama endpoints on localhost or trusted private networks, do not weaken endpoint validation, and preserve prompt-injection boundaries. Do not commit credentials or generated mail data.
