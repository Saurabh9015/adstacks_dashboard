# Adstacks Media Admin Dashboard

A production-ready, pixel-perfect, and fully responsive Admin Dashboard built using **Flutter**. This project was developed as a part of the Flutter Developer technical assessment for Adstacks Media.

## 🚀 Live Demo
**Check out the live application here:** [https://adstacks-dashboard-d5974.web.app](https://adstacks-dashboard-d5974.web.app)

---

## ✨ Key Features

-   **📱 Fully Responsive:** Optimized layout for Mobile, Tablet, and Desktop screen sizes.
-   **🎨 Pixel Perfect UI:** Built following high-fidelity design standards using **Material 3**.
-   **📊 Interactive Data:** Visual performance metrics implemented with `fl_chart`.
-   **📅 Custom Calendar:** Integrated event management UI using `table_calendar`.
-   **⚡ High Performance:** Optimized for web using the **HTML Renderer** to handle high-quality professional image assets without CORS issues.
-   **🧱 Clean Architecture:** Follows a feature-first folder structure for scalability and maintainability.

---

## 🛠️ Tech Stack

-   **Framework:** Flutter (Latest Stable)
-   **Language:** Dart
-   **Styling:** Material 3 & Google Fonts (Plus Jakarta Sans)
-   **Charts:** fl_chart
-   **Calendar:** table_calendar
-   **Hosting:** Firebase Hosting

---

## 📁 Project Structure

The project follows a **Feature-based Clean Architecture**:

```text
lib/
├── core/
│   ├── constants/      # App-wide colors and constants
│   ├── theme/          # Custom Material 3 theme configuration
│   └── utils/          # Responsive layout helpers
└── features/
    └── dashboard/
        └── presentation/
            ├── pages/    # Main Dashboard Screen
            └── widgets/  # Reusable UI components (Sidebar, Chart, Banner, etc.)