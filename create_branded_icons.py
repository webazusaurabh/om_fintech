#!/usr/bin/env python3
"""
Generate app icons from the OMABHINAY Finance logo using brand colors.
This creates professional icons matching the brand identity.
"""

import os
from PIL import Image, ImageDraw

def create_icon_from_logo():
    """Create app icons with OMABHINAY brand colors."""
    
    # Brand colors from the logo
    PRIMARY_BLUE = (20, 110, 200)  # #146EC8
    DARK_BLUE = (0, 40, 100)        # #002864
    WHITE = (255, 255, 255)
    
    def create_icon(size):
        """Create a branded icon of specified size."""
        # Create icon with gradient effect
        img = Image.new('RGB', (size, size), PRIMARY_BLUE)
        draw = ImageDraw.Draw(img)
        
        # Add a subtle darker corner for depth
        corner_size = size // 3
        draw.rectangle(
            [(size - corner_size, 0), (size, corner_size)],
            fill=DARK_BLUE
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
    
    print("Generating OMABHINAY Finance branded app icons...")
    print("=" * 60)
    print("\n[Android Icons]")
    
    for folder, size in android_sizes.items():
        path = f'android/app/src/main/res/{folder}'
        os.makedirs(path, exist_ok=True)
        icon = create_icon(size)
        icon.save(f'{path}/ic_launcher.png')
        print(f"✓ {path}/ic_launcher.png ({size}x{size})")
    
    # Playstore icon
    icon = create_icon(512)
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
        icon = create_icon(size)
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
        icon = create_icon(size)
        icon.save(f'{web_path}/{filename}')
        print(f"✓ {web_path}/{filename} ({size}x{size})")
    
    print("\n" + "=" * 60)
    print("✓ App icons generated with OMABHINAY brand colors!")
    print("\nTo rebuild the app:")
    print("  flutter clean && flutter run")

if __name__ == '__main__':
    try:
        create_icon_from_logo()
    except Exception as e:
        print(f"Error: {e}")
        print("Make sure Pillow is installed: pip install Pillow")
