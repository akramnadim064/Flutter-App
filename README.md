# Beespoke Flutter Build Challenge

##  Overview

This app demonstrates API integration, state management, local persistence, and in-app browsing using Flutter.

The project focuses on clean architecture and scalable state management.

---

## 🧠 Approach

I structured the project into:

- models → Data models
- services → API handling
- providers → State management (Riverpod)
- screens → UI components

The app fetches products from FakeStoreAPI and displays them dynamically.

Users can like or dislike products, and preferences persist locally.

An in-app WebView allows product browsing, and visited URLs are tracked and shown in a History screen.

---

## ⚙ State Management Choice

I used Riverpod because:

- It separates UI from business logic
- It improves scalability
- It simplifies async state handling

Providers used:

- FutureProvider → API product fetching
- StateNotifierProvider → Like/Dislike state
- StateProvider → Search query

---

## 💾 Data Persistence Method

SharedPreferences is used for:

- Liked product IDs
- Disliked product IDs
- Browsing history URLs

This ensures data persists across app restarts.

---

## 🚀 Features Implemented

- Product feed with API integration
- Loading & error handling
- Like / Dislike interaction
- Local persistence
- In-app WebView browser
- URL tracking & browsing history
- Search functionality
- Drawer navigation
- Hero animations
- Modern UI styling

---

## 🔮 What I Would Improve With More Time

- Add pagination for large datasets
- Add sorting & category filtering
- Add product detail screen
- Improve WebView UI
- Add unit & widget tests
- Replace SharedPreferences with Hive or Isar

---

## ⏱ Approximate Time Spent

Approximately 10–12 hours including development, UI improvements, state management, and testing.

---

## 📦 Build Instructions

To build the release APK:

flutter build apk --release