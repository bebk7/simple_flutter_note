# BEB Note 📝

A production-ready, highly scalable, and offline-first cross-platform note-taking application built with Flutter.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Isar](https://img.shields.io/badge/Isar-Database-blue?style=for-the-badge)
![GetX](https://img.shields.io/badge/GetX-State_Management-red?style=for-the-badge)

## 🚀 Features

- **Rich Text Editing**: Advanced text formatting (Bold, Italic, Underline, Lists, Code Blocks) powered by `flutter_quill`.
- **Offline-First Persistence**: Blazing fast local storage using **Isar Database**.
- **Real-time Search**: Instantly search through your notes with reactive filtering.
- **Modern UI/UX**: Premium aesthetic design with a Masonry Grid layout (similar to Google Keep/Notion).
- **Responsive Layout**: Adapts seamlessly to Mobile, Tablet, and Desktop screens.
- **Theming**: Built-in support for Dark and Light modes.

## 🏗️ Architecture

This project strictly adheres to **Clean Architecture** principles to separate business logic from the UI, ensuring scalability and testability.

```text
lib/
├── core/         # Core utilities, constants, theme, and reusable UI components
├── data/         # Data sources (Isar), DTOs, and repository implementations
├── domain/       # Core business logic: Entities, Repository Interfaces, and Use Cases
└── features/     # Presentation layer grouped by feature (UI and Controllers using GetX)
```

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management & DI**: [GetX](https://pub.dev/packages/get)
- **Local Database**: [Isar](https://isar.dev/)
- **Rich Text Editor**: [flutter_quill](https://pub.dev/packages/flutter_quill)
- **UI Components**: `flutter_staggered_grid_view`

## 📦 Getting Started

### Prerequisites
- Flutter SDK (latest stable)
- Dart SDK

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/bebk7/simple_flutter_note.git
   ```
2. Navigate to the project directory:
   ```bash
   cd "BEB note"
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Generate Isar database models:
   ```bash
   dart run build_runner build -d
   ```
5. Run the app:
   ```bash
   flutter run
   ```

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## 📝 License

This project is open-source and available under the MIT License.
