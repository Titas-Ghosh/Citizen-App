# Milestone 3: Polish & Advanced Features

## 📝 Overview
Milestone 3 focused on enhancing user engagement and app usability. We introduced a **User Profile** system for account management and an **Interactive Map** to visualize reported issues geographically.

## 🛠️ Technical Implementation

### 1. User Profile & Settings
*   **Profile Screen:** Displays authenticated user details (Name, Email, Photo).
*   **Logout Logic:** 
    *   Securely signs out from both `firebase_auth` and `google_sign_in`.
    *   Clears navigation stack and redirects to Login to prevent back-button access.
*   **Navigation:** Accessible via the App Bar in the Dashboard.

### 2. Interactive Map System
*   **Map Engine:** Integrated `flutter_map` with **OpenStreetMap** (OSM) tiles.
    *   *Decision:* Chosen over Google Maps to avoid API key billing constraints and ensure a 100% free development tier.
*   **Marker System:**
    *   Queries Firestore for all user complaints.
    *   Standardizes Marker rendering (Icon + Label).
    *   Handles missing/null location data gracefully.
*   **Deep Linking:** Tapping a map marker navigates directly to the `ComplaintDetailsScreen`, reusing the existing detail view component.

---

## 🔄 User Flow

### Managing Profile
1.  **Access:** User taps the Avatar icon on Home.
2.  **Review:** User sees their logged-in identity.
3.  **Exit:** User taps "Log Out" -> Returned to Login Screen.

### Visualizing Reports
1.  **Map View:** User selects "Map View" from Home.
2.  **Browse:** User sees pins scattered on the map representing their reports.
3.  **Interact:** User taps a pin ("Pothole") -> Sees the full photo and status.

---

## 📸 Completed Features
*   [x] Profile Screen UI
*   [x] Secure Logout (Firebase + Google)
*   [x] OpenStreetMap Integration
*   [x] Complaint <-> Marker Data Binding
*   [x] Marker Navigation
