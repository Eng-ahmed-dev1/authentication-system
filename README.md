# Authentication System & Products API

Full-stack authentication and products catalog project with a Flutter client and an ASP.NET Core Web API backend.

## Project Structure

- `authentication_system/` — Flutter application (Login, Register, Products Grid, Product Details).
- `AuthProductsApi/` — ASP.NET Core Web API (Auth & Products endpoints running on `http://localhost:5072`).

## Getting Started

### 1. Run the Backend API (`AuthProductsApi`)

```bash
cd AuthProductsApi
dotnet run
```

The API will listen on `http://localhost:5072`.

### 2. Run the Flutter App (`authentication_system`)

```bash
cd authentication_system
flutter pub get
flutter run
```
