# 🚧 Citizen App (Road Safety Reporter)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-Milestone%202%20Complete-success?style=for-the-badge)

**Citizen App** is a community-driven mobile application that empowers users to report road hazards (potholes, damaged roads) directly to authorities. By crowdsourcing data with geolocation and images, we aim to improve urban infrastructure maintenance.

---

## 📱 App Overview

This repository contains the source code for the mobile client. The app connects to a **Firebase Backend** to manage user accounts and secure data storage.

### **Project Status: Milestone 2**
Current focus: **Complaint Registration & History (Base64 Storage Workaround)**

- [x] **Authentication:** Secure Login and Sign Up via Firebase Auth (Email/Google).
- [x] **Navigation:** Complete routing flow (Auth -> Dashboard).
- [x] **Reporting:** Camera integration, Location fetching, and Base64-to-Firestore storage.
- [x] **History:** Real-time list of user reports with status tracking.
- [ ] **Profile:** User settings and logout (Planned).

---

## 📸 Screenshots

| Login Screen | Dashboard | Report Issue |
|:---:|:---:|:---:|
| <img src="docs/Login page with google sign in option.png" width="200"> | <img src="docs/Home page.png" width="200"> | <img src="docs/Complaint Creation Page.png" width="200"> |
*(Note: Screenshots are stored in the `/docs` folder)*

---

## 📂 Project Structure

The project follows a feature-first architecture for scalability:

```text
lib/
├── main.dart              # Entry point & Theme
├── screens/
│   ├── auth/              # Login & Signup Logic (Connected to Firebase)
│   ├── complaint/         # Create & View Complaint Screens
│   └── home/              # Dashboard & History
└── widgets/               # Reusable UI Components
docs/                      # Documentation & Assets


## 🚀 Getting Started

Follow these instructions to set up and run the project locally.

### 📋 Prerequisites

Before you begin, ensure you have the following installed:
* **Flutter SDK** (Latest stable version)
* **A Firebase Project** (You will need to generate your own `google-services.json`)

---

### 🛠️ Installation

**1. Clone the repository**

```bash
# Clone the repo into a folder named 'citizen_app'
git clone [https://github.com/faizcodebase/irama-app2.git](https://github.com/faizcodebase/irama-app2.git) citizen_app

# Navigate into the project directory
cd citizen_app

# Switch to the development branch
git checkout dev

**2. Install Dependencies**

```bash
flutter pub get


***3. Firebase Setup (Crucial)***

[!IMPORTANT] This step is required to run the app.

Create a new project in the Firebase Console.

Download the google-services.json file (for Android).

Place the file in the android/app/ directory of this project.

If running on Web or iOS, ensure the appropriate firebase_options.dart or GoogleService-Info.plist files are added.

▶️ Run the App
Once the setup is complete, run the application using:

```bash
flutter run
```

---

## 📄 Documentation
For detailed information on the authentication flow and backend setup, please refer to:

[🔐 Milestone 1: Authentication Docs](docs/milestone_1.md)
|
[📸 Milestone 2: Complaint Core Features](docs/milestone_2.md)