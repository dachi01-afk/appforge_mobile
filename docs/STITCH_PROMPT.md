# Google Stitch UI Design Prompt — AppForge Mobile

> Gunakan prompt-prompt di bawah ini secara berurutan di Google Stitch untuk mendesain setiap layar AppForge Mobile.

---

## 🎨 Design System & Style Guide (Gunakan di setiap prompt)

Selalu sertakan context berikut di setiap prompt Stitch:

```
Design style: Fresh, modern, clean, and professional mobile app UI.
Color palette:
  - Primary: Deep Indigo / Navy Blue (#1A237E or #0D47A1)
  - Accent: Vibrant Blue (#2979FF or #448AFF)
  - Highlight: Soft Cyan / Sky Blue (#00B0FF)
  - Background: Very light gray / off-white (#F5F7FA)
  - Card Background: Pure White (#FFFFFF)
  - Text Primary: Dark Slate (#1C1C1E)
  - Text Secondary: Cool Gray (#8E8E93)
  - Success: Emerald Green (#00C853)
  - Warning: Amber (#FFB300)
  - Error: Coral Red (#FF5252)

Typography: Use "Plus Jakarta Sans" or "Inter" font family.
  - Heading: Bold, 20-28sp
  - Subheading: SemiBold, 16-18sp
  - Body: Regular, 14sp
  - Caption: Regular, 12sp, secondary color

UI Components style:
  - Cards: Rounded corners (16-20dp radius), subtle drop shadow (elevation 2-4)
  - Buttons: Fully rounded pill shape (50dp radius), gradient fill (primary to accent blue)
  - Input fields: Rounded rectangle (12dp radius), light gray border, floating label
  - Bottom navigation: White background, icon + label, active icon filled with primary color
  - Icons: Use Material Design 3 icons, outlined style for inactive, filled for active
  - Illustrations/Hero banner: Use flat 2.5D isometric illustrations relevant to tech/app development

Inspiration reference: Similar layout feel to a modern service-booking app — top greeting header, hero illustration banner, quick action grid, and card-based content list.
```

---

## 📱 Screen 1 — Splash Screen

```
Design a splash screen for "AppForge" mobile app.

Context: AppForge is a mobile app for ordering custom application development services (web & mobile apps). Target users are tech-savvy clients who want to commission app projects.

Layout:
- Full screen gradient background from Deep Indigo (#1A237E) to Vibrant Blue (#2979FF)
- Centered vertically: App logo (geometric "AF" monogram or rocket/code icon) in white, large (100dp)
- App name "AppForge" in bold white text, 28sp, below the logo
- Tagline "Your App, Our Craft." in light white/cyan text, 14sp italic
- Subtle animated loading indicator at the bottom (circular, white)
- Very subtle background pattern: faint circuit board or geometric hexagon lines overlay

Style: Fresh, modern, premium feel. No clutter.
```

---

## 📱 Screen 2 — Login Screen

```
Design a login screen for "AppForge" mobile app.

Context: This is where existing clients sign in using their email and password.

Layout:
- White/off-white background (#F5F7FA)
- Top section (40% height): Rounded bottom card or wave shape with Indigo-to-Blue gradient. Inside: App logo (small, 48dp) + "Welcome Back 👋" heading in white (Bold, 24sp) + subtitle "Sign in to continue to AppForge" in light white, 13sp
- Bottom section: White form card, slightly elevated
  - Email input field (rounded, outlined, with email icon prefix)
  - Password input field (with eye toggle icon)
  - "Forgot Password?" link, right-aligned, accent blue color
  - Primary CTA button: "Sign In" — full width, gradient blue pill button, 52dp height
  - Divider "or" with thin lines
  - Secondary text: "Don't have an account? Register" with "Register" in bold accent blue, tappable
- Subtle illustration: small laptop/code graphic near top area or as background watermark

Style: Clean, minimal, professional. Not cluttered.
```

---

## 📱 Screen 3 — Register Screen

