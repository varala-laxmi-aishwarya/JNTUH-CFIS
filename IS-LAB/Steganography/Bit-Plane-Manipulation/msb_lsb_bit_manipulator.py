from http.client import PROCESSING
import math
from pathlib import Path
import numpy as np
from PIL import Image



def calculate_psnr(original: np.ndarray, processed: np.ndarray) -> tuple[float, float]:
    mse = float(np.mean((original.astype(np.float64) - processed.astype(np.float64)) ** 2))
    if mse == 0:
        return float("inf"), mse
    psnr = 10 * math.log10((255.0 ** 2) / mse)
    return psnr, mse


def manipulate_image_bits(image_path: str, mode: str, bits: int) -> None:
    path = Path(image_path)
    if not path.exists():
        print(f"Error: The file '{image_path}' was not found.")
        return

    img = Image.open(path).convert("RGB")
    img_array = np.array(img, dtype=np.uint8)
    print(f"\nProcessing image ({img_array.shape[1]}x{img_array.shape[0]} pixels) using {mode.upper()} mode with {bits} bits...")

    out_dir = Path(__file__).resolve().parent
    if mode == "lsb":
        mask = (1 << bits) - 1
        processed_array = img_array ^ mask
        output_filename = out_dir / f"changed_image_lsb_{bits}bits.png"
    else:
        shift = 8 - bits
        mask = 0xFF ^ ((1 << shift) - 1)
        processed_array = img_array & mask
        output_filename = out_dir / f"changed_image_msb_{bits}bits.png"

    psnr, mse = calculate_psnr(img_array, processed_array)
    processed_img = Image.fromarray(processed_array, "RGB")
    processed_img.save(output_filename)

    print("\n--------------------------------")
    print("IMAGE PROCESSING COMPLETE")
    print("--------------------------------")
    print(f"Mode       : {mode.upper()}")
    print(f"Bits       : {bits}")
    print(f"MSE        : {mse:.4f}")
    print("PSNR       : Infinite (Images are identical)" if math.isinf(psnr) else f"PSNR       : {psnr:.2f} dB")
    print(f"Output file: {output_filename}")
    print("--------------------------------")
    processed_img.show(title=f"Modified Image ({mode.upper()} - {bits} bits)")


if __name__ == "__main__":
    print("--- RGB Image Bit Manipulation (MSB / LSB) ---")
    image_path = input("Enter image path: ").strip()
    mode = input("Choose mode ('msb' or 'lsb'): ").strip().lower()
    if mode not in ("msb", "lsb"):
        print("Error: Invalid mode. Choose 'msb' or 'lsb'.")
        raise SystemExit(1)

    try:
        bits = int(input("Enter number of bits to manipulate (1 to 8): ").strip())
        if not (1 <= bits <= 8):
            raise ValueError
    except ValueError:
        print("Error: Enter an integer between 1 and 8.")
        raise SystemExit(1)

    manipulate_image_bits(image_path, mode, bits)


# --- RGB Image Bit Manipulation (MSB / LSB) ---
# Enter image path : C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\input_image.png
# Choose mode ('msb' or 'lsb'): msb
# Enter number of bits to manipulate (1 to 8): 2

# Processing image (2181x1223 pixels) using MSB mode with 2 bits...

# --------------------------------
# IMAGE PROCESSING COMPLETE
# --------------------------------
# Mode       : MSB
# Bits       : 2
# MSE        : 1424.4552
# PSNR       : 16.59 dB
# Output file: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\changed_image_msb_2bits.png
# --------------------------------

# --- RGB Image Bit Manipulation (MSB / LSB) ---
# Enter image path : C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\input_image.png
# Choose mode ('msb' or 'lsb'): lsb
# Enter number of bits to manipulate (1 to 8): 7

# Processing image (2181x1223 pixels) using LSB mode with 7 bits...

# --------------------------------
# IMAGE PROCESSING COMPLETE
# --------------------------------
# Mode       : LSB
# Bits       : 7
# MSE        : 3337.7750
# PSNR       : 12.90 dB
# Output file: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\changed_image_lsb_7bits.png
# --------------------------------

# --------------------------------
# IMAGE PROCESSING COMPLETE
# --------------------------------
# Mode       : MSB
# Bits       : 7
# MSE        : 0.5225
# PSNR       : 50.95 dB
# Output file: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\changed_image_msb_7bits.png
# --------------------------------

# --------------------------------
# IMAGE PROCESSING COMPLETE
# --------------------------------
# Mode       : LSB
# Bits       : 2
# MSE        : 5.0572
# PSNR       : 41.09 dB
# Output file: C:\Users\ADMIN\JNTUH-CFIS\IS-LAB\Steganography\Bit_Plane_Manipulation\changed_image_lsb_2bits.png
# --------------------------------