# IoT Home Automation App

## 🎨 Beautiful Flutter App with Advanced UI

A stunning IoT home automation application built with Flutter, featuring an orange-themed UI, smooth animations, and proper code architecture.

---

## ✨ Features

### 🎯 Core Features
- **Splash Screen** with animated logo and "Powered by Prakrut" branding
- **Name Input Screen** (shown only on first launch, stored locally)
- **5 Bottom Navigation Tabs**:
  - 🏠 **Home** - Dashboard with device overview and quick actions
  - 🔌 **Switch** - Control lights and fans with toggle switches
  - ⚙️ **Service** - Automation, scheduling, and statistics
  - 📦 **Product** - Browse IoT products and devices
  - 👤 **Profile** - User profile and settings

### 🎨 UI/UX Highlights
- **Orange Tiger Theme** - Primary color throughout the app
- **Smooth Animations** - Using flutter_animate package
- **Beautiful Gradients** - Orange gradient backgrounds
- **Animated Buttons** - Scale and fade effects on press
- **Smooth Transitions** - Page transitions and state changes
- **Custom Widgets** - Reusable components for consistency

### 🛠️ Technical Features
- **GetX State Management** - Reactive and efficient
- **Local Storage** - SharedPreferences for user data
- **Clean Architecture** - Organized folder structure
- **Reusable Widgets** - DRY principle
- **Dummy Data** - Pre-loaded devices for testing

---

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/
│   ├── constants/
│   │   ├── app_colors.dart           # Color palette
│   │   └── app_strings.dart          # Text constants
│   ├── theme/
│   │   └── app_theme.dart            # Material theme
│   └── utils/
│       └── storage_service.dart      # Local storage
├── models/
│   └── device_model.dart             # Device data model
├── controllers/
│   └── device_controller.dart        # Device state management
├── widgets/
│   ├── animated_button.dart          # Animated button widget
│   ├── device_card.dart              # Device card widget
│   └── section_header.dart           # Section header widget
└── screens/
    ├── splash_screen.dart            # Splash with animation
    ├── name_input_screen.dart        # First-time user input
    ├── main_screen.dart              # Bottom navigation
    ├── home/
    │   └── home_screen.dart          # Home dashboard
    ├── switch/
    │   └── switch_screen.dart        # Device controls
    ├── service/
    │   └── service_screen.dart       # Services & automation
    ├── product/
    │   └── product_screen.dart       # Product catalog
    └── profile/
        └── profile_screen.dart       # User profile
```

---

## 🎨 Color Scheme

### Primary Colors
- **Primary Orange**: `#FF6B35`
- **Primary Dark**: `#E85A2A`
- **Primary Light**: `#FF8C5A`

### Secondary Colors
- **White**: `#FFFFFF`
- **Background**: `#F8F9FA`

### Gradients
- **Primary Gradient**: Orange to Light Orange
- **Card Gradient**: White to Light Peach

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6                # State management & navigation
  shared_preferences: ^2.2.2  # Local storage
  flutter_animate: ^4.5.0     # Animations
  google_fonts: ^6.1.0        # Custom fonts (Poppins, Inter)
  iconsax: ^0.0.8            # Beautiful icon pack
