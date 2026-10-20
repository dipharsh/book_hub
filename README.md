<<<<<<< HEAD
# 📚 BookHub

BookHub is a modern, feature-rich Flutter application designed for book lovers, readers, and authors. It provides a seamless e-reader experience with cloud synchronization, user authentication, and a rich library of categorized books.

---

## ✨ Features

- **Authentication:** Secure Google Sign-In and Firebase Auth integration.
- **Dynamic Book Library:** Browse books across various categories (Technology, Motivation, Biography, Knowledge).
- **In-App PDF Reader:** Smooth PDF reading powered by `syncfusion_flutter_pdfviewer` with built-in bookmarking support.
- **Cloud Database & Storage:** Firebase Firestore and Firebase Storage for real-time book management and media uploads.
- **Add New Books:** Upload custom book covers and PDF documents directly to the cloud library.
- **State Management:** Reactive and lightweight state management using GetX.
- **Custom UI / UX:** Elegant Poppins font typography, Lottie animations, and custom theme support.

---

## 🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **State Management & Routing:** GetX (`^4.6.6`)
- **Backend & Cloud Services:** Firebase (Auth, Firestore, Storage)
- **PDF Viewer:** Syncfusion Flutter PDF Viewer (`^23.1.36`)
- **Animations:** Lottie (`^3.1.2`)
- **File & Media Pickers:** `file_picker`, `image_picker`

---

## 📁 Project Structure

```text
lib/
├── Components/       # Reusable UI widgets (Buttons, Cards, TextFields)
├── Config/           # Themes, colors, and message helpers
├── Controller/       # GetX controllers (Auth, Book, PDF, Splash)
├── Models/           # Data models (BookModel)
├── Pages/            # Screen views (Home, BookDetails, BookPages, Profile, AddNewBook, Splash, Welcome)
└── main.java / dart  # App entry point & Firebase initialization
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (`>=3.3.4 <4.0.0`) installed on your machine.
- Dart SDK.
- Android Studio / VS Code with Flutter extensions.

### Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/dipharsh/book_hub.git
   cd book_hub
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   Ensure your `firebase_options.dart` and `android/app/google-services.json` files are properly configured for your Firebase project.

4. **Run the application:**
   ```bash
   flutter run
   ```

---

## 📄 License

This project is private and intended for demonstration purposes.
=======
# book_hub
>>>>>>> f1252f2a56431da9afc2bf23938d71b52d2516df
