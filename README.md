# Neobank - Modern Banking Flutter App

A premium, feature-rich banking application built with Flutter, focusing on modern UI/UX principles, clean architecture, and functional state management.

## ✨ Features

- **Dynamic Dashboard**: View your balance, toggle visibility, and manage your linked cards in a sleek, horizontal carousel.
- **Transaction History**: Comprehensive list of recent transactions with date-grouping and detailed views.
- **Add Money & Transfers**: Functional interface to add funds via multiple payment methods (Direct Deposit, Bank Transfer, Apple Pay, etc.).
- **Smart Settings**: Manage card-specific settings including transaction toggling, PIN management, and Apple Pay integration.
- **User Profile**: Clean personal information management with an Instagram-style profile interface.
- **Design System**: 
  - Typography: **Space Grotesk** for a modern, geometric feel.
  - Color Palette: Premium Dark (#202020), Lime Accent (#C9F158), and clean background neutrals.
  - Micro-interactions: Smooth transitions and interactive components.

## 🏗️ Architecture

This project follows the **MVVM (Model-View-ViewModel)** architectural pattern:

- **Models**: Defines the data structures (`Transaction`, `CardModel`).
- **ViewModels (Providers)**: Manages state and business logic using the `provider` package.
- **Views**: UI components built with Flutter widgets, kept lean and focused on presentation.
- **Core**: Centralized theme management, constants, and utilities.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.35.4 or higher)
- Android Studio / VS Code
- `google_fonts` package (handled via `pubspec.yaml`)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the application:
   ```bash
   flutter run
   ```

## 🛠️ Technology Stack

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Provider
- **Fonts**: Google Fonts (Space Grotesk)
- **UI Components**: Custom Design System with Material 3 base.

## 📸 Design Preview

The app is designed to match high-end neobanking interfaces with a focus on visual excellence and user engagement.
Design Link
https://dribbble.com/shots/25381404-Banking-Mobile-App
---
Built with ❤️ by Asad Qureshi   
