from io import BytesIO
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


def recv_exact(conn: socket.socket, size: int) -> bytes:
    buf = b""
    while len(buf) < size:
        chunk = conn.recv(min(4096, size - len(buf)))
        if not chunk:
            raise ConnectionError("Connection closed early.")
        buf += chunk
    return buf


def extract_message(img_bytes: bytes, key: str, out_path: Path) -> str:
    img = Image.open(BytesIO(img_bytes)).convert("RGB")
    img.save(out_path, "PNG")

    bits = []
    for r, g, b in img.get_flattened_data():
        bits.extend((r & 1, g & 1, b & 1))

    msg_len = 0
    for bit in bits[:32]:
        msg_len = (msg_len << 1) | bit

    start = 32
    end = start + msg_len * 8
    if end > len(bits):
        raise ValueError("Corrupted data or invalid stego image.")

    raw_bytes = bytearray()
    for i in range(start, end, 8):
        val = 0
        for bit in bits[i:i + 8]:
            val = (val << 1) | bit
        raw_bytes.append(val)

    encrypted_text = bytes(raw_bytes).decode("utf-8")
    return xor_text(encrypted_text, key)


if __name__ == "__main__":
    server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    server.bind((HOST, PORT))
    server.listen(1)
    print("Server waiting on 127.0.0.1:5001...")

    conn, addr = server.accept()
    print("Connected by:", addr)

    img_size = struct.unpack("!Q", recv_exact(conn, 8))[0]
    img_bytes = recv_exact(conn, img_size)
    conn.close()
    server.close()

    key = input("Enter secret key to decrypt: ").strip()
    saved_file = BASE_DIR / "received_stego_image.png"
    secret = extract_message(img_bytes, key, saved_file)

    print(f"Saved {saved_file.name}")
    print("Decrypted message:", secret)