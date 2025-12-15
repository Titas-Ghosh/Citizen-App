# Milestone 1: Authentication & Backend Integration

## 📝 Overview
In this milestone, I successfully integrated **Firebase** as the backend service for the Citizen App. The focus was on establishing a secure authentication flow, allowing users to create accounts and log in using their email and password.

## 🛠️ Technical Implementation
* **Backend:** Google Firebase Project initialized.
* **SDKs Integrated:**
    * `firebase_core`: For app initialization.
    * `firebase_auth`: For handling user sessions and credentials.
* **Validation:** Added basic validation to ensure emails are formatted correctly and passwords meet security requirements.

---

## 🔄 User Flow (Authentication)
1.  **Launch:** User opens the app. Also has an option to login with Google.
2.  **Sign Up:** User enters Name, Email, and Password -> Clicks "Register".
3.  **Backend Verification:** App contacts Firebase Auth to create a new user ID (UID).
4.  **Navigation:** On success, user is automatically redirected to the **Home Dashboard**.
5.  **Session:** App remembers the user state (user stays logged in upon restart).

---

## 📸 Verification & Screenshots

### 1. App Interface
| Sign Up Screen | Successful Login (Home) |
| :---: | :---: |
| <img src="Login page with google sign in option.png" width="250"> | <img src="Account Creation proof.png" width="250"> |

### 2. Backend Verification (Firebase Console)
*The screenshot below demonstrates that the user data was successfully received and stored in the Firebase Authentication database.*

![Firebase Console Proof](<Firebase Console.png>)

---
