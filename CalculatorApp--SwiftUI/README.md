# Calcul — Modern iOS Calculator App

A sleek, production-ready calculator built with **SwiftUI** and **MVVM** architecture.

---

## Architecture: MVVM + `@Observable`

```
CalculatorApp/
├── Models/
│   └── CalculatorModel.swift      # Data types: CalcButton, Operation, CalculatorState, HistoryEntry
├── ViewModels/
│   └── CalculatorViewModel.swift  # @Observable — all business logic lives here
├── Views/
│   ├── CalculatorView.swift        # Root view, layout, button grid
│   ├── CalcButtonView.swift        # Individual button with press animation
│   └── HistoryView.swift           # Sheet showing calculation history
└── Utils/
    └── ColorAssets.swift           # Color palette documentation
```

---

## Modern APIs Used

| API | Purpose |
|-----|---------|
| `@Observable` (iOS 17+) | Replaces `ObservableObject` + `@Published` — zero boilerplate |
| `contentTransition(.numericText())` | Smooth number morphing animation |
| `NavigationStack` | Modern navigation (replaces NavigationView) |
| `UIImpactFeedbackGenerator` | Haptic feedback on every button tap |
| `LazyVStack` | Efficient history list rendering |
| `Decimal` | Precise arithmetic — no floating point errors |

---

## Setup in Xcode

### 1. Create a new SwiftUI project
- Open Xcode → New Project → iOS → App
- Product Name: `CalculatorApp`
- Interface: SwiftUI | Lifecycle: SwiftUI App
- Minimum Deployment: **iOS 17.0**

### 2. Add source files
Copy all `.swift` files into their respective groups matching the folder structure above.

### 3. Add Color Assets
Open `Assets.xcassets` and create **New Color Set** for each:

| Name | Any/Light | Dark |
|------|-----------|------|
| `Background` | `#0D0D0D` | `#0D0D0D` |
| `AccentOrange` | `#FF9555` | `#FF7A2F` |
| `NumberGray` | `#1C1C1E` | `#1C1C1E` |
| `UtilityGray` | `#D4D4D2` | `#D4D4D2` |
| `DarkText` | `#000000` | `#000000` |

### 4. Build & Run
Select an iPhone simulator (iPhone 15 Pro recommended) and press ▶

---

## Features

- ✅ Full arithmetic: `+`, `−`, `×`, `÷`
- ✅ Chained operations (3 × 4 + 2 = ...)
- ✅ Percentage, sign toggle
- ✅ Decimal point handling
- ✅ History sheet with clear option
- ✅ Active operator highlight
- ✅ Haptic feedback on every tap
- ✅ Smooth `numericText` transition on display
- ✅ Dynamic font scaling for long numbers
- ✅ Overflow protection (12-digit max)
- ✅ Division by zero guard
- ✅ Large number formatting (commas, scientific notation)

---

## Design System

- **Background**: Near-black `#0D0D0D` with orange radial glow
- **Accent**: Vibrant orange `#FF7A2F` for operators & brand
- **Buttons**: Layered glassmorphism with inner gradient highlight
- **Typography**: SF Rounded — clean, modern, iOS-native
- **Animations**: Spring physics on button press, `numericText` on display