```
Design a registration screen for "AppForge" mobile app.

Context: New clients create an account by providing their full name, email, phone, and password.

Layout:
- White/off-white background (#F5F7FA)
- Top section: Compact gradient header with "Create Account 🚀" heading (white, bold, 22sp) + "Join AppForge and start your first project" subtitle (white, 13sp)
- Scrollable form section below:
  - Full Name input field (with person icon)
  - Email input field (with email icon)
  - Phone Number input field (with phone icon, optional country code prefix)
  - Password input field (with lock icon + eye toggle)
  - Confirm Password input field
  - Primary CTA: "Create Account" — full width gradient button
  - Terms text below button: "By registering, you agree to our Terms & Privacy Policy" in small caption text
  - Bottom link: "Already have an account? Sign In"

Style: Clean, step-by-step feel. Fields well-spaced with 12dp gap.
```

---

## 📱 Screen 4 — Home Dashboard Screen

```
Design the Home Dashboard screen for "AppForge" mobile app.

Context: This is the main landing screen after login. It shows a greeting, hero banner, quick action menu, and a summary of the user's active orders.

Layout:
- Status bar area: White/light background
- TOP HEADER (no app bar, embedded in content):
  - Left: "Good morning, 👋" in gray 13sp + "Jimi" in bold dark text 22sp
  - Right: Notification bell icon with red badge dot
- HERO BANNER CARD (full width, 180-200dp height):
  - Rounded card (20dp radius), gradient background (Indigo to Blue)
  - Left side: "Got a new app idea?" in white bold text + "Let's build it together" in light white + "Order Now" small white outlined button
  - Right side: 2.5D flat isometric illustration of a developer at a laptop or a smartphone with code screen
- QUICK ACTION GRID (2x2 or 1x4 horizontal scroll):
  - 4 icon buttons in a white rounded card:
    1. 📋 "New Order" (blue icon)
    2. 📦 "My Orders" (indigo icon)
    3. 💬 "Messages" (cyan icon)
    4. 🔔 "Notifications" (amber icon)
  - Each has icon on top + label below, centered
- SECTION: "Active Orders" with "See All >" right link
  - Horizontal scrollable list of order cards (if any), or an empty state card:
    - Empty state: Illustration (small rocket or empty box graphic) + "No active orders yet" text + "Create Your First Order" button
  - Active order card (if populated): Shows order title, status badge (colored pill), progress bar (0-100%), and app type icon

- BOTTOM NAVIGATION BAR (4 tabs):
  - Home (house icon, active - filled blue)
  - Orders (clipboard icon)
  - Notifications (bell icon)
  - Profile (person icon)

Style: Airy, modern dashboard. Use card-based layout. Fresh blue/indigo color scheme with white cards on light gray background.
```

---

## 📱 Screen 5 — My Orders Screen (Order List)

```
Design the "My Orders" screen for "AppForge" mobile app.

Context: Clients can see all their orders, filter by status, and tap to view details.

Layout:
- App bar: "My Orders" title (bold, dark, 20sp) + optional search icon
- Filter chips (horizontal scroll): "All", "Pending", "In Progress", "Review", "Done", "Rejected" — pill-shaped chip buttons, active chip filled with indigo
- Order list (vertical scroll):
  - Each order card (white, rounded 16dp, shadow):
    - Left: App type icon or category icon in a colored rounded square bg
    - Center-top: Order title (bold, 15sp, dark) + Order code in small gray text
    - Center-middle: Status badge (pill shape, colored by status: yellow=pending, blue=in_progress, green=done, red=rejected)
    - Center-bottom: Progress bar (thin, colored) + "Progress: 65%" label in small text
    - Right: ">" chevron icon
    - Bottom row: Small calendar icon + deadline date text, and budget icon + budget range text
  - Loading skeleton state: Gray animated shimmer cards
  - Empty state: Flat illustration + "No orders found" + "Place a New Order" button

- Floating Action Button (FAB): "+" icon, gradient blue, positioned bottom-right, with label "New Order"

Style: Organized list view with clear status hierarchy. Cards feel informative but not cluttered.
```

