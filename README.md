# 🛒 Holobox - E-commerce Mobile App

A modern, feature-rich e-commerce mobile application built with **Flutter** and **Firebase**, offering a seamless shopping experience for both iOS and Android platforms.

![Flutter](https://img.shields.io/badge/Flutter-3.10+-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue?logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange?logo=firebase)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue)

## ✨ Features

### 🔐 Authentication & User Management
- Email/Password authentication with Firebase Auth
- Secure login and signup flows
- Auth wrapper for protected routes
- Onboarding screens for new users

### 🛍️ Shopping Experience
- **Home Screen** with featured products and flash sales
- **Catalog Screen** with category-wise product browsing
- **Product Detail Screen** with comprehensive product information
- **Search functionality** for quick product discovery
- **Flash Sales** with time-limited offers

### 🛒 Cart & Checkout
- Real-time cart management with Provider
- Add/remove items with quantity controls
- Secure QR code payment integration
- Payment confirmation with order tracking

### ❤️ Wishlist & Favorites
- Save favorite products for later
- Quick access to saved items
- Easy removal from favorites

### 📦 Order Management
- Real-time order history from Firestore
- Current, completed, and all orders tabs
- Order status tracking (Processing, Shipped, Delivered)
- Detailed order information with items list
- Cancel order functionality

### 👤 Profile & Account
- User profile management
- Edit account settings (name, phone)
- Profile photo upload to Firebase Storage
- Change password functionality
- Order history with filters
- Manage addresses and payment methods
- App settings and notifications
- Help & support section

### 🔔 Notifications
- Real-time order status updates
- Push notifications for important events
- In-app notification center

## 🏗️ Architecture

- **State Management**: Provider with ChangeNotifier
- **Backend**: Firebase (Auth, Firestore, Storage)
- **Architecture**: Feature-based modular structure
- **UI**: Material Design 3 with custom theming
