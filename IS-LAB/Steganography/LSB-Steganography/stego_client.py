from pathlib import Path
import socket
import struct
from PIL import Image

HOST = "127.0.0.1"
PORT = 5001
BASE_DIR = Path(__file__).resolve().parent


def xor_text(text: str, key: str) -> str:
    if not key:
        raise ValueError("Secret key cannot be empty.")
    return "".join(chr(ord(ch) ^ ord(key[i % len(key)])) for i, ch in enumerate(text))


def hide_message(image_path: Path, message: str, key: str, out_path: Path) -> bytes:
    if not image_path.exists():
        raise FileNotFoundError(f"Cover image not found at: {image_path}")

    img = Image.open(image_path).convert("RGB")
    pixels = list(img.get_flattened_data())

    encrypted_bytes = xor_text(message, key).encode("utf-8")
    payload = struct.pack("!I", len(encrypted_bytes)) + encrypted_bytes

    bits = []
    for byte in payload:
        for shift in range(7, -1, -1):
            bits.append((byte >> shift) & 1)

    if len(bits) > len(pixels) * 3:
        raise ValueError("Message is too large for this image.")

    bit_idx = 0
    new_pixels = []
    for r, g, b in pixels:
        vals = [r, g, b]
        for j in range(3):
            if bit_idx < len(bits):
                vals[j] = (vals[j] & ~1) | bits[bit_idx]
                bit_idx += 1
        new_pixels.append(tuple(vals))

    stego = Image.new("RGB", img.size)
    stego.putdata(new_pixels)
    stego.save(out_path, "PNG")

    return out_path.read_bytes()


if __name__ == "__main__":
    cover_file = BASE_DIR / "input_image.png"
    stego_file = BASE_DIR / "stego_image.png"

    message = input("Enter secret message: ")
    key = input("Enter secret key: ").strip()

    img_bytes = hide_message(cover_file, message, key, stego_file)

    client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    client.connect((HOST, PORT))
    client.sendall(struct.pack("!Q", len(img_bytes)) + img_bytes)
    client.close()

    print(f"Saved {stego_file.name} and sent to server.")


# Enter secret message: GOOD MORNING
# Enter secret key: JNTU
# Saved stego_image.png and sent to server.

# Server waiting on 127.0.0.1:5001...
# Connected by: ('127.0.0.1', 53849)
# Enter secret key to decrypt: JNTU
# Saved received_stego_image.png
# Decrypted message: GOOD MORNING