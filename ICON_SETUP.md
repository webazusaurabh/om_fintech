# App Icon Setup Guide

## Steps to Set Up App Icons

### 1. Save Your Logo Image
- Save the OMABHINAY Finance logo image to your project root directory
- Name it: `logo.png` (or any PNG filename)
- Place it at: `D:\lucknow office\Om abhinay Finance\logo.png`

### 2. Generate Icons
Run the following command in your project root:

```bash
python generate_icons.py logo.png
```

This will automatically generate all required icon sizes for:
- **Android**: mipmap-mdpi, mipmap-hdpi, mipmap-xhdpi, mipmap-xxhdpi, mipmap-xxxhdpi
- **iOS**: All required app icon sizes
- **Web**: 192x192 and 512x512 icons

### 3. Verify Icon Generation
The script will create icons in:
- `android/app/src/main/res/mipmap-*/ic_launcher.png`
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-*.png`
- `web/icons/Icon-*.png`

### 4. Rebuild Your App
After icon generation, clean and rebuild:

```bash
flutter clean
flutter pub get
flutter run
```

## Platform-Specific Notes

### Android
- Icons are placed in `mipmap-*` folders for different screen densities
- The app uses `ic_launcher.png` as defined in `AndroidManifest.xml`
- Playstore icon (512x512) is also created automatically

### iOS
- Icons are placed in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- The `Contents.json` file already has proper configuration
- All required sizes are automatically generated

### Web
- Icons are placed in `web/icons/`
- Used for PWA (Progressive Web App) and browser bookmarks

## Image Requirements

- **Format**: PNG with transparency support (recommended)
- **Minimum Size**: 1024x1024 pixels (for best quality)
- **Aspect Ratio**: Square (1:1)
- **Color Mode**: RGB or RGBA

## Troubleshooting

If icons don't appear after rebuilding:
1. Clear app cache: `flutter clean`
2. Verify image file exists in project root
3. Check that Python script ran without errors
4. Rebuild the app: `flutter run`
