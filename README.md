# LuxRide — Car Rental Application

A cross-platform Flutter car rental application (`car_rental_application`) built using the MVVM architecture and backed by **Supabase**. Users can browse luxury vehicles by brand, search available cars, save favorites to a wishlist, manage a rental cart, schedule pickup and drop-off times, review booking summaries, and track booking history and in-app notifications.

---

## Key Implemented Features

- **Splash & Onboarding Flow**: Session-aware splash screen (`SplashScreen`) that checks Supabase auth state and routes users to either the onboarding flow (`OnboardingScreen`) or the main app shell (`MainScreen`).
- **Authentication**:
  - Email and password **Login** and **Sign Up** via Supabase Auth (`LoginScreen`, `SignupScreen`), including email confirmation handling.
  - **Google OAuth** sign-in support configured for mobile deep links (`io.supabase.flutter://login-callback`) and web redirects.
- **Home Discovery & Search**:
  - Personalized user greeting header (`HomeHeaderSection`).
  - Live client-side car search filtering across car name, fuel type, transmission, and description (`SearchResultSection`).
  - Dynamic promotional banner fetched from Supabase (`HomeBannerSection`).
  - Horizontal **Brands** carousel (`HomeBrandSection`) linking to brand details (`BrandCarsScreen`), plus **Popular Cars** and **Available Cars** carousels with shimmer loading skeletons and a full-grid **See all** view (`AllCarsScreen`).
- **Car Details & Rental Plans**:
  - Vehicle showcase (`CarDetailsPage`) with Hero image transitions, ratings, and scroll-animated spec cards (Seats, Transmission, Fuel, Availability).
  - Selectable **Daily**, **Weekly**, and **Monthly** rental plan cards with dynamic pricing.
- **Wishlist & Cart**:
  - Persistent user **Wishlist** (`WishlistScreen`) synced with Supabase (`wishlist` table) and quick add-to-cart actions.
  - Persistent **Cart** (`CartScreen`) synced with Supabase (`cart` table) supporting quantity updates, item removal, live badge counts, and checkout.
- **Booking & Scheduling Flow**:
  - **Date & Time Selection** (`DateTimeScreen`): Pick start date and start/end times (with end date auto-calculated based on the selected rental plan), view pickup/return locations, and verify time-slot availability against Supabase `bookings`.
  - **Payment Method Selection** (`PaymentMethodScreen`): Select from available payment method options before reviewing the final order.
  - **Booking Summary & Confirmation** (`SummaryScreen`, `BookingSuccessScreen`): Collapsible sections for schedule, location, personal details, price breakdown, and payment method; inserts bookings into Supabase and displays an animated confirmation screen.
- **My Bookings Management**:
  - Filter bookings across **All**, **Upcoming**, **Completed**, and **Cancelled** tabs (`MyBookingsScreen`).
  - View booking details (`BookingDetailsScreen`), cancel upcoming bookings, and delete cancelled entries.
- **Notifications Inbox**:
  - Unread notification badge on the home screen and a dedicated **Notifications** inbox (`InboxScreen`) synced with Supabase (`notifications` table) for booking confirmations and cancellations, with single-item delete and clear-all support.
- **Profile, Policies & Settings**:
  - Profile screen (`ProfileScreen`) with a dynamic initial avatar (`ProfileHeader`), quick actions (License, Payment, Contact), editable personal & driving license details stored locally (`PersonalInformationScreen`), policy viewer (`PoliciesScreen`, `PolicyDetailScreen`), and logout (`SettingsScreen`).

---

## Tech Stack & Packages

