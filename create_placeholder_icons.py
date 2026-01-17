#!/usr/bin/env python3
"""
Quick script to generate placeholder app icons.
This creates temporary icons so the app can build.
"""

import os
from PIL import Image, ImageDraw

def create_placeholder_icon(size, filename):
    """Create a simple placeholder icon."""
    # Create a blue gradient background
    img = Image.new('RGB', (size, size), color=(79, 110, 247))  # Blue color #4F6EF7
    
    # Add some text for clarity
    draw = ImageDraw.Draw(img)
    text = "OF"  # OMAbhinay Finance initials
    
    # Try to draw text (without font for simplicity)
    if size > 100:
        # For larger icons, we can add some visual distinction
        draw.rectangle(
            [(size//4, size//4), (3*size//4, 3*size//4)],
            outline=(255, 255, 255),
            width=max(1, size//50)
        )
    
    return img

# Android icon sizes
android_sizes = {
    'mipmap-mdpi': 48,
    'mipmap-hdpi': 72,
    'mipmap-xhdpi': 96,
    'mipmap-xxhdpi': 144,
    'mipmap-xxxhdpi': 192,
}

print("Creating temporary placeholder icons...")
print("=" * 60)

for folder, size in android_sizes.items():
    path = f'android/app/src/main/res/{folder}'
    os.makedirs(path, exist_ok=True)
    
    icon = create_placeholder_icon(size, f'{path}/ic_launcher.png')
    icon.save(f'{path}/ic_launcher.png')
    print(f"✓ Created {path}/ic_launcher.png ({size}x{size})")

# Create playstore icon
icon = create_placeholder_icon(512, 'android/app/src/main/res/playstore-icon.png')
icon.save('android/app/src/main/res/playstore-icon.png')
print(f"✓ Created android/app/src/main/res/playstore-icon.png (512x512)")

# iOS icons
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

print("\nCreating iOS placeholder icons...")
ios_path = 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
os.makedirs(ios_path, exist_ok=True)

for filename, size in ios_icons.items():
    icon = create_placeholder_icon(size, f'{ios_path}/{filename}')
    icon.save(f'{ios_path}/{filename}')
    print(f"✓ Created {ios_path}/{filename} ({size}x{size})")

# Web icons
web_icons = {
    'Icon-192.png': 192,
    'Icon-512.png': 512,
    'Icon-maskable-192.png': 192,
    'Icon-maskable-512.png': 512,
}

print("\nCreating web placeholder icons...")
web_path = 'web/icons'
os.makedirs(web_path, exist_ok=True)

for filename, size in web_icons.items():
    icon = create_placeholder_icon(size, f'{web_path}/{filename}')
    icon.save(f'{web_path}/{filename}')
    print(f"✓ Created {web_path}/{filename} ({size}x{size})")

print("\n" + "=" * 60)
print("✓ Placeholder icons created successfully!")
print("\nNow you can build your app:")
print("  flutter run")
print("\nTo replace with your actual logo:")
print("  python generate_icons.py logo.png")
print("  flutter clean && flutter run")
