# Ai Caffe

A cafe ordering app built with Flutter using MVVM architecture.

## About

This app lets users browse a coffee and shake menu, add items to cart, track orders, and chat with an AI bot for ordering help.

## How the Code is Organized

The app uses **MVVM (Model-View-ViewModel)** pattern. Each feature is in its own folder with clear separation:

- **Views** - The screens the user sees (UI only, no business logic)
- **ViewModels** - Handles the logic and state, tells the view what to show
- **Models** - Simple data classes (e.g. MenuItem, CartItem)
- **Repositories** - Fetches data for the ViewModels
- **Services** - Talks to external APIs

```
lib/
├── app/              # App setup and root configuration
├── core/             # Shared widgets, theme, and constants
└── features/         # Each feature has its own folder
    ├── home/         # Home screen with menu listing
    ├── cart/         # Shopping cart
    ├── menu/         # Menu data and models
    ├── ai_chat/      # AI chat bot for ordering
    ├── order_tracking/
    ├── onboarding/
    └── user/
```

## Built With

- Flutter with Material 3
- Provider for state management
- Google Fonts
- HTTP for API calls
- Custom painters for unique UI shapes

