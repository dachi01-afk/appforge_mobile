# Plan UI to Flutter Conversion — Splash, Login, Register

> **Dokumen ini berisi rencana konversi UI dari HTML/Tailwind ke Flutter untuk tiga screen awal AppForge Mobile: Splash Screen, Login Screen, dan Register Screen.**
> Tanggal: 2026-05-21 | Status: Draft

---

## 1. Tujuan

Mengkonversi tiga halaman UI dari desain HTML/Tailwind (dan deskripsi Stitch) ke kode Flutter dengan arsitektur **Clean Architecture / MVVM** sesuai PRD.

| Screen | Sumber UI |
|---|---|
| Splash Screen | `UI/splash_screen/code.html` + `screen.png` |
| Login Screen | `UI/stitch_prompt.md` Screen 2 (deskripsi) |
| Register Screen | `UI/register_screen/code.html` + `screen.png` |

---

## 2. Struktur Folder Flutter

```
lib/
├── main.dart                              # Entry point, MaterialApp
├── core/
│   ├── theme/
│   │   ├── app_colors.dart                # Mapping warna dari tailwind config
│   │   ├── app_typography.dart            # Plus Jakarta Sans (google_fonts)
│   │   └── app_theme.dart                 # ThemeData light mode
│   ├── constants/
│   │   └── api_constants.dart             # Base URL & endpoint paths
│   ├── routes/
│   │   └── app_router.dart                # GoRouter + redirect logic
│   └── widgets/
│       ├── gradient_button.dart           # Reusable pill gradient button
│       ├── auth_text_field.dart           # Input dengan icon prefix
│       └── loading_indicator.dart         # Splash custom loading spinner
├── features/
│   └── auth/
│       ├── models/
│       │   └── user_model.dart            # User data model + fromJson
│       ├── providers/
│       │   └── auth_provider.dart         # ChangeNotifier untuk state auth
│       ├── repositories/
│       │   └── auth_repository.dart       # Dio HTTP calls (login/register/user)
│       ├── screens/
│       │   ├── splash_screen.dart         # Splash dengan animasi & token check
│       │   ├── login_screen.dart          # Form login dengan validasi
│       │   └── register_screen.dart       # Form registrasi dengan validasi
│       └── widgets/
│           ├── auth_header.dart           # Gradient header reusable
│           └── password_field.dart        # Password + visibility toggle
```

---

## 3. Detail Konversi per Screen

### 3A. Splash Screen

**File:** `features/auth/screens/splash_screen.dart`

| Elemen HTML | Flutter Widget |
|---|---|
| Full-screen gradient `linear-gradient(135deg, #1A237E, #2979FF)` | `Container` + `BoxDecoration(LinearGradient)` |
| Circuit pattern overlay (SVG) | `CustomPainter` atau `Opacity(DecorationImage)` |
| Glow bloom blur effect | `BackdropFilter(ImageFilter.blur)` + circle |
| Logo container 100x100, rounded-2xl, white bg | `Container(100x100, borderRadius, white)` |
| Rocket icon `material-symbols-outlined` | `Icon(Icons.rocket_launch, size: 64)` |
| "AppForge" white bold 28sp | `Text` + `GoogleFonts.plusJakartaSans(fontWeight: w700, fontSize: 28)` |
| "Your App, Our Craft." italic 14sp cyan | `Text` + style italic, color softCyan |
| Orbit loading spinner | `SizedBox(32x32)` + `CircularProgressIndicator` or custom `RotationTransition` |
| "Initializing Environment" label | `Text` 12sp uppercase, white/50 |
| Floating particles (15 random) | `AnimationController` + `Positioned` circles |

**Behavior:**
- Inisialisasi animasi particle & orbit loading
- Cek token di Secure Storage via `AuthProvider`
- Jika token valid → navigasi ke `/home` (dalam 2 detik)
- Jika token null → navigasi ke `/login`
- Timeout maksimal 3.5 detik

**State handling:**
- Loading: menampilkan animasi
- Setelah cek token: redirect (tidak ada error state di splash)

---

### 3B. Login Screen

**File:** `features/auth/screens/login_screen.dart`

