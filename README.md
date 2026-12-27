# SHOP LITE 🛍️

### A small Flutter storefront: product catalog, details and cart

SHOP LITE is a compact Flutter shopping app built to practise the parts of a storefront that matter most: loading a product catalog from a REST API, showing product details with an image slider, and managing a cart with quantities and a price summary.

It is deliberately small (21 Dart files) and readable end to end. State is handled with Cubits from `flutter_bloc`, the catalog comes from [dummyjson.com](https://dummyjson.com/products) over Dio, and the UI is built from a small set of shared theme and button files.

The larger follow-up to this app, with authentication, Firestore-backed cart, wishlist and localization, lives in [shop_lite_premium](https://github.com/AhmedBaheg/shop_lite_premium).

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Technology stack](#technology-stack)
- [Data source and API](#data-source-and-api)
- [Design system](#design-system)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Implementation status](#implementation-status)
- [Tests](#tests)

---

## Overview

| Item | Details |
|---|---|
| App name | Shop Lite |
| App type | Product catalog and cart |
| Framework | Flutter, Dart SDK `^3.13.1` |
| State management | flutter_bloc (Cubit) |
| Navigation | `Navigator` with `MaterialPageRoute` |
| Catalog source | `https://dummyjson.com/products` over Dio |
| Cart storage | In memory (Cubit state) |
| Authentication | None |
| Localization | English only |
| Tests | One widget test file (Flutter template test) |

The user journey is short: the app opens on the home grid, the catalog loads, a product opens a details screen with an image slider, and adding it puts it in the cart, where quantities and the total can be adjusted.

---

## Features

### Home

- Product grid loaded on start with loading, success and failure states from `ProductCubit`.
- Product cards with image, title and price (`ProductItemWidget`, `ProductImage`).

### Product details

- Image slider across the product's images.
- Information section with title, description, price, rating and category data from the model.

### Cart

- Add to cart from the details screen.
- Cart screen listing items with a quantity stepper, per-item removal and a summary card with subtotal rows.
- The cart lives in memory only: closing the app clears it.

---

## Architecture

The structure is intentionally lighter than a full Clean Architecture setup, because the app has one data source and three screens:

```text
lib/
├── core/
│   ├── utils/      colors and text styles
│   └── widgets/    shared button
├── features/
│   ├── home/
│   │   ├── cubit/      ProductCubit, ProductState
│   │   ├── model/      ProductModel, RateModel
│   │   ├── views/      HomeView
│   │   └── widgets/    product card and image
│   ├── product_details/
│   │   ├── views/      ProductDetailsView
│   │   └── widgets/    image slider, info section
│   └── cart/
│       ├── cubits/     CartCubit, CartState
│       ├── models/     CartModel
│       ├── views/      CartView
│       └── widgets/    item card, summary card, price row
└── main.dart
```

- **State management.** `ProductCubit` emits initial, loading, success and failure states around the HTTP call. `CartCubit` holds the item list and exposes add, increase, decrease and remove operations, emitting a new cart state on each change.
- **Dependency injection.** None by design: the app is small enough that `MultiBlocProvider` in `main.dart` and direct Cubit construction in views are clearer than a container.
- **Models.** `ProductModel` mirrors the dummyjson product shape (id, title, description, category, price, discount percentage, rating, stock, brand, images, thumbnail, reviews) and parses defensively with nullable fields.

---

## Technology stack

| Package | Responsibility |
|---|---|
| flutter_bloc | Cubit state management |
| dio | HTTP client for the product catalog |
| google_fonts | Typography |
| cupertino_icons | Icons |
| flutter_lints | Lint rules |

`http` is listed in `pubspec.yaml` but the app uses Dio for its requests; it can be removed.

---

## Data source and API

```dart
final response = await dio.get('https://dummyjson.com/products');
```

- One endpoint, no authentication, no pagination: `GET https://dummyjson.com/products` returns a `products` array.
- `ProductCubit.fetchProducts()` maps the array into `ProductModel` objects and emits `ProductSuccess`; any exception becomes `ProductFailure` with the error text, which the home screen renders.
- dummyjson is a public test API. It needs network access on first launch; nothing is cached.

To point the app at a real catalog, replace the URL and adjust `ProductModel.fromJson` to the response shape.

---

## Design system

| File | Responsibility |
|---|---|
| `core/utils/app_colors.dart` | Palette |
| `core/utils/app_text_styles.dart` | Text styles |
| `core/widgets/app_button.dart` | Shared button |

The theme sets a light scaffold background from `AppColors.background`; typography comes from the Google Fonts package.

---

## Project structure

```text
lib/            see Architecture above
assets/images/  background and placeholder imagery
test/           widget test
android/  ios/  web/  linux/  macos/  windows/
```

---

## Getting started

### Prerequisites

- Flutter SDK with Dart `^3.13.1`.
- Network access, for the dummyjson catalog.

### Run it

```bash
git clone https://github.com/AhmedBaheg/shop_lite.git
cd shop_lite
flutter pub get
flutter run
```

---

## Implementation status

| Area | Current implementation |
|---|---|
| Product catalog | Live call to dummyjson over Dio |
| Product details | Images, price, rating, description from the API model |
| Cart | In memory; quantities, removal and totals |
| Persistence | None: cart resets when the app restarts |
| Authentication | None |
| Checkout | Not implemented |
| Localization | English only |
| pubspec description | Still the Flutter template text and worth replacing |

---

## Tests

`test/widget_test.dart` is still the Flutter template counter test and does not exercise this app yet, so `flutter test` is not a meaningful signal here. Replacing it with tests for `ProductCubit` state transitions and a cart add/remove flow is the next step.

---

## Notes

- This repository is the small first version of the idea; `shop_lite_premium` is the evolved app with auth, Firestore cart, wishlist and AR/EN localization.
