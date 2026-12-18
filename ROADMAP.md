# Roadmap

What's planned next for Perch, grouped roughly by priority rather than fixed dates.

## Up Next

- [x] **Bilingual support (English & Spanish)** — Full `en` and `es` localization with an in-app language switch (System / English / Español), locale-aware dates and spoken screen-reader amounts, localized validation errors, and language-matched starter categories on onboarding.
- [ ] **More currencies** — Expand beyond `USD` and `HNL` to support any ISO 4217 currency with custom exchange rates, making Perch ready for international users out of the box.
- [ ] **Number format selector** — Let users choose their preferred decimal and thousands separators (e.g. `1,250.50` vs `1.250,50`) independently of app language.
- [ ] **App lock** — Optional biometric (fingerprint / Face ID) or PIN lock on launch. Aswell as a setting to start the app either on hiding the money amounts or show them.
- [ ] **Demo** — Contained Demo local account to show how the money, transactions, recurring pays, budgets, stats,and plans are managed. Different to the normal local demo account, just like a tutorial.


## Stability & Polish

- [ ] **Sync hardening** — Clock-skew-safe conflict handling, automatic retry when connectivity returns, full-history account adoption, and automated sync/SQLite test coverage.
- [ ] **Live cross-tab updates** — Refresh Budgets, Plans, and Stats automatically whenever transactions or accounts change, plus app-resume catch-up for local auto-posting recurring rules.
- [ ] **Safer account deletion** — Preserve destination balances on outgoing transfers and clean up linked recurring rules when deleting an account.
- [ ] **Month-end recurrence anchoring** — Keep month-end bills and paydays anchored to their original day (e.g. Jan 31 → Feb 28 → Mar 31) without drifting.

## Capture Speed & Everyday UX

- [ ] **Smart entry defaults** — Remember the last-used account and pre-fill the estimated received amount on cross-currency transfers.
- [ ] **Inline calculator & multi-entry** — Support basic math expressions (`120+45.50`) in the amount field and a "Save & add another" flow.
- [ ] **Undo actions** — Undo snackbar when skipping a due recurring entry or deleting a transaction/contribution.
- [ ] **Global search** — Search across all months by note, category, or amount instead of only the active month.
- [ ] **Balance adjustment (reconciliation)** — One-tap "Adjust balance" to post a balancing entry when real-world cash or bank balances drift.

## Import, Export & Localization

- [ ] **CSV export** — Export monthly or filtered transactions to `.csv` alongside full JSON backups.
- [ ] **Bank statement CSV import** — Import transactions from bank CSV exports with duplicate detection. (perphaps dynamically creating a match for each bank import with an on device AI.)

## Insights, Security & Features

- [ ] **Local bill reminders** — On-device notifications when manual recurring bills or subscriptions are due.
- [ ] **Expanded charts & reports** — Net worth over time, per-account balance history charts, custom date ranges, and per-account filtering in Stats.
- [ ] **Split transactions** — Split a single transaction across multiple categories.
- [ ] **Recurring deductions & custom fields** — Attach itemized recurring deductions or adjustments to entries like salary (e.g. income tax, social security / IHSS, RAP, or pension withholdings, including periodic deductions that apply every N cycles), plus one-time deductions added at confirmation time when accepting a due payment.
- [ ] **Credit card tracking** — Credit limits, statement cycles, due dates, and clearer card-payment tracking.
- [ ] **Account-linked savings plans & budget rollovers** — Optionally tie savings plans to accounts/transfers and allow unused monthly budgets to roll over.
- [ ] **Quick-add widgets & custom illustrations** — Home-screen quick-add shortcuts and custom line-art illustrations for empty states.
- [ ] **Packaged releases** — Signed Android releases (GitHub Releases / Play Store / F-Droid) and desktop builds for Linux, macOS, and Windows.

## Intentionally Out of Scope

- **Automated bank scraping (Plaid, etc.):** Poor coverage outside the US/EU and ongoing third-party fees; manual capture + CSV import fits Perch's local-first approach better.
- **Web client:** Perch is built for native mobile and desktop with on-device SQLite storage.
- **Envelope / zero-based budgeting & investment portfolios:** Perch stays focused on calm monthly budgets, accounts, and savings plans.
