
# Weather App Blueprint

## Overview

This document outlines the plan for creating a Flutter weather application that fetches and displays forecast data from the OpenWeather API and uses Firebase to store user search history.

## Features

-   **City Search:** Users can search for a city to get its weather forecast.
-   **Weather Display:** The app will display the next 24 hours of weather forecast in 3-hour intervals.
-   **Firebase Integration:** The app will save the most recently searched city to Cloud Firestore and automatically load it on startup.
-   **Error Handling:** The app will gracefully handle errors such as invalid city names or network issues.

## Project Structure

```
flutter_weather_app/
├── lib/
│   ├── main.dart             # Main application entry point
│   └── weather_model.dart    # Data models for OpenWeather API
├── pubspec.yaml              # Project dependencies
└── blueprint.md              # Project plan
```

## Implementation Plan

1.  **Setup Firebase:**
    *   Add `firebase_core` and `cloud_firestore` to `pubspec.yaml`.
    *   Initialize Firebase in `lib/main.dart`.
    *   Configure a new Firebase project and add the `google-services.json` (for Android) and `GoogleService-Info.plist` (for iOS) files.

2.  **Add Dependencies:**
    *   Add `http` for making API calls.
    *   Add `provider` for state management.

3.  **Create Weather Model:**
    *   Create `lib/weather_model.dart` to parse the JSON response from the OpenWeather API.

4.  **Develop UI and Logic:**
    *   In `lib/main.dart`:
        *   Create the main UI with a `TextField`, a search button, and a `ListView` for the forecast.
        *   Implement a `WeatherProvider` class to manage state for weather data, loading, and errors.
        *   Create methods to fetch weather data from the API and to save/load the last searched city from Firestore.

5.  **Testing and Refinement:**
    *   Test the application thoroughly.
    *   Refine the UI and add error handling messages.
