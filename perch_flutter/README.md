# perch_flutter

Flutter client for **Perch**, a local-first personal finance app with multi-currency accounts, budgets, recurring entries, savings plans, and optional cloud sync.

## Running locally

From the repository root:

```bash
flutter pub get
cd perch_flutter
flutter run
```

Perch works completely offline on-device without a backend. To connect to a sync server, set `apiUrl` in `assets/config.json` or pass `--dart-define=SERVER_URL=https://your-server.example/`.

## Testing

```bash
cd perch_flutter
flutter test
```
