# Task Ticker 🕒✨
### *Luxury Cloud-Synced Productivity App*

Task Ticker is a premium task management application built with **Flutter** and **Firebase**. It is designed with a "Luxury Dark Espresso" aesthetic, providing a high-end user experience while ensuring all data is securely synchronized across devices in real-time.

---

## 📱 App Walkthrough & Screenshots

### 1. Secure Authentication
The app features a robust login and signup system using **Firebase Auth**. 
- **Sign Up:** Includes full name, email, and a double-verification password field to prevent typos.
- **Password Security:** Built-in password visibility toggle (Eye icon) for a user-friendly experience.
<p align="center">
  <img src="assets/screenshots/login.png" width="250" title="Login">
  <img src="assets/screenshots/signup.png" width="250" title="Signup">
</p>

### 2. Luxury Animated Dashboard
The core interface of Task Ticker.
- **Real-time Sync:** Uses Firestore `StreamBuilder` to show task updates instantly.
- **Dynamic Calendar:** A custom 14-day horizontal calendar strip for quick date selection.
- **Category Cards:** Beautifully designed cards for Work, Personal, School, and Family tasks.
<p align="center">
  <img src="assets/screenshots/dashboard.png" width="250" title="Dashboard">
</p>

### 3. Task Management
Detailed task creation and organized listing.
- **Task Creation:** Form-based task entry with category selection and a themed Date/Time picker.
- **Filtering:** The Tasks List allows users to view pending tasks filtered by their categories.
<p align="center">
  <img src="assets/screenshots/create_task.png" width="250" title="Create Task">
  <img src="assets/screenshots/tasks_list.png" width="250" title="Tasks List">
</p>

### 4. Advanced Integration & Settings
- **Hybrid Storage:** Uses the **Catbox.moe REST API** via HTTP multipart requests to host profile pictures, saving costs and demonstrating API integration skills.
- **Custom Drawer:** A high-contrast sidebar for easy navigation to Profile, Settings, and the Help Guide.
<p align="center">
  <img src="assets/screenshots/profile.png" width="250" title="Profile">
  <img src="assets/screenshots/settings.png" width="250" title="Settings">
</p>

---

## 🛠 Technical Implementation (Implemented Features)
- **Framework:** Flutter (Dart) - Material 3 Design.
- **Backend Database:** Cloud Firestore (Real-time NoSQL).
- **User Authentication:** Firebase Auth (Email/Password logic).
- **API Integration:** Third-party REST API (Catbox.moe) for external image hosting.
- **Custom UI:** Luxury Dark Espresso theme with high-contrast Gold accents.
- **State Management:** Reactive programming using Streams and StreamBuilders.

---

## ⚙️ How to Run

1. **Clone the project:**
   ```bash
   git clone https://github.com/Hermi-123/task_ticker.git