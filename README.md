# 🚧 Citizen App (Road Safety Reporter)

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-Milestone%201%20Complete-success?style=for-the-badge)

**Citizen App** is a community-driven mobile application that empowers users to report road hazards (potholes, damaged roads) directly to authorities. By crowdsourcing data with geolocation and images, we aim to improve urban infrastructure maintenance.

---

## 📱 App Overview

This repository contains the source code for the mobile client. The app connects to a **Firebase Backend** to manage user accounts and secure data storage.

### **Project Status: Milestone 1**
Current focus: **Backend Integration & Authentication**

- [x] **Authentication:** Secure Login and Sign Up via Firebase Auth.
- [x] **Navigation:** Complete routing flow (Auth -> Dashboard).
- [ ] **Reporting:** Camera integration and upload logic (In Progress).
- [ ] **History:** Fetching user reports from Firestore (Planned).

---

## 📸 Screenshots

| Login Screen | Dashboard | Report Issue |
|:---:|:---:|:---:|
| <img src="docs/Login page with google sign in option.png" width="200"> | <img src="docs/Home page.png" width="200"> | <img src="docs/Complaint page.png" width="200"> |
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


🚀 Getting Started
Follow these instructions to run the project locally.

Prerequisites
Flutter SDK installed.

A Firebase Project (You must add your own google-services.json).

Installation
Clone the repository:

Bash

git clone [https://github.com/faizcodebase/irama-app2.git](https://github.com/faizcodebase/irama-app2.git)
cd citizen_app
git checkout dev
Install Dependencies:

Bash

flutter pub get
Firebase Setup (Crucial):

Create a project in Firebase Console.

Download google-services.json (Android) and place it in android/app/.

(If running on Web/iOS, ensure appropriate config files are added).

Run the App:

Bash

flutter run
📄 Documentation
For detailed information on the authentication flow and backend setup, please refer to:

Milestone 1: Authentication Docs