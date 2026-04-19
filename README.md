# Project Documentation: Multi-App Flutter Project

This repository is a collection of several Flutter applications and modules, all contained within a single project. Each application demonstrates different features, ranging from simple UI basics to complex integration with Firebase and REST APIs.

## 📋 Table of Contents
1. [How to Run Every App Separately](#-how-to-run-every-app-separately)
2. [Project Structure](#-project-structure)
3. [Global Setup & Technologies](#-global-setup--technologies)
4. [Getting Started](#-getting-started)

---

## 🚀 How to Run Every App Separately

The project uses a single entry point: `lib/main.dart`. To run a specific application, you need to modify the `home` property or the `startWidget` logic in `lib/main.dart`.

### 1. Shop App
A full e-commerce application with Onboarding, Login, and a Home Layout.
- **Entry Widget**: `OnBoardingScreen()`, `ShopLoginScreen()`, or `ShopLayout()`
- **How to enable**: In `lib/main.dart`, set `widget = ShopLayout();` (if logged in) or `widget = OnBoardingScreen();`.
- **Features**: API integration (Dio), Authentication, Home/Categories/Favorites/Settings.

### 2. Social App
A social media platform implementation using Firebase.
- **Entry Widget**: `SocialLayout()` or `SocialLoginScreen()`
- **How to enable**: In `lib/main.dart`, current logic handles this via `uId` check. Set `widget = SocialLayout();`.
- **Features**: Firebase Auth, Firestore, Firebase Messaging, Real-time updates.

### 3. News App
A modern news application fetching data from a News API.
- **Entry Widget**: `NewsLayout()`
- **How to enable**: In `lib/main.dart`, import `package:test_app/layout/NewsLayout/news_layout.dart` and set `widget = NewsLayout();`.
- **Features**: Multi-category news (Business, Science, Sports), Theme switching (Dark/Light), WebView.

### 4. Todo App
A task management application using local storage.
- **Entry Widget**: `TodoLayout()`
- **How to enable**: In `lib/main.dart`, set `widget = TodoLayout();`.
- **Features**: SQLite (sqflite) database, BLoC state management, Bottom Sheet tasks.

### 5. BMI Calculator
A health tool for calculating Body Mass Index.
- **Entry Widget**: `BmiScreen()`
- **File**: `lib/Modules/Bmi_app/Bmi/bmi_screen.dart`
- **How to enable**: In `lib/main.dart`, import `package:test_app/Modules/Bmi_app/Bmi/bmi_screen.dart` and set `widget = BmiScreen();`.
- **Features**: Custom UI, Logic calculations, Result screen.

### 6. Basics / Learning Modules
Small screens for learning Flutter basics.
- **Counter**: `CounterScreen()` (File: `lib/Modules/basics_app/Counter/counter_screen.dart`)
- **Messenger**: `MessengerScreen()` (File: `lib/Modules/basics_app/Messanger/messanger_screen.dart`)
- **Login**: `LoginScreen()` (File: `lib/Modules/basics_app/Login/login_screen.dart`)
- **Users**: `UsersScreen()` (File: `lib/Modules/basics_app/Users/users_screen.dart`)
- **How to enable**: In `lib/main.dart`, import the respective file and set `widget = CounterScreen();` (or other).

### 7. Notifications Module
A simple screen to demonstrate notification UI or logic.
- **Entry Widget**: `NotficationScreen()`
- **File**: `lib/Modules/Notifcations/notfication_screen.dart`
- **How to enable**: In `lib/main.dart`, import the file and set `widget = NotficationScreen();`.

---

## 📂 Project Structure

- **`lib/Modules/`**: Contains the main functional modules/apps (Bmi, Shop, Social, News, etc.).
- **`lib/layout/`**: Contains the primary layout scaffolds for complex apps (BottomNav, Drawers).
- **`lib/shared/`**: Contains reusable components, constants, styles, and network helpers.
    - `network/remote/`: Dio configuration for APIs.
    - `network/local/`: CacheHelper for SharedPreferences.
    - `styles/`: Themes and Color constants.
    - `cubit/`: Global AppCubit for theme/language state.
- **`lib/models/`**: Data models for API responses and Firebase documents.

---

## 🛠️ Global Setup & Technologies

1. **State Management**: [Flutter BLoC](https://pub.dev/packages/flutter_bloc) is used throughout the project for clean architecture and state separation.
2. **Networking**: [Dio](https://pub.dev/packages/dio) is utilized for all REST API calls.
3. **Database**: [sqflite](https://pub.dev/packages/sqflite) for local data persistence (Todo App).
4. **Backend**: [Firebase](https://firebase.google.com/) (Auth, Cloud Firestore, Messaging) is used for the Social application.
5. **UI Components**:
    - `smooth_page_indicator` for onboarding.
    - `fluttertoast` for notifications.
    - Custom themes (Light/Dark) defined in `lib/shared/styles/themes.dart`.

## 📦 Getting Started

1.  **Clone the project**: `git clone <repo_url>`
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run the app**:
    ```bash
    flutter run
    ```
    *(Remember to adjust `lib/main.dart` to open the specific application you want to test)*
