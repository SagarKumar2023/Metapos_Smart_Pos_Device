# METAPOS SaaS

## 1. Project Overview

**METAPOS SaaS** is a high-performance, enterprise-grade Point of Sale (POS) application built with Flutter. It is designed specifically for the hospitality and retail sectors to streamline order management, kitchen coordination, and customer relationship management.

The application is optimized for **Desktop and Tablet** environments, featuring a responsive dual-panel dashboard for simultaneous product browsing and cart management. It supports a hybrid workflow with robust local persistence for offline reliability and REST API integration for centralized business management.

---

## 2. Key Features

-   **Multi-Tier Authentication**: Secure workspace verification followed by role-based Manager or Staff login.
-   **Advanced Catalog Management**: Dynamic product loading with support for Categories, Variants, and Add-ons.
-   **Complex Cart System**: Specialized handling for Combos, multi-item Deals, and **Half & Half** pizza configurations.
-   **Intelligent Pricing Engine**: Real-time calculation of subtotals, custom discounts, coupon applications, and automated POS surcharges.
-   **Split Payment System**: Professional checkout interface allowing balance division across multiple payment methods (Cash, Card, etc.).
-   **Customer CRM**: Integrated database for Individual and Business customers with loyalty tracking and order history.
-   **Order Lifecycle Tracking**: Management of Running, Completed, and Canceled orders with detailed drill-down views.
-   **AI Staff Assistant**: Built-in AI Agent powered by Google Gemini to assist staff with operational tasks.
-   **Offline First**: Full cart and data persistence using Hive local database.

---

## 3. Application Modules

### Authentication
-   **Purpose:** Security and Workspace isolation.
-   **Functionality:** Business code validation, Staff/Manager OTP-based login.
-   **Status:** Completed.

### Dashboard (POS)
-   **Purpose:** Central sales interface.
-   **Functionality:** Real-time search, category filtering, and product configuration.
-   **Status:** Completed.

### Cart & Bill Summary
-   **Purpose:** Order assembly and pricing.
-   **Functionality:** Item quantity management, special request notes, and aggregated pricing with discounts/coupons.
-   **Status:** Completed.

### Order Management
-   **Purpose:** Backend operations.
-   **Functionality:** Tracking of active sessions, order history, and cancellation management.
-   **Status:** Completed.

### Customer Management (CRM)
-   **Purpose:** Relationship management.
-   **Functionality:** Creation and selection of customer profiles, history tracking, and credit limit management.
-   **Status:** Completed.

### Kitchen Display System (KDS)
-   **Purpose:** Kitchen fulfillment coordination.
-   **Functionality:** Visual order tickets for kitchen staff.
-   **Status:** **UI Only / Placeholder**.

### Tables Map
-   **Purpose:** Floor management.
-   **Functionality:** Visual seating chart and table status tracking.
-   **Status:** **UI Only / Placeholder**.

---

## 4. Business Flow

1.  **Authorization:** User enters a unique Business Code to connect to their workspace.
2.  **Authentication:** Staff or Manager logs in via secure credentials.
3.  **Customer Selection:** (Optional) User selects or adds a new customer to the order.
4.  **Product Selection:** Items are picked from the catalog, including complex configurations (Half & Half, Deals).
5.  **Cart Management:** User adds "Extras", applies custom discounts, or enters a promotional Coupon code.
6.  **Checkout:** User chooses "Pay Now", selects payment methods (including Splits), and finalizes the checkout.
7.  **Order Processing:** The order is stored locally and moved to the "Running" or "Completed" list.

---

## 5. Technology Stack

| Technology | Usage |
| :--- | :--- |
| **Flutter 3.35.7** | Core UI Framework |
| **Dart 3.9.2** | Programming Language |
| **Provider** | State Management (ChangeNotifier) |
| **Hive** | NoSQL Local Database for persistence |
| **http** | REST API Integration |
| **Google Gemini** | AI Agent Generative AI |
| **SharedPreferences** | Local user flags and simple settings |
| **Shimmer** | Professional loading state animations |

---

## 6. Architecture

The project follows a **Controller-Provider-Service** architecture:

