#!/usr/bin/env python3
"""
Script to generate app icons for Flutter app from a source image.
This script creates icons for Android, iOS, and Web platforms.

Usage: python3 generate_icons.py <source_image>
Example: python3 generate_icons.py logo.png
"""

import sys
import os
from PIL import Image, ImageDraw

def create_icon_with_background(img, size, bg_color=(255, 255, 255)):
    """Create a square icon with optional background color."""
    # Create a new image with background
    icon = Image.new('RGBA', (size, size), bg_color)
    
    # Resize the original image to fit
    img_copy = img.copy()
    img_copy.thumbnail((int(size * 0.9), int(size * 0.9)), Image.Resampling.LANCZOS)
    
    # Calculate position to center the image
    x = (size - img_copy.width) // 2
    y = (size - img_copy.height) // 2
    
    # Paste the image onto the background
    icon.paste(img_copy, (x, y), img_copy if img_copy.mode == 'RGBA' else None)
    
    return icon

def generate_icons(source_image_path):
    """Generate all app icons from a source image."""
    
    if not os.path.exists(source_image_path):
        print(f"Error: Source image '{source_image_path}' not found!")
        sys.exit(1)
    
    # Open and prepare the source image
    img = Image.open(source_image_path)
    if img.mode != 'RGBA':
        img = img.convert('RGBA')
    
    print(f"Generating icons from: {source_image_path}")
    print("=" * 60)
    
    # Android icon sizes
    android_sizes = {
        'mipmap-mdpi': 48,
        'mipmap-hdpi': 72,
        'mipmap-xhdpi': 96,
        'mipmap-xxhdpi': 144,
        'mipmap-xxxhdpi': 192,
    }
    
    print("\n[Android Icons]")
    for folder, size in android_sizes.items():
        android_path = f'android/app/src/main/res/{folder}'
        os.makedirs(android_path, exist_ok=True)
        
        icon = create_icon_with_background(img, size, (255, 255, 255))
        icon.save(f'{android_path}/ic_launcher.png')
        print(f"✓ {android_path}/ic_launcher.png ({size}x{size})")
    
    # Android playstore icon
    icon = create_icon_with_background(img, 512, (255, 255, 255))
    icon.save('android/app/src/main/res/playstore-icon.png')
    print(f"✓ android/app/src/main/res/playstore-icon.png (512x512)")
    
    # iOS icon sizes
    ios_icons = {
        'Icon-App-20x20@1x.png': 20,
        'Icon-App-20x20@2x.png': 40,
        'Icon-App-20x20@3x.png': 60,
        'Icon-App-29x29@1x.png': 29,
        'Icon-App-29x29@2x.png': 58,
        'Icon-App-29x29@3x.png': 87,
        'Icon-App-40x40@1x.png': 40,
        'Icon-App-40x40@2x.png': 80,
        'Icon-App-40x40@3x.png': 120,
        'Icon-App-60x60@2x.png': 120,
        'Icon-App-60x60@3x.png': 180,
        'Icon-App-76x76@1x.png': 76,
        'Icon-App-76x76@2x.png': 152,
        'Icon-App-83.5x83.5@2x.png': 167,
        'Icon-App-1024x1024@1x.png': 1024,
    }
    
    print("\n[iOS Icons]")
    ios_path = 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
    os.makedirs(ios_path, exist_ok=True)
    
    for filename, size in ios_icons.items():
        icon = create_icon_with_background(img, size, (255, 255, 255))
        icon.save(f'{ios_path}/{filename}')
        print(f"✓ {ios_path}/{filename} ({size}x{size})")
    
    # Web icons
    web_icons = {
        'Icon-192.png': 192,
        'Icon-512.png': 512,
        'Icon-maskable-192.png': 192,
        'Icon-maskable-512.png': 512,
    }
    
    print("\n[Web Icons]")
    web_path = 'web/icons'
    os.makedirs(web_path, exist_ok=True)
    
    for filename, size in web_icons.items():
        icon = create_icon_with_background(img, size, (255, 255, 255))
        icon.save(f'{web_path}/{filename}')
        print(f"✓ {web_path}/{filename} ({size}x{size})")
    
    print("\n" + "=" * 60)
    print("✓ Icon generation complete!")
    print("\nNote: Make sure to rebuild your app:")
    print("  - Flutter: flutter clean && flutter pub get && flutter run")
    print("  - Android: flutter run -d android")
    print("  - iOS: flutter run -d iphone")

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("Usage: python3 generate_icons.py <source_image>")
        print("Example: python3 generate_icons.py logo.png")
        sys.exit(1)
    
    source_image = sys.argv[1]
    generate_icons(source_image)
