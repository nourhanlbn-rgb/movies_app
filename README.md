# Movies App

A Flutter app to browse popular movies from the TMDB API, search for movies,
save favorites, and get movie recommendations from an AI assistant.

## Screenshots

| Login                                               | Home                                   | Details                                      |
| --------------------------------------------------- | -------------------------------------- | -------------------------------------------- |
| ![Login](screenshots/Login%20Screen_Validation.jpg) | ![Home](screenshots/Home%20Screen.jpg) | ![Details](screenshots/Details%20Screen.jpg) |

| Favorites                                        | Assistant                                       |
| ------------------------------------------------ | ----------------------------------------------- |
| ![Favorites](screenshots/Favorites%20Screen.jpg) | ![Assistant](screenshots/Movie%20Assistant.jpg) |

## Features

- Login form with validation and a route guard (go_router redirect)
- Popular movies from TMDB, with search and pagination (infinite scroll)
- Loading, error and empty states, with a Retry button
- Movie details screen (data passed from the list)
- Favorites saved on the device (shared_preferences)
- Dark / Light theme, saved between sessions
- Pull-to-refresh and Hero animation
- AI movie assistant (Gemini API)

## Packages

| Package            | Used for                                |
| ------------------ | --------------------------------------- |
| go_router          | Navigation, passing data, route guard   |
| dio                | Networking (TMDB and Gemini APIs)       |
| shared_preferences | Saving login state, favorites and theme |
| flutter_riverpod   | State management                        |

## State management

I used **Riverpod** (flutter_riverpod).

**How state flows:**

1. A service class (`MovieService`, `AiService`) calls the API with Dio.
2. A provider (`AsyncNotifierProvider` / `NotifierProvider`) holds the state
   and the logic (search, pagination, favorites, theme).
3. Screens are `ConsumerWidget`s that use `ref.watch` to rebuild when the state
   changes, and `ref.read` to call methods (for example inside buttons).

**Why Riverpod:** I chose Riverpod because it keeps the app logic out of the UI.
The screens only display data and call methods, while the providers hold the
state. When the state changes (for example when I add a favorite or change the
theme), every screen that watches it updates automatically with `ref.watch`.
It also made it easy to share data between screens, like the favorites list
and the login state, without passing it through constructors.

## Folder structure

```
lib/
  models/      data classes (Movie, ChatMessage)
  services/    API and storage code
  providers/   Riverpod providers
  screens/     app screens
  widgets/     reusable widgets
  routers/      go_router setup
  theme/       light and dark themes
```

## Run the project

You need a TMDB token and a Gemini key:

```
flutter pub get
flutter run --dart-define=TMDB_TOKEN=your_token --dart-define=GEMINI_KEY=your_key
```

## Download

Release APK: see the **Releases** section of this repository.