- **Framework**: [Flutter](https://flutter.dev/) (Dart SDK `^3.11.0`)
- **Architecture**: MVVM (`model/`, `view/`, `view_model/`, `services/`)
- **Backend & Database**: [Supabase](https://supabase.com/) (Authentication & PostgreSQL)
- **Dependencies** (from `pubspec.yaml`):
  - [`provider`](https://pub.dev/packages/provider) (`^6.1.5+1`) — State management (`ChangeNotifier` / `MultiProvider`)
  - [`supabase_flutter`](https://pub.dev/packages/supabase_flutter) (`^2.5.6`) — Supabase Auth and PostgREST database client
  - [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv) (`^5.1.0`) — Environment variable loading from `.env`
  - [`shimmer`](https://pub.dev/packages/shimmer) (`^3.0.0`) — Shimmer loading skeleton effects
  - [`visibility_detector`](https://pub.dev/packages/visibility_detector) (`^0.4.0+2`) — Scroll visibility triggers for car detail animations
  - [`intl`](https://pub.dev/packages/intl) (`^0.19.0`) — Date and time formatting
  - [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) (`^1.0.8`) — iOS-style icon assets
  - `shared_preferences` — Local storage for user profile data (`ProfileService`) and seen notification counts (`NotificationViewModel`)
- **Dev Dependencies**:
  - `flutter_test`
  - `flutter_lints` (`^6.0.0`)

---

## Project Structure

```text
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_images.dart
│   │   └── app_strings.dart
│   └── widgets/
│       ├── banner_card.dart
│       ├── brand_item.dart
│       ├── car_card.dart
│       ├── custom_button.dart
│       ├── custom_search_bar.dart
│       ├── section_title.dart
│       └── social_row.dart
├── model/
│   ├── banner_model.dart
│   ├── booking_model.dart
│   ├── booking_summary_model.dart
│   ├── brand_model.dart
│   ├── car_model.dart
│   ├── cart_model.dart
│   ├── my_booking_model.dart
│   ├── notification_model.dart
│   ├── payment_method_model.dart
│   ├── rental_plan_model.dart
│   └── user_profile_model.dart
├── routes/
│   └── app_routes.dart
├── services/
│   ├── auth_services.dart
│   ├── banner_services.dart
│   ├── booking_services.dart
│   ├── brand_services.dart
│   ├── car_services.dart
│   ├── cart_services.dart
│   ├── my_booking_services.dart
│   ├── notification_services.dart
│   ├── profile_services.dart
│   ├── storage_services.dart
│   └── wishlist_services.dart
├── view/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── booking/
│   │   ├── booking_card.dart
│   │   ├── booking_details_screen.dart
│   │   ├── booking_empty_view.dart
│   │   ├── booking_success_screen.dart
│   │   ├── booking_tabs.dart
│   │   └── my_booking_screen.dart
│   ├── car/
│   │   ├── car_details.dart
│   │   ├── car_item_card.dart
│   │   └── widgets/
│   │       ├── bottom_bar.dart
│   │       ├── car_details_section.dart
│   │       ├── car_image_section.dart
│   │       ├── car_info_card.dart
│   │       ├── car_title_section.dart
│   │       ├── car_top_bar.dart
│   │       ├── dot_indicator.dart
│   │       ├── rental_plan_card.dart
│   │       └── rental_plans_section.dart
│   ├── cart/
│   │   ├── cart_item_card.dart
│   │   └── cart_screen.dart
│   ├── date_and_time/
│   │   ├── date_time_screen.dart
│   │   └── widgets/
│   │       ├── date_field_card.dart
│   │       ├── date_time_header.dart
│   │       ├── location_field_card.dart
│   │       └── time_card.dart
│   ├── home/
│   │   ├── home_screen.dart
│   │   ├── main_screen.dart
│   │   └── widgets/
│   │       ├── all_cars_view.dart
│   │       ├── available/
│   │       │   └── available_cars_section.dart
│   │       ├── brands/
│   │       │   ├── brand_cars_screen.dart
│   │       │   ├── home_brand_section.dart
│   │       │   └── widgets/
│   │       │       ├── brand_car_card.dart
│   │       │       ├── brand_cars_header.dart
│   │       │       └── brand_info_card.dart
│   │       ├── details/
│   │       │   ├── home_banner_section.dart
│   │       │   ├── home_header_section.dart
│   │       │   ├── home_search_section.dart
│   │       │   └── search_result.dart
│   │       └── popular/
│   │           ├── popular_car_card.dart
│   │           └── popular_cars_section.dart
│   ├── inbox/
│   │   └── inbox_screen.dart
│   ├── onboarding/
│   │   └── onboarding_screen.dart
│   ├── payment/
│   │   ├── payment_method_screen.dart
│   │   └── widgets/
│   │       └── payment_option_card.dart
│   ├── profile/
│   │   ├── profile_screen.dart
│   │   ├── personal_information/
│   │   │   └── personal_information_screen.dart
│   │   ├── policies/
│   │   │   ├── policies_screen.dart
│   │   │   └── policy_details_screen.dart
│   │   ├── settings/
│   │   │   └── settings_screen.dart
│   │   └── widgets/
│   │       ├── profile_header.dart
│   │       ├── profile_menu_title.dart
│   │       ├── quick_action_item.dart
│   │       └── quick_action_section.dart
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── summary/
│   │   ├── summary_screen.dart
│   │   └── widgets/
│   │       ├── summary_car_card.dart
│   │       ├── summary_expand_tile.dart
│   │       ├── summary_payment_tile.dart
│   │       └── summary_price_details.dart
│   └── wishlist/
│       ├── wishlist_button.dart
│       ├── wishlist_screen.dart
│       └── widgets/
│           ├── wishlist_appbar.dart
│           ├── wishlist_body.dart
│           └── wishlist_card.dart
└── view_model/
    ├── auth_view_model.dart
    ├── banner_view_model.dart
    ├── booking_view_model.dart
    ├── brand_view_model.dart
    ├── car_view_model.dart
    ├── cart_view_model.dart
    ├── main_view_model.dart
    ├── my_booking_view_model.dart
    ├── notification_view_model.dart
    ├── payment_view_model.dart
    ├── profile_view_model.dart
    └── wishlist_view_model.dart
```

---

## Setup & Installation

### Prerequisites

- **Flutter SDK** compatible with Dart `^3.11.0`
- A **Supabase** account and project

### 1. Clone the Repository

```bash
git clone https://github.com/ajal-007/car_rental-application.git
cd car_rental-application
```

### 2. Configure Environment Variables

This app loads Supabase credentials from a `.env` file declared in `pubspec.yaml`. Create a `.env` file in the project root:

```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

> **Note:** Replace the placeholders with the **Project URL** and **anon/public key** from your Supabase Dashboard (**Project Settings → API**). Do not commit real credentials to a public repository.

### 3. Configure Supabase Backend

1. **Authentication**:
   - Enable the **Email** auth provider under **Authentication → Providers**.
   - *(Optional)* Enable **Google** OAuth and configure your redirect URLs under **Authentication → URL Configuration**:
     - Mobile deep link: `io.supabase.flutter://login-callback`
     - Web callback (as configured in `AuthService`): `http://localhost:58645/`
2. **Database Tables**:
   Ensure the following PostgreSQL tables and appropriate Row Level Security (RLS) policies exist in your Supabase `public` schema:
   - `users` (`id`, `name`, `email`)
   - `brands` (`id`, `name`, `logo_url`, `is_active`)
   - `cars` (`id`, `name`, `image_url`, `price`, `is_available`, `brand_id`, `brand`, `fuel`, `seats`, `transmission`, `rating`, `description`, `is_popular`, `display_order`, `created_at`)
   - `banner` (`id`, `title`, `subtitle`, `image_url`, `is_active`)
   - `wishlist` (`id`, `user_id`, `car_id`, `created_at`)
   - `cart` (`id`, `user_id`, `car_id`, `quantity`, `created_at`)
   - `bookings` (`id`, `user_id`, `car_id`, `start_date`, `end_date`, `start_time`, `end_time`, `start_datetime`, `end_datetime`, `delivery_location`, `return_location`, `plan_type`, `total_price`, `booking_status`, `created_at`)
   - `notifications` (`id`, `user_id`, `title`, `message`, `type`, `is_read`, `created_at`)

### 4. Install Dependencies & Run

```bash
flutter pub get
flutter run
```

---

## Demo

*Demo video and screenshots coming soon.*
