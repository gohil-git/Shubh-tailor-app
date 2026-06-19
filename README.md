# Shubh Tailor — Ladies Fashion Shop

A complete Flutter mobile application for a ladies fashion / tailoring shop.

> This is the integration (`main`) branch. Features are developed on dedicated
> `feat/*` branches and merged via Pull Requests.

## Features

- User authentication (login / signup)
- Product catalog with categories
- Product detail pages
- Search & filters
- Wishlist / favorites
- Shopping cart & checkout
- Order history
- Admin / shop-owner panel

## Tech Stack

- **Flutter** (Material 3)
- **Provider** for state management
- **go_router** for navigation
- **shared_preferences** for local persistence

## Getting Started

```bash
flutter pub get
flutter run
```

## Architecture

```
lib/
  core/        # theme, router, utils, shared widgets
  data/        # models, mock repositories
  providers/   # ChangeNotifier state (auth, products, cart, wishlist, orders)
  features/    # feature-first UI (auth, catalog, product, cart, ... admin)
```
