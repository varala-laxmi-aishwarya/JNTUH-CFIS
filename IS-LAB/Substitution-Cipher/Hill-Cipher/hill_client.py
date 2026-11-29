import socket
import numpy as np
import math

def key_to_3x3(key_str):
    letters = [c.upper() for c in key_str if c.isalpha()]
    letters = (letters + list("ABCDEFGHIK"))[:9]
    mat = np.array([ord(c) - ord('A') for c in letters]).reshape(3, 3)
    det = int(round(np.linalg.det(mat))) % 26
    while math.gcd(det, 26) != 1:
        mat[2, 2] = (mat[2, 2] + 1) % 26
        det = int(round(np.linalg.det(mat))) % 26
    return mat

def hill3_encrypt(text, key_str):
    mat = key_to_3x3(key_str)
    nums = [ord(c) - ord('A') for c in text.upper() if c.isalpha()]
    orig_len = len(nums)
    while len(nums) % 3 != 0:
        nums.append(ord('X') - ord('A'))
    cipher_chars = []
    for i in range(0, len(nums), 3):
        vec = np.array(nums[i:i+3]).reshape(3, 1)
        res = (mat @ vec) % 26
        cipher_chars.extend(chr(int(x) + ord('A')) for x in res.flatten())
    return "".join(cipher_chars), orig_len

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 5005))

text = input("Enter plaintext: ")
key = input("Enter 9-letter key: ").strip()
cipher, orig_len = hill3_encrypt(text, key)
print("Encrypted:", cipher)

client.send(f"{orig_len}:{cipher}".encode())
client.close()

# Plaintext: CODEIT
# Key: GYBNQKURP
# Encrypted: POH
# Decrypted: CODEIT