-   **UI Layer:** Modular widgets and screens utilizing `Consumer` and `Selector` for efficient rebuilding.
-   **Controller/Provider Layer:** Business logic separated into domain-specific controllers (e.g., `DealsPriceCartController`, `ExtrasPriceCartController`).
-   **Aggregate Logic:** `CartAllItemsTotalPriceController` uses `ChangeNotifierProxyProvider5` to synchronize data from all sub-controllers into a single pricing engine.
-   **Service Layer:** Dedicated classes for API communication (`http`) and Local Storage (`Hive`).
-   **Data Model Layer:** Type-safe models for JSON serialization and Hive object mapping.

---

## 7. Project Structure

```text
lib/
├── models/              # Data structures and JSON serialization
├── screens/
│   ├── auth_screens/    # Multi-step login flow
│   ├── controller/      # State management and business logic
│   └── dashboard_screens/ # Main feature modules (POS, Orders, etc.)
├── utils/
│   ├── Hive_utils/      # Local DB initialization and box configurations
│   ├── preference/      # Shared preferences wrappers
│   └── app_url_utils.dart # Centralized API endpoint management
├── widgets/             # Reusable custom UI components
└── main.dart            # App entry point & global dependency injection
```

---

## 8. API Integration

-   **Package:** `http`
-   **Architecture:** Centralized endpoint management in `AppUrl` class.
-   **Authentication:** Secure OTP-based verification.
-   **Capabilities:**
    -   Category and Product fetching.
    -   Detailed variant/addon retrieval.
    -   User registration and session verification.
-   **Error Handling:** Implemented via status code validation and `try-catch` blocks in controllers.

---

## 9. Local Storage

The application uses **Hive** for high-performance data persistence, ensuring data is not lost on app restart.

-   **Cart Storage:** Specialized boxes for standard items, deals, special deals, and Half & Half configurations.
-   **CRM Storage:** Local databases for Individual and Business customer profiles.
-   **Order Storage:** `orderListDB` stores the history of processed transactions.
-   **User Preferences:** `SharedPreferences` stores app-level flags and session metadata.

---

## 10. Payment

-   **Supported Methods:** Cash, Card, Uber, DoorDash, Tyro, ANZ.
-   **Split Payments:** Fully implemented logic for dividing a single bill across multiple payment nodes.
-   **Verification:** Checkout finalization triggers data cleanup and order migration.

---

## 11. UI / UX

-   **Responsive Design:** Optimized for 10.15+ macOS/Tablet screens with collapsible navigation.
-   **Visual Feedback:** Professional Shimmer effects for loading and consistent color-coded status badges.
-   **Interactions:** Custom scale-and-fade dialog transitions and animated bill summary cards.
-   **Error Handling:** Custom `ErrorDialog` for validation and network failures.

---

## 12. Current Development Status

### Completed
-   Core POS Dashboard and Product Catalog.
-   Multi-category Cart (Standard, Deal, Combo, Half & Half).
-   Aggregated pricing logic with Discounts and Coupons.
-   Customer Management (CRM).
-   Split Payment checkout flow.
-   Hive local persistence.
-   AI Agent integration.

### In Progress
-   KDS (Kitchen Display System) logic integration.
-   Order Transaction history synchronization.

### UI Only
-   Tables Map layout.
-   Kitchen Hub interface.

---

## 13. Known Issues & Limitations

-   **Real-time KDS:** Ticket pushing to KDS currently requires Socket backend integration (currently simulated).
-   **Fixed Logic:** Tax and GST percentages are currently static in the pricing controller.
-   **Security:** Global `HttpOverrides` is active for development to bypass SSL verification for local API nodes.

---

## 14. Setup & Configuration

### Prerequisites
-   Flutter SDK: `^3.35.7`
-   Dart SDK: `^3.9.2`
-   CocoaPods (for macOS/iOS builds)

### Installation
1.  Clone the repository.
2.  Run `flutter pub get`.
3.  Generate Hive adapters:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

### Configuration
-   **API:** Base URL is configured in `lib/utils/app_url_utils.dart`.
-   **AI:** Gemini API Key must be provided in the AI Agent component.
-   **Renaming:** Use `dart run rename setBundleId --value com.your.id` if needed.

### Execution
```bash
# Run on macOS Desktop
flutter run -d macos
```

---

**Developed by:** Sagar Kumar  
**Role:** Flutter Developer  
**Documentation:** Metapos Technical Documentation Dept.
