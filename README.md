# Hungry

An e-commerce food delivery app built with Flutter, allowing users to browse food items, add them to cart, and complete purchases seamlessly.

## Features

- **User Authentication**: Secure login and signup using Firebase Authentication.
- **Food Categories**: Browse through various food categories with an intuitive slider.
- **Cart Management**: Add items to cart, view cart, and manage quantities.
- **Checkout Process**: Secure payment integration and order placement.
- **Profile Management**: View and update user profile information.
- **Firebase Integration**: Real-time data with Cloud Firestore.

## Screenshots

*(Add screenshots here if available)*

## Installation

### Prerequisites

- Flutter SDK (^3.9.2)
- Dart SDK
- Firebase project set up

### Steps

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/hungry.git
   cd hungry
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Set up Firebase**:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/).
   - Enable Authentication and Firestore.
   - Download `google-services.json` and place it in `android/app/`.
   - For iOS, download `GoogleService-Info.plist` and place it in `ios/Runner/`.

4. **Run the app**:
   ```bash
   flutter run
   ```

## Project Structure

- `lib/`: Main application code
  - `Pages/`: Screen pages (splash, login_signup, payment, root)
  - `Views/`: Main views (cart, home, profile)
  - `Widgets/`: Reusable widgets (cart_tile, category_slider, etc.)
  - `Assets/`: App assets
  - `Constants/`: Color constants

## Dependencies

- `firebase_core`: Firebase core functionality
- `firebase_auth`: User authentication
- `cloud_firestore`: NoSQL database
- `flutter_svg`: SVG support
- `gap`: Spacing utilities
- `cupertino_icons`: iOS-style icons

## Contributing

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/AmazingFeature`).
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contact

For questions or support, please open an issue on GitHub.