| Elemen | Flutter Widget |
|---|---|
| Background `#F5F7FA` | `Scaffold(backgroundColor: AppColors.background)` |
| Gradient header (40% height) rounded bottom | `ClipRRect(borderRadius: bottom only 24)` + `Container(gradient)` |
| Logo kecil 48dp | `Container(48x48, rounded, white, rocket icon)` |
| "Welcome Back 👋" heading | `Text` 24sp bold putih |
| "Sign in to continue to AppForge" subtitle | `Text` 13sp putih/80% |
| Email field + mail icon | `AuthTextField(prefixIcon: Icons.email)` |
| Password field + eye toggle | `PasswordField(visibilityToggle)` |
| "Forgot Password?" link | `Align(right)` + `TextButton(onPressed)` |
| "Sign In" button | `GradientButton` full width pill, 52dp height |
| Divider "or" | `Row` + `Expanded(Divider)` + `Text("or")` + `Expanded(Divider)` |
| "Don't have an account? Register" | `Text.rich` + `TextSpan` tappable "Register" |

**API:**
- `POST /api/login` dengan body `{email, password}`
- Response: `{token, user}`
- Simpan token ke `FlutterSecureStorage`
- Update `AuthProvider`

**States:**
| State | Tampilan |
|---|---|
| Initial (idle) | Form kosong, button enabled |
| Loading | Button menunjukkan `CircularProgressIndicator`, field disabled |
| Error (invalid credentials) | Snackbar atau teks error merah "Email or password incorrect" |
| Error (network) | Snackbar "No internet connection" |
| Success | Navigator.pushReplacement ke `/home` |

**Validasi:**
- Email: tidak boleh kosong, format email valid
- Password: tidak boleh kosong, minimal 8 karakter

---

### 3C. Register Screen

**File:** `features/auth/screens/register_screen.dart`

| Elemen | Flutter Widget |
|---|---|
| Background `#F5F7FA` | `Scaffold(backgroundColor: AppColors.background)` |
| Header gradient compact + rounded bottom | `Container` + `LinearGradient` (sesuai HTML) |
| "Create Account 🚀" heading | `Text` 22sp bold putih |
| "Join AppForge and start your first project" | `Text` 13sp putih/80% |
| Decorative isometric icon (architecture) | `Positioned` + `Icon(Icons.architecture)` |
| Full Name field | `AuthTextField(prefixIcon: Icons.person)` |
| Email field | `AuthTextField(prefixIcon: Icons.email, keyboardType: email)` |
| Phone field | `AuthTextField(prefixIcon: Icons.call, keyboardType: phone)` |
| Password field | `PasswordField(prefixIcon: Icons.lock)` |
| Confirm Password field | `PasswordField(prefixIcon: Icons.lock)` |
| "Create Account" button | `GradientButton` full width + arrow icon |
| Terms & Privacy text | `Text` 11sp, `TextSpan` tappable "Terms" & "Privacy Policy" |
| "Already have an account? Sign In" | `Text.rich` + `TextSpan` tappable "Sign In" |
| Bottom rocket illustration | `Opacity(0.3)` + gradient footer |

**API:**
- `POST /api/register` dengan body `{name, email, phone, password, password_confirmation}`
- Response: `{token, user}` (langsung login setelah register)
- Simpan token ke `FlutterSecureStorage`
- Update `AuthProvider`

**States:**
| State | Tampilan |
|---|---|
| Initial (idle) | Form kosong, button enabled |
| Loading | Button loading spinner, field disabled |
| Error (validation) | Error text per field (e.g., "Email already taken") |
| Error (network) | Snackbar |
| Success | Navigator.pushReplacement ke `/home` |

**Validasi:**
- Full Name: tidak boleh kosong, min 3 karakter
- Email: format valid
- Phone: tidak boleh kosong, numeric
- Password: min 8 karakter
- Confirm Password: harus sama dengan password

---

## 4. Warna (AppColors)

Mapping dari Tailwind config di `code.html`:

| Tailwind Class | Hex | Nama Field |
|---|---|---|
| `primary-container` | `#1A237E` | `primaryContainer` |
| `secondary` | `#0056c5` | `secondary` |
| `secondary-container` | `#0f6df3` | `secondaryContainer` |
| `soft-cyan` | `#00B0FF` | `softCyan` |
| `background-main` | `#F5F7FA` | `background` |
| `text-primary` | `#1C1C1E` | `textPrimary` |
| `text-secondary` | `#8E8E93` | `textSecondary` |
| `surface-container-low` | `#f5f2fb` | `surfaceLow` |
| `outline-variant` | `#c6c5d4` | `outlineVariant` |
| `success-emerald` | `#00C853` | `success` |
| `warning-amber` | `#FFB300` | `warning` |
| `error-coral` | `#FF5252` | `error` |

