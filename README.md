# Taskora — Provider App

The provider side of the Taskora home-services marketplace: receive job requests, manage availability and jobs, and navigate to the client.

Companion client app: https://github.com/AbdallahMohsen22/taskora_client

## Features

- Incoming job requests with accept / decline
- Job management and status tracking
- Google Maps navigation to the client location
- In-app notifications (Firebase Cloud Messaging + local notifications)
- Media attachments (image picker)
- Offline-first caching with Hive
- Multi-language support (intl)

## Tech stack

- Flutter / Dart
- State management: BLoC/Cubit (flutter_bloc, hydrated_bloc)
- Networking: Dio + Retrofit, HTTP/2, cache and smart-retry interceptors
- Dependency injection: get_it + injectable
- Immutable models: Freezed
- Firebase: Cloud Messaging, Crashlytics
- Local storage: Hive
