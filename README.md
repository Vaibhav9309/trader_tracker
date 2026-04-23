# Trade Tracker — Stock Watchlist

A production-grade Flutter app implementing a stock watchlist with drag-to-reorder functionality, built with **Clean Architecture**, **SOLID principles**, and the **BLoC pattern**. UI matches the 021 Trade reference screenshots exactly.

---

## Screens

### Watchlist Screen
- Market indices header (SENSEX + NIFTY BANK) with gain/loss colors
- Search bar ("Search for instruments")
- Watchlist tabs (Watchlist 1 active, Watchlist 5, Watchlist 6)
- "Sort by" button + edit icon to navigate to Edit screen
- Stock list: symbol + exchange on left, price + change on right
- Bottom navigation bar (Watchlist, Orders, GTT+, Portfolio, Funds, Profile)

### Edit Watchlist Screen
- Back arrow + "Edit Watchlist 1" title
- Watchlist name row with edit pencil icon
- Drag-to-reorder list: `≡` handle on left, stock name in grey, delete icon on right
- "Edit other watchlists" outlined button
- "Save Watchlist" filled black button

---

## Architecture

```
Presentation  →  Domain  ←  Data
   (BLoC)       (Entities,    (Models,
   (Widgets)     UseCases,     DataSources,
                 Repository    RepositoryImpl)
                 contracts)
```

### Layer responsibilities

| Layer | Responsibility |
|-------|---------------|
| **Domain** | Pure Dart — `StockEntity`, repository contracts, use cases. Zero Flutter imports. |
| **Data** | `StockModel` (extends entity), `WatchlistLocalDataSourceImpl` (8 seed stocks), `WatchlistRepositoryImpl` (Either<Failure,T>). |
| **Presentation** | `WatchlistBloc` handles 3 events. Widgets are purely reactive — zero `setState`. |
| **Core** | `AppColors`, `AppTextStyles`, `AppDimensions`, `AppStrings`, `AppTheme`, `AppRouter`, `GetIt` DI, `AppLogger`. |

---

## Project Structure

```
lib/
├── core/
│   ├── constants/        # AppColors, AppTextStyles, AppDimensions, AppStrings
│   ├── di/               # GetIt injection_container.dart
│   ├── errors/           # Failure, Exception, ErrorHandler (Either<Failure,T>)
│   ├── extensions/       # BuildContext, String extensions
│   ├── router/           # AppRouter — watchlist '/', edit-watchlist '/edit-watchlist'
│   ├── theme/            # AppTheme.light
│   └── utils/            # AppLogger (debug-only)
├── features/
│   └── watchlist/
│       ├── data/
│       │   ├── datasources/   # WatchlistLocalDataSourceImpl (8 seed stocks)
│       │   ├── models/        # StockModel (fromJson/toJson/fromEntity)
│       │   └── repositories/  # WatchlistRepositoryImpl
│       ├── domain/
│       │   ├── entities/      # StockEntity (Equatable)
│       │   ├── repositories/  # WatchlistRepository (abstract interface)
│       │   └── usecases/      # GetWatchlistUseCase, ReorderStockUseCase
│       └── presentation/
│           ├── bloc/          # WatchlistBloc + Event + State (part files)
│           ├── pages/         # WatchlistPage, EditWatchlistPage
│           └── widgets/       # MarketHeaderWidget, SearchBarWidget,
│                              # WatchlistTabBarWidget, StockListTileWidget,
│                              # EditStockTileWidget, BottomNavBarWidget
├── gen/
│   └── assets.gen.dart        # Typed asset accessors
└── main.dart
assets/
├── icons/   # app_logo.svg, drag_handle.svg, arrow_up.svg, arrow_down.svg
└── images/  # empty_watchlist.svg
```

---

## BLoC

### Events
| Event | Trigger |
|-------|---------|
| `LoadWatchlistEvent` | Page init |
| `ReorderStockEvent(oldIndex, newIndex)` | Drag-drop gesture in Edit screen |
| `DeleteStockEvent(stockId)` | Delete icon tap in Edit screen |

### States
| State | UI |
|-------|----|
| `WatchlistInitial` | Triggers load immediately |
| `WatchlistLoading` | `CircularProgressIndicator` |
| `WatchlistLoaded(stocks)` | Stock list / reorderable list |
| `WatchlistError(message)` | Error + Retry |

### Reorder logic
`ReorderableListView` passes `newIndex` after removal, so the repository adjusts: `adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex`. Positions are then reassigned sequentially via `copyWith(watchlistPosition: index)`.

### BLoC sharing between screens
The `WatchlistBloc` instance is passed as a `Navigator` argument when pushing the Edit screen, then wrapped with `BlocProvider.value` — so both screens share the same state. Changes in Edit are immediately reflected when popping back to Watchlist.

---

## Key Design Decisions

- **Zero `setState`** — all state managed exclusively through BLoC events/states.
- **`Either<Failure, T>`** (dartz) — typed error handling; no exceptions leak into presentation.
- **`GetIt`** — all dependencies resolved via service locator; zero direct instantiation in UI.
- **`Equatable`** on all entities, events, and states — prevents unnecessary rebuilds.
- **Zero hardcoded values** — every color, string, dimension comes from a constant class.
- **`AppLogger`** wraps `debugPrint`, stripped in release builds.
- **Light theme** matching the 021 Trade reference UI exactly.

---

## Running

```bash
flutter pub get
flutter run
```
