# 🚧 Citizen App 

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-Development-yellow?style=for-the-badge)

**Citizen App** is a community-driven mobile application that empowers users to report road hazards (potholes, damaged roads) directly to authorities. By crowdsourcing data with geolocation and images, we aim to improve urban infrastructure maintenance.

---

## 📱 App Overview

This repository contains the source code for the mobile client. The app is designed to be intuitive and fast, allowing users to report issues in under 30 seconds.

### **Core Features (Milestone 0)**
* **Authentication:** Secure Login and Sign Up screens.
* **Dashboard:** Central hub to view options.
* **Reporting:** Interface to capture photos and describe road damage.
* **History:** View a list of past submitted complaints.

---

## 📸 Screenshots

| Login Screen | Dashboard | Report Issue |
|:---:|:---:|:---:|
| <img src="docs/Login page.png" width="200"> | <img src="docs/Home page.png" width="200"> | <img src="docs/Complaint page.png" width="200"> |
*(Note: Screenshots are stored in the `/docs` folder)*

---

## 📂 Project Structure

The project follows a feature-first architecture for scalability:

```text
lib/
├── main.dart              # Entry point & Theme
├── screens/
│   ├── auth/              # Login & Signup Logic
│   ├── complaint/         # Create & View Complaint Screens
│   └── home/              # Dashboard & History
└── widgets/               # Reusable UI Components
docs/                      # Documentation & Assets