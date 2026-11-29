import socket

def decrypt_vigenere(ciphertext, key):
    key = "".join([c.upper() for c in key if c.isalpha()])
    result = ""
    key_idx = 0
    for char in ciphertext:
        if char.isalpha():
            shift = ord(key[key_idx % len(key)]) - ord('A')
            base = ord('A') if char.isupper() else ord('a')
            result += chr((ord(char) - base - shift) % 26 + base)
            key_idx += 1
        else:
            result += char
    return result

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.bind(("127.0.0.1", 5000))
server.listen(1)

print("Server waiting for connection...")
client, address = server.accept()
print("Client connected:", address)

data = client.recv(1024).decode()
print("Received cipher:", data)

key = input("Enter secret key: ")
plaintext = decrypt_vigenere(data, key)
print("Decrypted message:", plaintext)

client.close()
server.close()