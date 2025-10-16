# 🛍️ Flutter Assignment – Products & Offers App

This project was developed as a **Flutter assignment for a job application**.  
It demonstrates skills in **UI design, state management (Bloc)**, and **local data handling using SQLite**.

---

## 📱 Screenshots

> Below are the main UI screens included in the project:

<p align="center">
  <img src="assets/images/image1.jpg" width="180"/>
  <img src="assets/images/image2.jpg" width="180"/>
  <img src="assets/images/image3.jpg" width="180"/>
  <img src="assets/images/image4.jpg" width="180"/>
  <img src="assets/images/image5.jpg" width="180"/>
</p>

> 🖼️ Replace the image paths above with the actual screenshots from your project.

---
## 🧾 Screens Description

- **Products Screen:**  
  Displays a grid of available products with their images, prices, and discounts.  
  Products are loaded dynamically from the local SQLite database.

- **Filter Screen:**  
  Allows the user to filter products by price, category, or type.  
  The filtering logic is flexible and can be extended.

- **Packages & Offers Screen:**  
  Displays packages and special offers with discount tags and promotional prices.  
  Designed to highlight sales items and increase user engagement.
---
## 📂 Project Structure

The project follows a clean, feature-driven directory structure to keep the codebase organized and maintainable.

```
lib/
├── core/
│ ├── database/
│ ├── helpers/
│ ├── networking/
│ ├── routing/
│ ├── themes/
│ └── widgets/
├── features/
│ ├── home/
│ │ ├── data/
│ │ │ └── model/
│ │ ├── logic/
│ │ └── presentation/
│ │ ├── cubit/
│ │ ├── screens/
│ │ └── widget/
│ └── splash/
├── flutter_task_app.dart
└── main.dart

## 🗄️ Local Database (SQLite)

This project uses **SQLite** for local data storage through the class `AppDatabase`, located in:

# 🧠 Architecture Overview

- Follows **Clean Architecture** structure
- Organized into **Core**, **Features**, and **Presentation** layers
- Uses **Bloc / Cubit** for state management
- Uses **SQLite** for offline data
- UI built with **clean, responsive design**

---

## 👩‍💻 Developer Info

- **Name:** Heba Khalifah
- **Purpose:** Job Application Assignment