---

## 📱 Screen 6 — Create Order Form (Step 1 of 3)

```
Design Step 1 of a multi-step "Create New Order" form screen for "AppForge" mobile app.

Context: Client fills in the basic project info. This is a 3-step form with a progress indicator at the top.

Layout:
- App bar: Back arrow + "New Order" title + step indicator text "Step 1 of 3"
- Step progress bar: Thin horizontal bar below app bar, showing 33% filled in blue
- Step title: "Project Basics 📋" in bold dark text, 18sp + subtitle "Tell us about your app idea"
- Form fields (well-spaced, 14dp gap):
  - "Project / App Title" text input (placeholder: "e.g., My Online Store App")
  - "App Description" multi-line text area, 4 lines height (placeholder: "Describe your app idea briefly...")
  - "App Type" selection — segmented control or large icon-button selector:
    - Options: "Web App", "Mobile App", "Both" — each with icon + label, selected state has blue border + filled background
  - "Target Platform" multi-select chips: "Android", "iOS", "Web Browser" — selectable pill chips
- Bottom sticky area: "Next Step →" gradient blue button, full width

Style: Clean form design. Inputs well-spaced. Step progress gives sense of progression.
```

---

## 📱 Screen 7 — Create Order Form (Step 2 of 3)

```
Design Step 2 of a multi-step "Create New Order" form screen for "AppForge" mobile app.

Context: Client fills in detailed specifications, features, budget, and deadline.

Layout:
- App bar: Back arrow + "New Order" title + "Step 2 of 3"
- Progress bar at 66%
- Step title: "Project Details 🎯" + subtitle "Specifications & Budget"
- Form fields:
  - "Feature List" — tag input field where user can type features and add them as removable chips below (e.g., "User Login", "Dashboard", "Payment")
  - "Design Preference" — multi-line text area (placeholder: "e.g., Minimalist, Dark mode, Colorful...")
  - "Reference App Links" — text input with add button (e.g., enter URL and add to list)
  - "Target Users / Audience" — text area (placeholder: "Who will use this app?")
  - "Budget Range" — range slider with min/max input below it (IDR currency prefix label)
  - "Deadline" — date picker field with calendar icon suffix, showing formatted date
- Bottom: "Next Step →" gradient blue button + "← Back" text link

Style: Feature-rich form that still feels clean. Feature chips add visual interest.
```

---

## 📱 Screen 8 — Create Order Form (Step 3 of 3)

```
Design Step 3 of a multi-step "Create New Order" form screen for "AppForge" mobile app.

Context: Client reviews a summary of the order and uploads any reference files before submitting.

Layout:
- App bar: Back arrow + "New Order" title + "Step 3 of 3"
- Progress bar at 100% (full)
- Step title: "Review & Submit 🚀" + subtitle "Almost there! Upload files and confirm."
- ORDER SUMMARY CARD (white, rounded, shadow):
  - Section heading: "Order Summary" in bold small text
  - Row items: "App Title", "Type", "Platform", "Budget", "Deadline" displayed as key-value rows
- FILE UPLOAD SECTION:
  - "Reference Files (optional)" label
  - Dashed border upload box: Upload icon + "Tap to add files" text (supports images, PDF, ZIP)
  - Uploaded file chips with file name + remove (x) button
- ADDITIONAL NOTES: Multi-line text area for final notes to admin
- Bottom: "Submit Order ✅" primary button (full width, green gradient or blue gradient) + "← Back" link

Style: Summary feels like a receipt/preview card. Upload area has clear visual affordance.
```

---

## 📱 Screen 9 — Order Detail Screen

