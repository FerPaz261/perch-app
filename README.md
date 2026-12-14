# Perch

A local-first personal finance app built with Flutter.

Perch helps you keep track of multiple accounts, daily spending, monthly budgets, recurring bills, and savings goals without needing an account or an internet connection.

## Features

- **Multi-currency accounts** — Track checking, savings, cash, and card accounts in `HNL` and `USD` with your own exchange rate.
- **Transactions & transfers** — Log income, expenses, and transfers (including cross-currency transfers) in a monthly ledger with search and filters.
- **Monthly budgets** — Set monthly spending limits per category and see how much room is left.
- **Recurring entries** — Schedule salary, rent, or subscriptions to post automatically or prompt for confirmation when due (including foreign-priced subscriptions).
- **Savings plans** — Set targets with optional target dates and track contributions over time.
- **Stats** — View 6-month income vs. expense trends and category spending breakdowns.
- **Offline & portable** — Everything is stored locally on your device in SQLite, with full JSON export and import.
- **Privacy & themes** — One-tap amount hiding and system/light/dark mode support.

## Free app, optional sync

Perch is free for personal use, source-available, and works completely offline without an account. Optional cloud backup and multi-device sync are offered as a paid service; the sync server is kept in a separate private repository.

## Project structure

- `perch_flutter/` — Flutter app (Android, iOS, Linux, macOS, Windows)
- `perch_logic/` — Pure Dart finance calculations and unit tests
- `perch_client/` — Local SQLite schema, migrations, and sync client models

## Getting started

Requires Flutter `^3.47.0` / Dart `^3.13.0`.

```bash
flutter pub get
cd perch_flutter
flutter run
```

Perch runs locally without a backend. To point it at a sync server, update `perch_flutter/assets/config.json` or pass `--dart-define=SERVER_URL=https://your-server.example/`.

### Running tests

```bash
cd perch_logic && flutter test
cd perch_flutter && flutter test
```

## Contributing

Perch is a personal project shared publicly for personal and non-commercial use. External pull requests are not being accepted right now, though bug reports and personal forks are welcome. See [ROADMAP.md](ROADMAP.md) for what's planned next.

## License

Licensed under the [PolyForm Noncommercial License 1.0.0](LICENSE) — free to use, modify, and share for personal and non-commercial purposes; commercial use is not permitted.

`Required Notice: Copyright 2026 Cristhian Paz (https://www.cfpr.dev)`

Made by [Cristhian Paz](https://www.cfpr.dev).
