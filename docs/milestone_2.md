# Milestone 2: Core Complaint Features

## 📝 Overview
In this milestone, we implemented the core functionalities of the Citizen App: **Complaint Registration** and **Complaint History**. This enables users to actively report civic issues with photographic evidence and precise location data, and track their submissions in real-time.

## 🛠️ Technical Implementation

### 1. Complaint Registration
*   **Camera Integration:** Uses `image_picker` to capture photos directly from the device camera.
    *   *Optimization:* Images are automatically resized (max width 600px) and compressed (quality 50%) to ensure efficiency.
*   **Location Services:** Uses `geolocator` to fetch the user's high-accuracy GPS coordinates (Latitude/Longitude) at the time of submission.
*   **Data Storage (Workaround):** Due to current cloud billing constraints preventing standard Storage buckets:
    *   Images are converted to **Base64** strings (`dart:convert`).
    *   The Base64 string is stored directly in the Firestore document's `imageUrl` field.
*   **User Identification:** Captures `userId`, `userEmail`, and `userName` (from Firebase Auth) to tag each complaint.

### 2. Complaint History & Details
*   **Real-time Database:** Uses **Cloud Firestore** to store complaint records.
*   **Live Updates:** Implemented `StreamBuilder` to listen to the `complaints` collection. New submissions appear instantly without refreshing.
*   **Indexing:** Configured a composite **Firestore Index** to support complex querying:
    *   Filter by `userId` (Ascending)
    *   Sort by `timestamp` (Descending)
*   **Details View:** A dedicated screen renders the full details, decoding the Base64 image back into a visual format (`Image.memory`).

---

## 🔄 User Flow

### Reporting an Issue
1.  **New Complaint:** User taps the button on the Dashboard.
2.  **Capture:** User takes a photo of the reported issue.
3.  **Locate:** User taps "Update" to fetch GPS coordinates.
4.  **Describe:** User selects a category (e.g., Pothole) and adds a description.
5.  **Submit:** Data is validated and sent to Firestore. User receives a success snackbar.

### Viewing History
1.  **My History:** User navigates to the History tab.
2.  **List View:** App fetches all complaints submitted by the current user, ordered by newest first.
3.  **Status Check:** Each item shows a status chip (e.g., "Pending", "Resolved").
4.  **Deep Dive:** Tapping an item opens the **Details Screen** with the full-resolution photo and complete report data.

---

## 📸 Completed Features
*   [x] Camera Access & Image Optimization
*   [x] GPS Location Fetching
*   [x] Firestore Database Structure (`complaints` collection)
*   [x] Base64 Image Handling (Write/Read)
*   [x] User-specific History List
*   [x] Detailed Issue View
