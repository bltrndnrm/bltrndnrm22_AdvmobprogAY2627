# Beltran_advmobprogAY2627

## Lab Activity 2

Open the `beltran_advmobprog` folder and run `flutter pub get`, followed by `flutter run` with a device connected.

`ProductService` reads the DummyJSON host from `assets/.env` and requests the products endpoint. It decodes the response into `Product` objects with dimensions, reviews, and metadata. `ProductScreen` uses a `FutureBuilder` to show loading, error, empty, and catalog states. The search bar filters the loaded products by name, brand, or category. Tapping a card passes its `Product` to the details screen.

The project separates models, services, screens, reusable widgets, and providers. The model maps API data to Dart types, the service handles HTTP, and the screens render the data. The search query and selected tab are local screen state. `ThemeProvider` shares the light or dark setting across the app for the current session.

Lab Activity 1 introduced ephemeral state with a counter and shared app state with Provider. Lab Activity 2 applies the same concepts to the catalog and theme settings.
## Lab Activity 3

The cart follows the app's existing models, services, providers, screens, and widgets structure. `Cart` and `CartProduct` map the API response into Dart objects. `CartService` handles HTTP and JSON decoding. `CartProvider` shares the selected user's cart changes between the product details and cart screens. `CartScreen` displays the products, quantities, and subtotal. Tapping a cart item uses its product ID to load the full `Product` and open the same `ProductDetailsScreen` used by the shop.

`getById(cartId)` calls `GET /carts/{cartId}` and reads a single cart object. `getByUserId(userId)` calls `GET /carts/user/{userId}` and reads the list under the `carts` key. This activity uses DummyJSON's demo user 1 and shows the first cart for that user. Its products match the PDF sample. The cart tab hides the floating chat button, which opens Chat from Shop or Profile.

Add to cart sends the demo user ID, selected product ID, and quantity to `POST /carts/add`. DummyJSON simulates the request. The provider applies a successful addition to the current app session, along with quantity changes made in the cart.

See the [DummyJSON carts documentation](https://dummyjson.com/docs/carts).
