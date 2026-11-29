import socket


def otp_decrypt(cipher, key):
    return "".join(
        chr(((ord(c) - 65) - (ord(k) - 65)) % 26 + 65)
        for c, k in zip(cipher, key)
    )


server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.bind(("127.0.0.1", 5006))
server.listen(1)
print("OTP server waiting...")

conn, addr = server.accept()
cipher, key = conn.recv(2048).decode().split("|", 1)
print("Received cipher:", cipher)
print("Received OTP key:", key)
print("Decrypted message:", otp_decrypt(cipher, key))

conn.close()
server.close()