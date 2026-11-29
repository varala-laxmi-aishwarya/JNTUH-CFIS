from pathlib import Path
import numpy as np
from PIL import Image


def convert_to_grayscale(image_path: str, output_name: str = "grayscale_image_output.png") -> None:
    print("--- Color Image to Grayscale Converter ---")
    path = Path(image_path)
    if not path.exists():
        print(f"Error: File '{image_path}' was not found.")
        return

    img = Image.open(path).convert("RGB")
    img_array = np.array(img, dtype=np.float32)
    print(f"\nProcessing image: {img_array.shape[1]}x{img_array.shape[0]} pixels...")

    red = img_array[:, :, 0]
    green = img_array[:, :, 1]
    blue = img_array[:, :, 2]

    grayscale_array = 0.299 * red + 0.587 * green + 0.114 * blue
    grayscale_array = np.clip(grayscale_array, 0, 255).astype(np.uint8)

    output_path = Path(__file__).resolve().parent / output_name
    grayscale_img = Image.fromarray(grayscale_array, mode="L")
    grayscale_img.save(output_path)

    print(f"Success! Grayscale image saved as: '{output_path}'")
    grayscale_img.show(title="Grayscale Converted Image")


if __name__ == "__main__":
    user_path = input(f"Enter image path: ")
    convert_to_grayscale(user_path)

# Enter image path: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Color-to-Grayscale\color_image_input.png
# --- Color Image to Grayscale Converter ---

# Processing image: 2181x1223 pixels...
# Success! Grayscale image saved as: 'C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Color-to-Grayscale\grayscale_image_output.png'