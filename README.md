# Food Delivery App

This repository contains a Flutter application and a companion Node.js backend that powers a simple food delivery experience. The Flutter project lives in the root of the repo, while the backend service is located in [`backend/`](backend/).

## Flutter app

Use the standard Flutter tooling to run the mobile application:

```bash
flutter pub get
flutter run
```

Refer to the [Flutter documentation](https://docs.flutter.dev/) for platform-specific setup instructions.

## Backend API (Node.js + Nodemon)

The backend is a lightweight Express server that serves restaurant and menu data and accepts simple in-memory orders. To work with it:

```bash
cd backend
npm install
npm run dev
```

The development server runs on [http://localhost:5000](http://localhost:5000) and supports hot reloading through Nodemon. See [`backend/README.md`](backend/README.md) for the full list of endpoints and configuration options.

## Folder structure

```
backend/   # Node.js API service
lib/       # Flutter application source code
web/       # Flutter web support files
...
```

Feel free to customize or expand either side of the stack to meet your project requirements.
