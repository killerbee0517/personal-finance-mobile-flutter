# Personal Finance Mobile (Flutter)

Android-first offline personal finance tracker with local SQLite, auth guard, module-based tracking, alerts and calculators.

## Login
- Primary: **Continue with Google**
- Optional fallback (admin/local): `admin / admin1234`, `dummy / dummy1234`

Each user gets an isolated local DB file (`tenant` style):
- `personal_finance_mobile_<tenant>.sqlite`

## Features
- Authentication + protected routes
- FD / RD / Loan / Bonds / Equity-MF / EPF / PPF / Insurance / Physical Assets / Incentives / Family modules
- Add/List/Delete flows across modules
- Dashboard aggregation across assets and liabilities
- Persisted alerts (`app_alerts`) + mark-read
- Local notification scheduling from alerts
- Separate calculator pages: FD, RD, SIP, SWP
- Seed/reset data

## Setup (Windows)
1. Flutter SDK in PATH (`D:\tools\flutter\bin`)
2. Android Studio + SDK + emulator installed
3. Android SDK configured (`flutter doctor -v` green)

## Google Sign-In setup (Android)
Current Android app identifiers in this repo:
- Package / Application ID: `com.example.personal_finance_mobile_flutter`
- Debug SHA-1: `EF:A4:8A:10:53:5B:F5:EB:C2:28:1F:D3:E2:06:73:E8:96:C4:5D:C3`
- Debug SHA-256: `78:83:66:0A:E1:40:38:9D:81:4D:4B:E3:E8:E9:4F:CE:AE:91:C5:3C:89:08:D0:DB:8E:5E:1F:5F:12:E5:79:17`

Steps:
1. Create Firebase project (or use existing)
2. Add Android app with package `com.example.personal_finance_mobile_flutter`
3. Add SHA-1 and SHA-256 above
4. Enable Authentication -> Sign-in method -> Google
5. Download `google-services.json`
6. Place it at `android/app/google-services.json`
7. Run:
```powershell
flutter clean
flutter pub get
flutter run -d emulator-5554
```

Note:
- Build is configured to remain local/offline even if `google-services.json` is missing.
- Firebase sign-in linkage activates automatically once config file is added.

## Run
```powershell
cd E:\Project\personal-finance-mobile-flutter
flutter pub get
flutter run -d emulator-5554
```

## Validation commands
```powershell
flutter analyze
flutter test
flutter build apk --debug
```

## Notes for production hardening
- Add remote auth + backend tenant isolation (server-side)
- Encrypt backups and apply key management policy
- Add release signing + CI/CD
- Add module-level integration tests and migration-safe upgrade scripts
