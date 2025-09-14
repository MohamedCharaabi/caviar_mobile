# Caviar Mobile App

A modern restaurant application built with Flutter. This app provides a seamless dining experience with features for browsing menus, placing orders, managing profiles, and more.

## Features

### Authentication

Secure user authentication system with login, signup, and password recovery.

<p align="center">
  <img src="readme_assets/login.png" alt="Login Screen" width="250"/>
  <img src="readme_assets/signup.png" alt="Signup Screen" width="250"/>
  <img src="readme_assets/otp.png" alt="OTP Verification" width="250"/>
</p>

### Home

Beautifully designed home screen showcasing featured items, categories, and promotions.

<p align="center">
  <img src="readme_assets/Home.png" alt="Home Screen" width="250"/>
  <img src="readme_assets/Search.png" alt="Search" width="250"/>
  <img src="readme_assets/Search Filter.png" alt="Search Filter" width="250"/>
</p>

### Article/Product Details

Detailed view of menu items with descriptions, pricing, and reviews.

<p align="center">
  <img src="readme_assets/Article Page (Details).png" alt="Article Details" width="250"/>
  <img src="readme_assets/Article Page (Reviews).png" alt="Article Reviews" width="250"/>
  <img src="readme_assets/Cart.png" alt="Shopping Cart" width="250"/>
</p>

### Profile

User profile management with order history, favorites, and settings.

<p align="center">
  <img src="readme_assets/profile page (review).png" alt="Profile Page" width="250"/>
</p>

## Tech Stack

### State Management
- **Riverpod** - A reactive caching and data-binding framework
  - Provides robust state management with dependency injection
  - Supports reactive programming with providers
  - Offers better testability and maintainability

### Navigation
- **GoRouter** - A declarative routing package for Flutter
  - Enables deep linking and URL-based navigation
  - Supports nested routes and path parameters
  - Provides a clean, declarative API for navigation

### Dependency Injection
- **GetIt** - A simple service locator for dependency injection
  - Facilitates clean architecture implementation
  - Enables easy access to services throughout the app
  - Supports lazy initialization and singleton patterns

### Other Key Packages
- **flutter_hooks** - For reusable stateful logic
- **dartz** - For functional programming and error handling
- **flutter_animate** - For smooth animations
- **cached_network_image** - For efficient image loading and caching
- **flutter_secure_storage** - For secure data storage

## Getting Started

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/your-organization/caviar-mobile.git
   cd caviar-mobile
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Run code generation (for Isar, etc.)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. Run the app
   ```bash
   flutter run
   ```

## Project Structure

The project follows a clean architecture approach with the following structure:

```
lib/
├── core/           # Core functionality, constants, and utilities
├── data/           # Data sources, repositories implementation
│   ├── local/      # Local data sources (Isar)
│   ├── remote/     # Remote data sources (API)
│   └── repo/       # Repository implementations
├── di/             # Dependency injection setup
├── domain/         # Business logic and entities
│   ├── entities/   # Domain models
│   ├── repo/       # Repository interfaces
│   └── usecases/   # Use cases
├── l10n/           # Localization
└── presentation/   # UI components
    ├── features/   # Feature-specific screens
    └── widgets/    # Reusable widgets
```