```
Design the "Order Detail" screen for "AppForge" mobile app.

Context: Shows full details of a single order with tabs for Info, Timeline, Chat, and Payment.

Layout:
- App bar: Back arrow + Order code (e.g., "ORD-2024-001") + status badge in top right
- HERO INFO CARD (gradient indigo-blue card, top of screen):
  - App title in white bold text (20sp)
  - App type + platform in small white text
  - Progress bar (white, translucent track, filled white)
  - "Progress: 65%" label
  - Bottom row: Budget label + deadline label in light white text with icons
- TAB BAR below hero: 4 tabs — "Info", "Timeline", "Chat", "Payment"
  - Active tab: Blue underline indicator + blue text
  - Inactive: Gray text

- TAB: "Info" content:
  - Section cards for: Description, Feature List (chips), Design Preferences, Reference Links, Target Users

- TAB: "Timeline" content:
  - Vertical timeline component showing order status history:
    - Each step: Colored circle indicator (filled=done, outlined=pending) + status name + date + admin note
    - Steps: Pending → Review → Approved → In Progress → Revision → Done
    - Current step: Highlighted with primary blue

- TAB: "Chat" content:
  - Conversation bubble list (right=client/blue, left=admin/gray)
  - Message input bar at bottom with send button

- TAB: "Payment" content:
  - Invoice card: Invoice number, amount, due date, status badge
  - Payment proof upload button (if status=unpaid)
  - Uploaded proof image thumbnail (if already uploaded)

Style: Tab-based detail view. Hero card is visually rich. Timeline is clear and readable.
```

---

## 📱 Screen 10 — Notifications Screen

```
Design the "Notifications" screen for "AppForge" mobile app.

Context: Lists all system notifications for the user — order status changes, new messages, payment updates.

Layout:
- App bar: "Notifications 🔔" title + "Mark all as read" text button (accent blue, right)
- Filter tabs (Today, This Week, All)
- Notification list (vertical scroll):
  - Each notification item (white card OR list tile with divider):
    - Left: Colored rounded icon circle (blue=order update, green=payment, cyan=message, amber=system)
    - Center: Title in bold (14sp, dark) + message preview in gray (13sp, 2 lines max)
    - Right-top: Timestamp in small gray text (e.g., "2h ago")
    - Unread indicator: Left border strip in blue, or subtle blue-tinted background
    - Read state: White background, no indicator
  - Section date dividers: "Today", "Yesterday" as subtle gray section headers
- Empty state: Bell illustration + "You're all caught up!" text

Style: Clean notification list. Color-coded icons help distinguish notification types at a glance.
```

---

## 📱 Screen 11 — Profile Screen

```
Design the "Profile" screen for "AppForge" mobile app.

Context: Client can view and edit their profile, see account info, and logout.

Layout:
- Top profile header section:
  - Gradient indigo-blue background (rounded bottom, 200dp height)
  - Centered: Large avatar circle (80dp, with camera edit icon overlay) + Name in white bold 20sp + Email in light white 13sp
  - Small edit profile button/icon in top-right corner
- LIST MENU SECTION (white cards, rounded):
  - Section: "Account"
    - List items with icon prefix: "Edit Profile", "Change Password", "Phone Number"
  - Section: "App Settings"
    - List items: "Notification Settings", "Language" (with current language value on right), "App Theme"
  - Section: "Support"
    - List items: "Help & FAQ", "Contact Support", "Privacy Policy", "Terms of Service"
  - Danger zone (red tinted):
    - "Logout" with logout icon, red text color

- Each list item: Left colored icon in rounded square bg + label text + right chevron ">"

Style: Settings-like profile page but feels premium with the gradient header. Clean grouped list items.
```

---

## 💡 Tips Penggunaan di Google Stitch

1. **Mulai dari Screen 1 (Splash)** untuk mendefinisikan aset brand (logo, warna utama).
2. **Gunakan "Design System" context** di setiap prompt baru agar konsistensi warna & tipografi terjaga.
3. **Referensikan screen sebelumnya** di prompt berikutnya: *"Make this screen consistent with the home dashboard you already generated."*
4. **Minta varian** jika diperlukan: tambahkan *"also show the empty state version"* atau *"also show the error/loading state"* di akhir prompt.
5. **Export assets** dari Stitch ke Figma atau langsung ke Flutter untuk implementasi.
