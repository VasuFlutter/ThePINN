# 📰 ThePINN – News & Community Application

**ThePINN** is a Flutter-based mobile application that connects people with news, regional updates, and community information. It provides a platform for users to explore news, access constituency-related information, manage their profiles, and share public posts.

---

## ✨ Key Features

- 🔐 **User Authentication** – User login and authentication.
- 📰 **News Feed** – Browse news articles and the latest updates.
- 🗂️ **News Management** – Explore and view news content.
- 📝 **Public Pen** – Submit public posts and news contributions.
- 👤 **User Profile** – View and manage user profile information.
- 🗺️ **Interactive Maps** – Explore constituency-related geographical information.
- 📍 **Constituency Mapping** – Display Andhra Pradesh constituency boundaries using GeoJSON data.
- 🌐 **REST API Integration** – Retrieve and manage application data through API services.
- 💾 **Database Integration** – Support local data operations through database services.
- 📱 **Responsive UI** – Flutter-based user interface for mobile devices.

---

## 🛠️ Technologies & Tools

| Category | Technology |
|---|---|
| Framework | Flutter |
| Programming Language | Dart |
| State Management | Provider |
| Architecture | MVVM-style Architecture |
| API Integration | REST APIs |
| Data Handling | JSON |
| Local Database | SQLite |
| Maps & Geographical Data | Maps, GeoJSON |
| Development Environment | Android Studio |
| Version Control | Git & GitHub |

---

## 🏗️ Architecture & Project Structure

The application follows an MVVM-style architecture, using Provider for state management and separating UI, application state, and data operations.

```text
ThePINN/
│
├── android/                 # Android platform configuration
├── ios/                     # iOS platform configuration
├── linux/                   # Linux platform configuration
├── macos/                   # macOS platform configuration
├── web/                     # Web platform configuration
├── windows/                 # Windows platform configuration
│
├── lib/
│   ├── assets/              # GeoJSON and application assets
│   ├── constants/           # Application constants and URLs
│   ├── interfaces/          # Service interfaces
│   ├── models/              # Data models
│   ├── providers/           # State management and UI logic
│   ├── services/            # API and database operations
│   ├── views/               # Application screens
│   └── main.dart            # Application entry point
│
├── test/                    # Application tests
├── pubspec.yaml             # Dependencies and project configuration
├── pubspec.lock             # Locked dependency versions
└── README.md                # Project documentation
```

---

## 🚀 Getting Started

### 📋 Prerequisites

Before running the project, make sure you have:

- Flutter SDK installed.
- Dart SDK installed.
- Android Studio or Visual Studio Code.
- Flutter and Dart extensions.
- An Android emulator or physical Android device.

### 📥 Installation

**1. Clone the repository**

```bash
git clone https://github.com/VasuFlutter/ThePINN.git
```

**2. Navigate to the project directory**

```bash
cd ThePINN
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

---

## ⚙️ API Configuration

The application uses REST APIs to communicate with its backend services.

To configure the API endpoint:

1. Open `lib/constants/url_constants.dart`.
2. Update the API base URL according to your backend environment.
3. Ensure that the backend server is running and accessible before launching the application.

---

## 📦 Build Release APK

To generate an Android release APK, execute:

```bash
flutter build apk --release
```

The generated APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🔄 State Management

The application uses **Provider** for state management.

Provider classes manage application state and coordinate UI updates, helping maintain separation between the presentation layer and data operations.

---

## 🧩 Development Tools

- Android Studio
- Flutter SDK
- Dart
- Git
- GitHub

---

## 👨‍💻 Developer

**Vasu Tatapudi**

Flutter Developer

---

## 📰 ThePINN

**Connecting News, People & Communities.**
