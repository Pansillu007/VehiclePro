# 🚗 VehiclePro

A modern Flutter-based vehicle management application designed to help users manage vehicles, track service history, locate nearby garages, and monitor driving-related information using mobile device capabilities.

---

## 📱 Features

### 🔐 Authentication
- Email & Password Login
- User Registration
- Google Sign-In
- JWT Authentication
- Secure Token Storage

### 🚘 Vehicle Management
- Add Vehicles
- Edit Vehicles
- View Vehicle Details
- Vehicle History Tracking

### 🔧 Service Management
- Record Vehicle Services
- View Service History
- Maintenance Tracking
- Service Timeline

### 📍 Location Services
- Current Location Detection
- Nearby Garage Finder
- Distance Calculation
- Google Maps Integration

### 📡 Mobile Device Capabilities
- Accelerometer Monitoring
- Gyroscope Monitoring
- Ambient Light Sensor
- Connectivity Monitoring

### 🌙 Smart Theme System
- Light Mode
- Dark Mode
- Automatic Theme Switching
- Light Sensor Integration

### 📶 Offline Support
- Local Data Caching
- Hive Database Storage
- Offline Vehicle Management
- Offline Service Recording
- Automatic Synchronization

---

## 🛠️ Technology Stack

### Frontend
- Flutter
- Dart

### State Management
- Riverpod

### Backend
- Laravel REST API

### Networking
- Dio

### Local Storage
- Hive
- Flutter Secure Storage

### Authentication
- Google Sign-In
- JWT Authentication

### Device Features
- Geolocator
- Sensors Plus
- Connectivity Plus

---

## 🏗️ Architecture

The project follows a Feature-First Clean Architecture approach.

```text
lib/
├── core/
│   ├── constants/
│   ├── services/
│   ├── theme/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── vehicles/
│   ├── services/
│   ├── sensors/
│   └── profile/
│
└── main.dart
```

---

## 📷 Application Modules

### Authentication Module
- Login
- Registration
- Google Authentication

### Dashboard Module
- Vehicle Statistics
- Quick Actions
- Service Overview

### Vehicle Module
- Vehicle List
- Vehicle Details
- Vehicle CRUD Operations

### Service Module
- Service History
- Maintenance Records

### Sensor Module
- Accelerometer
- Gyroscope
- Light Sensor

### Location Module
- Nearby Garages
- Current Location

---

## 🧪 Testing

The application has been tested for:

- Authentication Testing
- API Integration Testing
- Offline Functionality Testing
- Sensor Testing
- Device Compatibility Testing
- UI Responsiveness Testing

### Tested Devices

- Samsung Galaxy Note 10
- Realme C11
- Android Emulator

---

## 🔒 Security Features

- Secure JWT Storage
- Google OAuth Authentication
- Protected API Requests
- Session Management

---

## 🌐 Backend

The application communicates with a Laravel REST API backend for:

- User Management
- Vehicle Management
- Service Records
- Authentication

---

## 🚀 Installation

### Clone Repository

```bash
git clone https://github.com/Pansillu007/VehiclePro.git
```

### Navigate to Project

```bash
cd VehiclePro
```

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

---

## 📚 Academic Information

Module: Mobile Application Development II

Project Type: Vehicle Management Mobile Application

Framework: Flutter

State Management: Riverpod

Architecture: Clean Architecture

---

## 👨‍💻 Developer

**Kasun Pansillu**

GitHub:
https://github.com/Pansillu007

---

## 📄 License

This project was developed for educational purposes as part of a Mobile Application Development assignment.
