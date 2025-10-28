# 🏨 Flutter Hotels App

A simple Flutter app that lets users **sign in with Google** and view a **list of hotels**.

---

## 🚀 Features

- Google Sign-In (Firebase Auth)
- List of hotels (local or from API)
- Simple, clean UI

---

## 🛠️ Setup

### 1. Clone the project
```bash
git clone https://github.com/yourusername/flutter_hotels_app.git
cd flutter_hotels_app
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Set up Firebase
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable **Google Sign-In** under *Authentication > Sign-in method*
4. Add your Android and/or iOS app
5. Download and place the config files:
    - `android/app/google-services.json`
    - `ios/Runner/GoogleService-Info.plist`

### 4. Run the app
```bash
flutter run
```

---

## 📁 Folder Structure

```
lib/
├── main.dart
├── models/
├── services/
├── pages/
└── widgets/
```

---

## 🧑‍💻 Author

**Milhim Milhim**  
📧 milhim.a.milhim@gmail.com

---

## 🪪 License

MIT License
