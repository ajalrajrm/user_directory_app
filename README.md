# User Directory App

A Flutter application that fetches and displays user information from the JSONPlaceholder API. The application provides a searchable user directory, detailed user information, proper state management, and a clean, reusable architecture.

---

## Features

- Fetch user data from REST API
- Display user Name, Email, Phone Number, and Company Name
- Search users dynamically by Name or Email
- View detailed user information
- Pull-to-Refresh support
- Loading, Error, Empty, and Success states
- Provider State Management
- Reusable Widgets
- Clean Folder Structure
- Null Safety
- Unit Testing for business logic

---

## Screenshots

### Home Screen

<p align="center">
  <img src="screenshots/home.png" width="300">
</p>

### Search

<p align="center">
  <img src="screenshots/search.png" width="300">
</p>

### User Details

<p align="center">
  <img src="screenshots/details.png" width="300">
</p>

## Folder Structure

```text
lib/
├── models/
│   ├── address.dart
│   ├── company.dart
│   └── user.dart
│
├── providers/
│   └── user_provider.dart
│
├── screens/
│   ├── home_screen.dart
│   └── user_details_screen.dart
│
├── services/
│   └── user_service.dart
│
├── utils/
│   └── user_utils.dart
│
├── widgets/
│   └── user_card.dart
│
└── main.dart
```

---

## Packages Used

- provider
- http

---

## Flutter Version

```bash
flutter --version
```

Example:

```
Flutter 3.35.1
```

---

## API Used

JSONPlaceholder Users API

https://jsonplaceholder.typicode.com/users

---

## Setup Instructions

### 1. Clone the repository

```bash
git clone <repository-url>
```

### 2. Navigate to the project

```bash
cd user_directory_app
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

```bash
flutter run
```

---

## Assumptions

- Internet connection is available.
- JSONPlaceholder API is accessible.
- Flutter SDK is installed.

---

## Bonus Features Implemented

- ✅ Provider State Management
- ✅ Pull-to-Refresh
- ✅ Unit Testing
- ✅ Reusable User Card Widget

---

## Author

**Ajal Raj R M**

Flutter Machine Test Submission