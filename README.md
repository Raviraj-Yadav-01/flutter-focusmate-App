
# FocusMate - Task Management App

A professional-grade Flutter To-Do application demonstrating **Clean Architecture**, **BLoC State Management**, and **REST API Integration**. This project was built to showcase scalable code practices and a polished user experience.

---

## 🚀 Key Features

* **Authentication**: Secure login and session management using DummyJSON Auth API.
* **Task CRUD**: Complete Create, Read, Update, and Delete operations synchronized with a REST backend.
* **State Management**: Implemented using the **BLoC (Business Logic Component)** pattern for predictable state transitions.
* **Global Provider**: TaskBloc is provided globally at the app root for seamless data access across screens.
* **Persistence**: User sessions are maintained using `shared_preferences`.
* **Modern UI**: Clean, responsive design featuring gradients, custom input styling, and real-time task status updates.

---

## 🛠️ Tech Stack & Packages

* **Flutter & Dart**: Core framework.
* **flutter_bloc**: For state management.
* **http**: For handling REST API requests.
* **shared_preferences**: For local token storage.
* **intl**: For date and time formatting.

---

## 📁 Project Structure

```text
lib/
├── bloc/           # TaskBloc, Events, and States
├── models/         # Data Models (Task Model)
├── services/       # API Service (Networking)
├── screens/        # UI Screens (Login, Register, List, AddTask)
└── main.dart       # Entry point with Global BlocProvider


🔑 Testing Credentials
This app utilizes the DummyJSON API. Please note that while registration is successful, DummyJSON does not persist new users permanently on their server. For a successful login experience, please use the following static test credentials:


Field,Value
Username,emilys
Password,emilyspass

Note: You can also use kminchelle with password 0lelalR.

⚙️ Installation & Setup

git clone <your-repo-link>
git clone <your-repo-link>

Install dependencies:
flutter pub get

Run the app:
flutter run


Implementation Details
Safe API Handling: The ApiService includes robust error handling to prevent null pointer exceptions and manage network failures gracefully.

Real-time Updates: The UI reacts instantly to BLoC state changes, providing a smooth "app-like" feel even with asynchronous data.

User Experience: Added a Splash Screen to handle auto-login logic, checking for existing tokens before navigating to the login screen.

Developed by: RaviRaj Kumar Yadav
