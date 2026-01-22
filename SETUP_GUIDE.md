
# Cricket Live Score App - Setup Guide

This guide covers the step-by-step setup for Firebase and AdMob integration.

## 1. Firebase Setup

### Step 1.1: Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/).
2. Click **Add project**.
3. Name your project (e.g., `cricket-score-tracker`).
4. Enable **Google Analytics** (recommended).
5. Click **Create Project**.

### Step 1.2: Register your App (Android)
1. In the Firebase Console, go to Project Overview.
2. Click the **Android** icon.
3. **Package Name**: Enter `com.example.score_tracker` (or check `android/app/build.gradle` for `applicationId`).
4. **App Nickname**: Cricket Tracker (optional).
5. **Debug Signing Certificate SHA-1**:
   - Run this command in your terminal:
     ```bash
     cd android
     ./gradlew signingReport
     ```
   - Copy the `SHA1` from the output (under `Task :app:signingReport` -> `Variant: debug`).
   - Paste it in the Firebase console. **Required for Google Sign-In.**
6. Click **Register App**.

### Step 1.3: Add Configuration File
1. Download `google-services.json`.
2. Move it to `android/app/google-services.json`.

### Step 1.4: Enable Services

#### **Authentication (Google Sign-In)**
1. Go to **Build** -> **Authentication**.
2. Click **Get Started**.
3. Select **Google**.
4. Enable it.
5. Set the **Support email**.
6. Click **Save**.

#### **Cloud Firestore**
1. Go to **Build** -> **Firestore Database**.
2. Click **Create Database**.
3. Select a location (e.g., `nam5 (us-central)`).
4. Start in **Test Mode** (allows read/write for 30 days - simpler for development).
   - *Note: For production, you will need to set up security rules.*
5. Create a collection named `matches`.
6. Add a sample document:
   - ID: (Auto-ID)
   - Field `team1`: India
   - Field `team2`: England
   - Field `score1`: 200/2
   - Field `score2`: 0/0
   - Field `overs`: 20.0
   - Field `status`: Live

#### **Crashlytics**
1. Go to **Engage** -> **Crashlytics**.
2. Click **Enable Crashlytics**.

### Step 1.5: Update Android Build Files (Already Configured)
The project is configured with Kotlin DSL (`.kts`). We have already added the necessary plugins.

**1. `android/settings.gradle.kts`**:
```kotlin
plugins {
    // ...
    id("com.google.gms.google-services") version "4.4.0" apply false
    id("com.google.firebase.crashlytics") version "3.0.0" apply false
}
```

**2. `android/app/build.gradle.kts`**:
```kotlin
plugins {
    // ...
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}
```

## 2. AdMob Setup

### Step 2.1: Create AdMob Account
1. Go to [AdMob](https://admob.google.com/).
2. Sign up/Sign in.

### Step 2.2: Add App
1. Go to **Apps** -> **Add App**.
2. Platform: **Android**.
3. Is the app listed on a supported app store? **No**.
4. Name: `Cricket Tracker`.
5. Click **Add App**.

### Step 2.3: Get App ID
1. Go to **App Settings**.
2. Copy the **App ID** (format: `ca-app-pub-xxxxxxxxxxxxxxxx~yyyyyyyyyy`).
3. We have added the **Test App ID** in `android/app/src/main/AndroidManifest.xml` for development.
   - *For production, replace the value in `AndroidManifest.xml` with your real App ID.*

### Step 2.4: Create Ad Units (Optional for testing)
For this project, we are using Google's **Test Unit IDs**, so you don't need to create real units yet.
- **Test Banner ID**: `ca-app-pub-3940256099942544/6300978111`
- **Test Interstitial ID**: `ca-app-pub-3940256099942544/1033173712`

## 3. Running the App

1. Ensure your emulator/device is connected.
2. Run:
   ```bash
   flutter run
   ```

## 4. Troubleshooting

- **Google Sign-In fails (Code 10)**: This usually means the SHA-1 fingerprint is missing in the Firebase Console. See Step 1.2.
- **AdMob Crash**: Ensure the `<meta-data>` for `com.google.android.gms.ads.APPLICATION_ID` is in `AndroidManifest.xml`.
- **Firestore Permission Denied**: Check your Firestore Security Rules (ensure Test Mode or allow read/write).

## 5. Folder Structure
```
lib/
  ├── main.dart             # Entry point
  ├── app.dart              # App config & Providers
  ├── core/                 # Shared utils (empty for now)
  ├── services/             # Firebase & AdMob logic
  │   ├── auth_service.dart
  │   ├── firestore_service.dart
  │   └── ad_mob_service.dart
  ├── models/               # Data models
  │   └── match_model.dart
  ├── screens/              # UI Screens
  │   ├── login_screen.dart
  │   ├── home_screen.dart
  │   └── match_details_screen.dart
  └── widgets/              # Reusable widgets
      └── match_card.dart
```