---

## 5. Tipografi

Font: **Plus Jakarta Sans** via `google_fonts` package.

| Style | Font Size | Weight | Line Height | Used In |
|---|---|---|---|---|
| `headline-lg` | 28sp | w700 | 36sp | Splash "AppForge" |
| `headline-lg-mobile` | 24sp | w700 | 32sp | - |
| `headline-md` | 20sp | w600 | 28sp | Login "Welcome Back" |
| `subheading` | 16sp | w600 | 24sp | Button text |
| `body-md` | 14sp | w400 | 20sp | Input values, body text |
| `label-sm` | 12sp | w500 | 16sp | Labels, captions |

---

## 6. Dependencies (pubspec.yaml)

```yaml
dependencies:
  google_fonts: ^6.1.0               # Plus Jakarta Sans font
  dio: ^5.4.0                         # HTTP client untuk REST API
  flutter_secure_storage: ^9.2.2      # Token Bearer storage
  provider: ^6.1.1                    # State management (MVVM)
  go_router: ^14.2.0                  # Declarative routing + redirect guard
```

---

## 7. Routing & Auth Flow

```
/ (root)
  │
  ├── /splash
  │     └── Cek token di SecureStorage
  │           ├── Ada & valid → redirect ke /home
  │           └── Tidak ada / expired → redirect ke /login
  │
  ├── /login
  │     ├── Input email + password
  │     ├── Tap "Sign In" → POST /api/login
  │     ├── Sukses → simpan token → redirect /home
  │     └── Tap "Register" → navigasi ke /register
  │
  ├── /register
  │     ├── Input name, email, phone, password, confirm
  │     ├── Tap "Create Account" → POST /api/register
  │     ├── Sukses → simpan token → redirect /home
  │     └── Tap "Sign In" → navigasi ke /login
  │
  └── /home (future phase — Main Dashboard)
```

**GoRouter redirect logic:**
```dart
redirect: (context, state) {
  final isLoggedIn = context.read<AuthProvider>().isLoggedIn;
  final isAuthRoute = state.matchedLocation.startsWith('/login') ||
                      state.matchedLocation.startsWith('/register');

  if (!isLoggedIn && !isAuthRoute && state.matchedLocation != '/splash') {
    return '/login';
  }
  if (isLoggedIn && isAuthRoute) {
    return '/home';
  }
  return null;
}
```

---

## 8. Komponen Reusable

### AuthTextField
```dart
class AuthTextField extends StatelessWidget {
  final IconData prefixIcon;
  final String label;
  final String? hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextEditingController controller;
}
```

### PasswordField
- extends `AuthTextField` atau wrapper
- Tambahkan eye toggle di `suffixIcon`
- Toggle obscureText via state internal

### GradientButton
```dart
class GradientButton extends StatelessWidget {
  final String label;
  final IconData? trailingIcon;
  final bool isLoading;
  final VoidCallback onPressed;
  // Gradient: LinearGradient(90deg, #1A237E, #2979FF)
  // Shape: StadiumBorder (pill), 52dp height
}
```

### AuthHeader
```dart
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool compact; // true = register, false = login
  final IconData? decorativeIcon;
  // Gradient background + rounded bottom
}
```

---

## 9. Urutan Implementasi

| Step | Task | File |
|---|---|---|
| 1 | Setup dependencies di pubspec.yaml | `pubspec.yaml` |
| 2 | Buat `AppColors`, `AppTypography`, `AppTheme` | `core/theme/*.dart` |
| 3 | Buat reusable widgets (GradientButton, AuthTextField, PasswordField, AuthHeader) | `core/widgets/*.dart` & `features/auth/widgets/*.dart` |
| 4 | Buat `AuthProvider` + `AuthRepository` | `features/auth/providers/`, `features/auth/repositories/` |
| 5 | Buat `AppRouter` dengan GoRouter + redirect | `core/routes/app_router.dart` |
| 6 | Buat `SplashScreen` | `features/auth/screens/splash_screen.dart` |
| 7 | Buat `LoginScreen` | `features/auth/screens/login_screen.dart` |
| 8 | Buat `RegisterScreen` | `features/auth/screens/register_screen.dart` |
| 9 | Update `main.dart` — setup provider + router | `main.dart` |
| 10 | Test & refine (lint, typecheck) | - |
