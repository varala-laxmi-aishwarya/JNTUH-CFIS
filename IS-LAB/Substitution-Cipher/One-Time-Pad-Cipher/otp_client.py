import socket
import secrets


def otp_encrypt(text):
    letters = [c.upper() for c in text if c.isalpha()]
    key = "".join(secrets.choice("ABCDEFGHIJKLMNOPQRSTUVWXYZ") for _ in letters)
    cipher = "".join(
        chr(((ord(p) - 65) + (ord(k) - 65)) % 26 + 65)
        for p, k in zip(letters, key)
    )
    return cipher, key


client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 5006))

text = input("Enter plaintext: ")
cipher, key = otp_encrypt(text)
print("Generated OTP Key:", key)
print("Encrypted:", cipher)

client.send(f"{cipher}|{key}".encode())
client.close()

# Sample Input: Plaintext = QUANTUMKEY
# Generated OTP Key: LDPFQVIEPF
# Encrypted: BXPIDBEOLD

# OTP server waiting...
# Received cipher: BXPIDBEOLD
# Received OTP key: LDPFQVIEPF
# Decrypted message: KUANTUMKEG
