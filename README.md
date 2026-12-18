# 🌦️ PRAKRiTi — Weather Forecast App

A Flutter-based weather application that provides real-time weather information and forecast details using the WeatherAPI.

## ✨ Features

- Search weather by city name.
- Display current temperature and weather conditions.
- Show humidity, wind speed and rainfall.
- View hourly weather forecasts.
- View multi-day weather forecasts.
- Handle loading, success and error states using BLoC.

## 🛠️ Technologies Used

- Flutter
- Dart
- BLoC State Management
- REST API
- HTTP
- JSON Parsing
- flutter_dotenv

## 🏗️ Project Architecture

The application follows a layered structure:

- **Services:** Handles API requests.
- **Models:** Converts JSON responses into Dart objects.
- **BLoC:** Manages application state and business logic.
- **UI:** Displays weather information through reusable widgets.

## 🔑 API Configuration

This application uses [WeatherAPI](https://www.weatherapi.com/).

1. Create an account on WeatherAPI and obtain an API key.
2. Create a `.env` file in the project root.
3. Add your API key:

```env
WEATHER_API_KEY=YOUR_API_KEY
```

4. Make sure `.env` is included in your `.gitignore`.
5. Run the application.

## 🚀 Getting Started

Clone the repository:

```bash
git clone https://github.com/isAtharv18/Prakriti-Weather-App.git
```

Navigate to the project:

```bash
cd Prakriti-Weather-App
```

Install dependencies:

```bash
flutter pub get
```

Configure your `.env` file with your WeatherAPI key, then run:

```bash
flutter run
```

## 👨‍💻 Developer

**Atharv Chavan**

- GitHub: [isAtharv18](https://github.com/isAtharv18)
- LinkedIn: [Atharv Chavan](https://www.linkedin.com/in/atharv-chavan18/)
