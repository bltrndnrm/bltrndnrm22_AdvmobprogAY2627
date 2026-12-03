# Beltran_advmobprogAY2627

## Lab Activity 2

Open the `beltran_advmobprog` folder and run `flutter pub get`, followed by `flutter run` with a device connected.

`ProductService` reads the DummyJSON host from `assets/.env` and requests the products endpoint. It decodes the response into `Product` objects with dimensions, reviews, and metadata. `ProductScreen` uses a `FutureBuilder` to show loading, error, empty, and catalog states. The search bar filters the loaded products by name, brand, or category. Tapping a card passes its `Product` to the details screen.

The project separates models, services, screens, reusable widgets, and providers. The model maps API data to Dart types, the service handles HTTP, and the screens render the data. The search query and selected tab are local screen state. `ThemeProvider` shares the light or dark setting across the app for the current session.

Lab Activity 1 introduced ephemeral state with a counter and shared app state with Provider. Lab Activity 2 applies the same concepts to the catalog and theme settings.