```

---

## 🚀 Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Build APK (Android)
```bash
flutter build apk --release
```

---

## 🎭 App Flow

### First Launch
1. **Splash Screen** (3 seconds)
   - Animated logo
   - "Powered by Prakrut" text
   - Loading indicator

2. **Name Input Screen**
   - Enter your name
   - Stored in local cache
   - Never shown again unless app data is cleared

### Subsequent Launches
1. **Splash Screen** (3 seconds)
2. **Home Screen** (Main Dashboard)

---

## 🏠 Screen Descriptions

### 1. Home Screen
- Welcome message with user name
- Status cards (Total, Active, Inactive devices)
- Quick action buttons
- Device grid with toggle controls
- Real-time device status

### 2. Switch Screen
- **Lights Section**
  - Toggle switches for all lights
  - Room labels
  - ON/OFF status indicators

- **Fans Section**
  - Toggle switches
  - Speed sliders (0-5)
  - Shown only when fan is ON

### 3. Service Screen
- Service cards grid:
  - Automation
  - Scheduling
  - Scenes
  - Statistics
  - Timers
  - Notifications
- Recent activities list

### 4. Product Screen
- Category filters (All, Smart Bulbs, Switches, Sensors)
- Product cards with:
  - Product icon
  - Name and description
  - Price
  - Star rating
  - Add to cart button

### 5. Profile Screen
- User avatar and name
- Statistics cards (Devices, Usage Time, Energy Saved)
- Settings section:
  - Edit Profile
  - Notifications
  - Security
  - Preferences
- Support section:
  - Help Center
  - About
  - Rate Us
- "Powered by Prakrut" footer
- Version number

---

## 🎮 Dummy Devices

The app comes with 6 pre-loaded dummy devices:

1. **Living Room Light** (Light)
2. **Bedroom Fan** (Fan with speed control)
3. **Kitchen Light** (Light)
4. **Ceiling Fan** (Fan with speed control)
5. **Balcony Light** (Light)
6. **Table Fan** (Fan with speed control)

All devices start in OFF state.

---

## 🎨 Custom Widgets

### AnimatedButton
- Smooth press animation
- Scale effect on tap
- Gradient background
- Optional icon support

### DeviceCard
- Animated appearance
- Gradient for ON state
- Icon with glow effect
- Status indicator with pulse

### SectionHeader
- Title and subtitle
- Optional "See All" button
- Consistent styling

---

## 🔧 Customization

### Change Primary Color
Edit `lib/core/constants/app_colors.dart`:
```dart
static const Color primary = Color(0xFFFF6B35); // Your color
```

### Add More Devices
Edit `lib/controllers/device_controller.dart`:
```dart
devices.value = [
  DeviceModel(
    id: '7',
    name: 'Your Device',
    room: 'Room Name',
    type: DeviceType.light, // or .fan, .tv, .ac
    icon: Iconsax.lamp_on,
    status: DeviceStatus.off,
  ),
  // ... more devices
];
```

### Change App Name
Edit `lib/core/constants/app_strings.dart`:
```dart
static const String appName = 'Your App Name';
static const String poweredBy = 'Powered by Your Name';
```

---

## 📱 Screenshots Features

- Smooth page transitions
- Animated bottom navigation
- Pull-to-refresh support
- Bounce scroll physics
- Material Design 3
- Responsive layout

---

## 🎯 State Management

Uses **GetX** for:
- Reactive state management
- Dependency injection
- Route management
- Simple and performant

Example:
```dart
// Controller
final deviceController = Get.find<DeviceController>();

// Reactive UI
Obx(() => Text('${deviceController.totalDevices}'))

// Toggle device
deviceController.toggleDevice(deviceId);
```

---

## 💾 Local Storage

Uses **SharedPreferences** for:
- User name (persistent)
- First-time launch flag
- Can be extended for device states, settings, etc.

---

## 🎨 Animations

Uses **flutter_animate** for:
- Fade in/out effects
- Slide animations
- Scale animations
- Shimmer effects
- Staggered animations

All animations are optimized for 60fps performance.

---

## 🔮 Future Enhancements

Ready to add:
- [ ] Bluetooth connectivity (ESP32)
- [ ] WiFi connectivity (HTTP/WebSocket)
- [ ] Real device control
- [ ] Scheduling system
- [ ] Automation rules
- [ ] Dark mode
- [ ] Multiple themes
- [ ] Voice control
- [ ] Energy statistics
- [ ] Remote access

---

## 🐛 Troubleshooting

### Fonts not loading
```bash
flutter clean
flutter pub get
```

### Animations not smooth
- Enable hardware acceleration
- Check device performance
- Reduce animation count

### Storage not persisting
- Check app permissions
- Clear app data and reinstall

---

## 📄 License

This project is for educational and development purposes.

---

## 👨‍💻 Developer Notes

### Code Quality
- ✅ No linter errors
- ✅ Proper null safety
- ✅ Clean architecture
- ✅ Reusable components
- ✅ Well-commented code

### Performance
- Lazy loading for lists
- Optimized animations
- Efficient state management
- Minimal rebuilds

---

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework
- **GetX** - Simple state management
- **Iconsax** - Beautiful icons
- **Google Fonts** - Typography

---

**Built with ❤️ and Flutter**

**Powered by Prakrut** 🚀

