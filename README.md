# PityPal

A Flutter mobile app for tracking your gacha wishes, goals and daily tasks, with a dark, easy-on-the-eyes interface.

> Course project: Mobile Development with Lab (PC16)
> Status: Stage 1 prototype

---

## Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Screenshots](#screenshots)
4. [Tech Stack](#tech-stack)
5. [Project Structure](#project-structure)
6. [Getting Started](#getting-started)
7. [Running the App](#running-the-app)
8. [Troubleshooting](#troubleshooting)
9. [Roadmap](#roadmap)
10. [Author](#author)

---

## Overview

PityPal helps players keep track of their wishes (pulls) in one place. Users create an account, log in, record wishes, set goals and check off daily tasks, all from a single bottom-navigation app.

This repository contains the Stage 1 Flutter prototype: the full UI flow and screens.

---

## Features

- **Authentication screens:** log in and sign up
- **Home:** a dashboard overview of your progress
- **Wishes:** a list of recorded wishes
- **Wish form:** add a new wish entry
- **Goals:** set and view your wish goals
- **Dailies:** a daily task checklist
- **Bottom navigation:** switch between the main sections from a shared shell
- **Custom dark theme:** consistent colors and Poppins typography across all screens

> Edit this list to match exactly what your final build does.

---

## Screenshots

Add screenshots to a `screenshots/` folder and link them here.

| Login | Home | Wishes |
| --- | --- | --- |
| ![Login](screenshots/login.png) | ![Home](screenshots/home.png) | ![Wishes](screenshots/wishes.png) |

---

## Tech Stack

| Technology | Purpose |
| --- | --- |
| [Flutter](https://flutter.dev) 3.50 | UI framework |
| [Dart](https://dart.dev) 3.14 | Programming language |
| [material_ui](https://pub.dev/packages/material_ui) | Material Design widgets |
| [google_fonts](https://pub.dev/packages/google_fonts) | Poppins and other fonts |

Tested on the Android emulator (Medium Phone, API 37).

---

## Project Structure

```
flutter_application_1/
├── android/            # Android platform files
├── ios/                # iOS platform files
├── assets/             # Images such as logo.png
├── lib/
│   ├── main.dart       # App entry point
│   ├── theme.dart      # Colors (AppColors), text styles and ThemeData
│   ├── widgets.dart    # Reusable widgets
│   └── screens/
│       ├── login_screen.dart
│       ├── signup_screen.dart
│       ├── main_shell.dart       # Bottom navigation shell
│       ├── home_screen.dart
│       ├── wishes_screen.dart
│       ├── wish_form_screen.dart
│       ├── goal_screen.dart
│       └── dailies_screen.dart
├── web/                # Web platform files
├── windows/            # Windows platform files
├── pubspec.yaml        # Dependencies and asset declarations
└── README.md
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- [Android Studio](https://developer.android.com/studio) with the Android SDK, for the emulator
- [VS Code](https://code.visualstudio.com/) with the **Flutter** and **Dart** extensions (optional but recommended)
- Git

Check that everything is set up:

```bash
flutter doctor -v
```

The **Flutter** and **Android toolchain** sections should show green checkmarks.

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
   cd YOUR-REPO
   ```

2. Install the dependencies:

   ```bash
   flutter pub get
   ```

3. Make sure assets are declared in `pubspec.yaml`:

   ```yaml
   flutter:
     uses-material-design: true
     assets:
       - assets/
   ```

---

## Running the App

1. Start an Android emulator:

   ```bash
   flutter emulators
   flutter emulators --launch <emulator_id>
   ```

2. Run the app:

   ```bash
   flutter run
   ```

The first build takes several minutes while Gradle downloads files. Later builds are much faster.

**Handy commands while the app is running:**

| Key | Action |
| --- | --- |
| `r` | Hot reload |
| `R` | Full restart (use after changing `pubspec.yaml` or assets) |
| `q` | Quit |

---

## Troubleshooting

| Problem | Fix |
| --- | --- |
| Red errors on `StatefulWidget`, `Scaffold` and similar | Make sure `lib/` and `pubspec.yaml` are in the same folder, then run `flutter pub get` and restart the Dart analysis server |
| `Unable to load asset: "assets/logo.png"` | Add `- assets/` under `assets:` in `pubspec.yaml`, check the file name, then do a full restart (`R`) |
| `Mapping values are not allowed here` in `pubspec.yaml` | Fix the YAML indentation. `uses-material-design:` and `assets:` must be in the same column |
| `TextTheme can't be assigned to TextTheme` | Use `package:material_ui/material_ui.dart` instead of `package:flutter/material.dart` in all files (`dart fix --apply` does this) |
| `JDK 17 or higher is required` | Point Flutter to Android Studio's JDK: `flutter config --jdk-dir "C:\Program Files\Android\Android Studio\jbr"` |
| Emulator is slow or won't start | Enable **Windows Hypervisor Platform** in Windows Features and virtualization in the BIOS |

---

## Roadmap

- [ ] Save data locally or connect a backend
- [ ] Real authentication
- [ ] Pity counter and pull statistics
- [ ] Per-game wish tracking
- [ ] Notifications for daily reminders

> Replace this with your actual plans.

---

## Author

**Your Name**
BSIT, National Teachers College

- GitHub: [@your-username](https://github.com/your-username)
