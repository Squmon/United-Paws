# United Paws

A mobile application for the pet owner community. United Paws brings together people, helps find like-minded individuals, share experiences, and coordinate meetings on an interactive map.

## Description

United Paws is a social application that provides a platform for pet owners to:

- Create profiles and share information about their pets
- View posts and comments from the community
- Find other pet owners on an interactive map
- Maintain contacts and communicate with other community members
- Organize meetings and events

## Features

- **Authentication** — user registration and login
- **User Profile** — manage personal data and pet information
- **Map** — interactive map showing the locations of other users
- **Posts** — create and view community posts
- **Contacts** — manage a list of contacts with other users
- **Create Posts** — publish new posts with information and photos

## Requirements

- Flutter SDK: >= 2.19.2
- Dart SDK: >= 2.19.2
- Android 5.0+ or iOS 11.0+

## Installation

### Prerequisites

1. Install [Flutter](https://flutter.dev/docs/get-started/install)
2. Get dependencies:

```bash
flutter pub get
```

### Running the Application

For Android:
```bash
flutter run
```

For iOS:
```bash
flutter run -d ios
```

## Dependencies

Main project dependencies:

- **flutter** — framework for mobile application development
- **geolocator** (^9.0.2) — device location determination
- **yandex_mapkit** (^3.2.0) — Yandex Maps integration

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── routes_module.dart        # Route configuration
├── global_module.dart        # Global variables and modules
├── data_base_interface.dart  # Database interface
└── map_interface.dart        # Map interface
```

## Architecture

The application uses:

- **Material Design** for UI components
- **Navigation routing** for screen transitions
- **Interfaces** for abstracting database and map logic
- **Dark Theme** as the primary design theme

## Development

### Route Structure

The application uses the following routes:

| Route | Description |
|-------|-------------|
| `/` | Main screen |
| `/home` | Home screen |
| `/authorization` | Login screen |
| `/registration` | Registration screen |
| `/profile` | User profile |
| `/map` | Interactive map |
| `/posts` | Posts feed |
| `/contacts` | Contacts list |
| `/newpost` | Create new post |

### Build

To create release versions:

```bash
flutter build apk          # Android APK
flutter build aab          # Android App Bundle
flutter build ios          # iOS
```
