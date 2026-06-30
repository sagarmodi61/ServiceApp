# ServicesApp

A native iOS application built with SwiftUI that displays a searchable list of services with detailed views. Demonstrates modern iOS development patterns including MVVM architecture, Combine framework, and native SwiftUI components.

---

## Screenshots

| Services List | Service Detail |
|:---:|:---:|
| ![List Screen](screenshots/list.png) | ![Detail Screen](screenshots/detail.png) |

---

## Features

- **Services List** — scrollable list of service cards sorted by scheduled date
- **Real-time Search** — Combine-powered search with 300ms debounce across title, customer, and description
- **Pull-to-Refresh** — async data reload with simulated network delay
- **Smart Date Formatting** — Today / Tomorrow / Yesterday / dd/MM/yyyy
- **Service Detail** — full detail view with map, customer, description, scheduled time, location, and notes
- **Apple Maps Integration** — embedded map with hardcoded location marker and "Open in Maps" support

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Swift 5.9 |
| UI Framework | SwiftUI |
| Architecture | MVVM |
| Reactive | Combine |
| Maps | MapKit |
| Data | ServicesSampleData (SPM) |
| Min Target | iOS 16.0 |

---

## Architecture

```
ServicesApp/
├── ServicesApp/
│   ├── ServicesAppApp.swift          # @main entry point
│   ├── ViewModels/
│   │   └── ServicesViewModel.swift   # ObservableObject + Combine pipeline
│   ├── Views/
│   │   ├── ServicesListView.swift    # Screen 1 – List + Search + Refresh
│   │   ├── ServiceRowView.swift      # Custom list row component
│   │   └── ServiceDetailView.swift  # Screen 2 – Detail + Map
│   ├── Utilities/
│   │   └── DateFormatterExtension.swift  # Smart date formatting
│   ├── Extensions/
│   │   └── ServiceExtensions.swift  # Status/Priority color & display helpers
│   └── Assets.xcassets/             # App icons & accent color
└── ServicesApp.xcodeproj/
```

### MVVM Data Flow

```
View                        ViewModel                   Model (SPM)
────────────────────────────────────────────────────────────────────
ServicesListView  ──bind──▶ ServicesViewModel          SampleData
  .searchable()             @Published searchText  ──▶ .generateServices()
  .refreshable()            @Published filteredServices
                            @Published isLoading

                            Combine pipeline:
                            $searchText
                              .debounce(300ms)
                              .removeDuplicates()
                              .sink { applyFilter() }
```

---

## SPM Package

This project uses the **ServicesSampleData** Swift Package for sample data:

```
https://github.com/sabari-zuper/ServicesSampleData.git
```

**API used:**
```swift
// Generate 20 random services
let services = SampleData.generateServices(count: 20)

// Generate a single service (used in previews)
let service = SampleData.generateSingleService()
```

The package is pre-configured in `project.pbxproj` and resolves automatically when the project is opened in Xcode.

---

## Getting Started

### Requirements

- Xcode 15.0+
- iOS 16.0+ Simulator or Device
- macOS 13.0+ (for Xcode)

### Setup

1. **Clone the repository**
   ```bash
   git clone <repo-url>
   cd ServicesApp
   ```

2. **Open in Xcode**
   ```bash
   open ServicesApp.xcodeproj
   ```

3. **Resolve SPM Package**
   Xcode will automatically prompt to resolve the `ServicesSampleData` package.
   If not: **File → Packages → Resolve Package Versions**

4. **Select Simulator and Run**
   Choose an iPhone simulator (iOS 16.0+) and press **⌘R**

### Build via Command Line

```bash
xcodebuild \
  -project ServicesApp.xcodeproj \
  -scheme ServicesApp \
  -destination 'platform=iOS Simulator,name=iPhone 16 Pro' \
  -configuration Debug \
  build
```

---

## Screen Specifications

### Screen 1 – Services List

| Feature | Implementation |
|---|---|
| Navigation | `NavigationStack` with inline title |
| Search | `.searchable` modifier bound to ViewModel via Combine |
| Debounce | 300ms via `$searchText.debounce(for: .milliseconds(300), ...)` |
| Search fields | `title`, `customerName`, `description` (case-insensitive) |
| List style | `.plain` with visible row separators |
| Pull-to-refresh | `.refreshable { await viewModel.loadServices() }` |
| Loading delay | 2.5 seconds simulated async delay |
| Empty state | Contextual message for no data vs no search results |

**Row layout:**
```
Title                                      ● Priority dot
👤  Customer Name
📄  Description (2 lines max)
[Status Badge]                        Date / Smart date
```

### Screen 2 – Service Detail

| Section | Content |
|---|---|
| Map | Apple Maps with hardcoded marker (Apple Park, Cupertino) |
| Header | Title + Status badge |
| Customer | Customer name |
| Description | Full description text |
| Scheduled Time | Smart-formatted date + time |
| Location | Address string |
| Service Notes | Service-specific notes |

---

## Date Formatting

Smart formatting relative to today:

| Date | Output |
|---|---|
| Today | `Today, 2:30 PM` |
| Tomorrow | `Tomorrow, 10:00 AM` |
| Yesterday | `Yesterday, 3:00 PM` |
| Other | `15/06/2026, 2:30 PM` |

Input format: ISO 8601 (`yyyy-MM-dd'T'HH:mm:ssZ`) as generated by the SPM package.

---

## State Management

```swift
@StateObject  → ServicesListView owns ServicesViewModel
@Published    → searchText, filteredServices, isLoading
@State        → map region in ServiceDetailView
```

---

## License

This project is created for iOS interview evaluation purposes.
