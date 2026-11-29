import socket

def encrypt_vigenere(text, key):
    key = "".join([c.upper() for c in key if c.isalpha()])
    result = ""
    key_idx = 0
    for char in text:
        if char.isalpha():
            shift = ord(key[key_idx % len(key)]) - ord('A')
            base = ord('A') if char.isupper() else ord('a')
            result += chr((ord(char) - base + shift) % 26 + base)
            key_idx += 1
        else:
            result += char
    return result

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 5000))

text = input("Enter plaintext: ")
key = input("Enter secret key: ")
ciphertext = encrypt_vigenere(text, key)
print("Encrypted:", ciphertext)

client.send(ciphertext.encode())
client.close()

# Sample Input: Plaintext = KAVERI RIVER
# Key = DELTA
# Sample Output: Encrypted = NEZIIL ULUEV 
# Decrypted = KAVERI RIVER