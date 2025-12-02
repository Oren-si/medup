# MedUp ART App (Flutter)

This is a minimal but complete Flutter demo application for ART patients and clinicians.

## Features

- Three roles: **Admin**, **Clinician**, **Patient**
- Admin:
  - Default login: `admin` / `admin123`
  - Registers clinicians by province, district, and facility
  - Views national-level simple statistics
- Clinician:
  - Logs in and registers patients (with ART number) for their facility
  - Updates patient vitals, labs (CD4 & VL) and pharmacy records
- Patient:
  - Logs in and views their health information
  - Sets reminders for taking ARVs
  - Views basic HIV education content in multiple Zambian languages (seeded)
  - Views simple nutrition tips based on Zambian foods

## Getting started

```bash
flutter pub get
flutter run
```

This project uses only `provider` as a dependency for state management and keeps all data in memory (no backend yet). You can later replace the in‑memory providers with real API calls (FastAPI, Django, etc.).
