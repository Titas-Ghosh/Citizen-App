# Project Handover: Citizen App -> Admin App

## 🚀 Context
We have built the **Citizen App** (Client Side) for a Road Safety Reporting System.
We are now creating the **Admin App** (Authority Side) in a separate Flutter project.
Both apps share the **same Firebase Database**.

---

## 📂 Shared Data Schema (Firestore)
The Admin App MUST use the exact same collection and field names to interact with data submitted by citizens.

### Collection: `complaints`
Each document represents one reported issue.

| Field Name | Type | Description |
| :--- | :--- | :--- |
| `userId` | String | UID of the citizen who reported it. |
| `userName` | String | Display Name of the citizen. |
| `userEmail` | String | Email of the citizen. |
| `category` | String | Type of issue (e.g., "Pothole", "Street Light"). |
| `description`| String | User's detailed text description. |
| `imageUrl` | String | **Base64 Encoded String** (See Note Below). |
| `latitude` | Number | GPS Latitude. |
| `longitude` | Number | GPS Longitude. |
| `status` | String | Current status. Values: `'Pending'`, `'Resolved'`. |
| `timestamp` | Timestamp| Server timestamp of submission. |

> **⚠️ CRITICAL: Image Handling**
> Due to Cloud Storage billing restrictions, images are stored as **Base64 Strings** directly in the `imageUrl` field.
> *   **To Display:** Use `Image.memory(base64Decode(imageUrl))` (requires `dart:convert`).
> *   **Do NOT** try to load it as a Network URL.

---

## 🛠️ Admin App Requirements

### 1. Setup
*   **Firebase**: Use the existing `google-services.json` (User will provide this).
*   **Platform**: Flutter (Android/iOS/Web).

### 2. Authentication
*   **Admin Login**: Simple Email/Password login (Admins can be created manually in Firebase Console for now, or implement a secret sign-up code).

### 3. Dashboard (The "Work" Queue)
*   **Goal**: View incoming complaints.
*   **Features**:
    *   List all complaints from the `complaints` collection.
    *   **Filter/Tabs**: Separated into "Pending" (Needs action) and "Resolved" (Done).
    *   **Sort**: Oldest "Pending" items first (Priority).

### 4. Issue Resolution (The Core Task)
*   **Detail View**: Tap an item to see the Map location, Photo, and Description.
*   **Action**: A button to **"Mark as Resolved"**.
    *   *Logic*: Update the Firestore document's `status` field to `'Resolved'`.
    *   *Optional*: Add an `adminComment` field to explain what was done.

### 5. Map Overview
*   **Goal**: See "Hotspots" of trouble.
*   **Features**: Show all Pending complaints as markers on a map (use `flutter_map` + OpenStreetMap to keep it free).



---

## 📦 Recommended Packages
*   `firebase_core`, `firebase_auth`, `cloud_firestore`
*   `flutter_map`, `latlong2`
*   `intl` (for date formatting)
