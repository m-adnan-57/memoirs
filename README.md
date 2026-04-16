# BlogSpace — Flutter Blog App

A full-featured mobile blog management app built with Flutter and SQLite.

## ✨ Features

| Feature | Description |
|---|---|
| 🎬 Splash Screen | Animated logo with fade + scale effects, auto-navigates to Login |
| 🔐 Authentication | Login & Signup with SQLite-backed user storage |
| 📰 Post Feed | Dashboard showing all posts with image, title, description, date |
| ✏️ Create Post | Add title, content, and cover image (camera or gallery) |
| 📝 Edit Post | Update any post's title, content, or image |
| 🗑️ Delete Post | Delete posts with a confirmation dialog |

## 📂 Project Structure

```
lib/
 ┣ screens/
 ┃ ┣ splash_screen.dart       # Animated splash with auto-navigation
 ┃ ┣ login_screen.dart        # Email + password login
 ┃ ┣ signup_screen.dart       # Name + email + password registration
 ┃ ┣ home_screen.dart         # Post feed with edit/delete actions
 ┃ ┣ create_post_screen.dart  # New post form with image picker
 ┃ ┗ edit_post_screen.dart    # Edit existing post
 ┣ services/
 ┃ ┗ db_service.dart          # SQLite singleton (users + posts CRUD)
 ┣ models/
 ┃ ┣ user_model.dart          # User data model
 ┃ ┗ post_model.dart          # Post data model with copyWith
 ┗ main.dart                  # App entry point with theme config
```

## 🗄️ Database Schema

### Users Table
| Column | Type | Notes |
|---|---|---|
| id | INTEGER | Primary key, auto-increment |
| name | TEXT | Full name |
| email | TEXT | Unique |
| password | TEXT | Plain text (hash in production) |

### Posts Table
| Column | Type | Notes |
|---|---|---|
| id | INTEGER | Primary key, auto-increment |
| title | TEXT | Post title |
| description | TEXT | Post content |
| image | TEXT | File path (nullable) |
| date | TEXT | ISO 8601 timestamp |
| userId | INTEGER | Foreign key → users.id |

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0

### Installation

```bash
# 1. Get dependencies
flutter pub get

# 2. Create the assets directory
mkdir -p assets/images

# 3. Run the app
flutter run
```

### Android Permissions
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
```

### iOS Permissions
Add to `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>Used to capture post cover images</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Used to select post cover images</string>
```

## 📦 Dependencies

```yaml
sqflite: ^2.3.0        # SQLite database
path: ^1.8.3           # Path utilities for DB location
image_picker: ^1.0.4   # Camera & gallery access
intl: ^0.18.1          # Date formatting
```

## 🎨 Design

- Primary color: `#6C63FF` (Purple)
- Material Design 3
- Clean card-based post feed
- Gradient splash screen
- Smooth page transitions
