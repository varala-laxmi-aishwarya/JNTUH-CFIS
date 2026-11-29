from pathlib import Path
from PIL import Image


def inspect_rgb_image(image_path: str, limit: int | None = None) -> None:
    path = Path(image_path)
    if not path.exists():
        print(f"Error: File '{image_path}' not found.")
        return

    img = Image.open(path).convert("RGB")
    width, height = img.size
    total = width * height
    print(f"Image dimensions: {width}x{height} pixels")
    print(f"Total pixels: {total}")

    printed = 0
    for y in range(height):
        for x in range(width):
            r, g, b = img.getpixel((x, y))
            print(f"Coordinates: ({x}, {y}) -> Red: {r}, Green: {g}, Blue: {b}")
            printed += 1
            if limit is not None and printed >= limit:
                print(f"\n[Stopped after {limit} pixels to keep terminal output readable]")
                return


if __name__ == "__main__":
    print("=== RGB Image Inspector ===")
    user_image_path = input(f"Enter image path: ")
    raw_limit = input("Max pixels to print (press Enter for all): ").strip()
    max_pixels = int(raw_limit) if raw_limit.isdigit() else None
    inspect_rgb_image(user_image_path, max_pixels)

# === RGB Image Inspector ===
# Enter image path: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\RGB-Pixel-Inspector\input_image.png
# Max pixels to print (press Enter for all): 10
# Image dimensions: 2181x1223 pixels
# Total pixels: 2667363
# Coordinates: (0, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (1, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (2, 0) -> Red: 64, Green: 75, Blue: 97
# Coordinates: (3, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (4, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (5, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (6, 0) -> Red: 66, Green: 77, Blue: 99
# Coordinates: (7, 0) -> Red: 64, Green: 75, Blue: 97
# Coordinates: (8, 0) -> Red: 64, Green: 75, Blue: 97
# Coordinates: (9, 0) -> Red: 64, Green: 75, Blue: 97

# [Stopped after 10 pixels to keep terminal output readable]