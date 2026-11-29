# Spendly: personal expense tracker (Flutter)

## Product rules
- Add, edit, delete expenses; 6 fixed categories
- Money is stored as integer cents, never double
- All data stays on the phone (SQLite); no login in v1

## Stack
- Flutter stable, Material via package:material_ui
  (never import package:flutter/material.dart: deprecated)
- State: provider + ChangeNotifier view models (MVVM)
- Database: sqflite behind ExpenseRepository
- Charts: fl_chart

## Structure
- lib/domain/models · lib/data/{services,repositories}
- lib/ui/<feature>/ screen + view model · lib/ui/core shared
- No logic in widgets; widgets only call view models

## Commands
- Run: flutter run · Check: flutter analyze · Test: flutter test

## How to work with me
- I'm a beginner: explain each change simply
- Plan first; one screen per step; no new packages without asking
- After each step: flutter analyze + flutter test must pass
