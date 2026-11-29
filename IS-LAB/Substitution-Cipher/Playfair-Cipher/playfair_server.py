import socket


def normalize_key(key):
    cleaned = "".join(c.upper() for c in key if c.isalpha()).replace("J", "I")
    return "".join(dict.fromkeys(cleaned))


def generate_table(key):
    key = normalize_key(key)
    alphabet = "ABCDEFGHIKLMNOPQRSTUVWXYZ"
    table_chars = key + "".join(c for c in alphabet if c not in key)
    return [list(table_chars[i:i + 5]) for i in range(0, 25, 5)]


def find_pos(table, char):
    for r, row in enumerate(table):
        if char in row:
            return r, row.index(char)
    raise ValueError(f"Character not in Playfair table: {char}")


def clean_decrypted(raw):
    # Remove X placed between two identical letters (e.g., OXO -> OO) and trailing X
    cleaned = []
    i = 0
    while i < len(raw):
        if (
            i + 2 < len(raw)
            and raw[i] == raw[i + 2]
            and raw[i + 1] == "X"
        ):
            cleaned.append(raw[i])
            cleaned.append(raw[i + 2])
            i += 3
        else:
            cleaned.append(raw[i])
            i += 1
    result = "".join(cleaned)
    if result.endswith("X"):
        result = result[:-1]
    return result


def playfair_decrypt(ciphertext, key):
    ciphertext = "".join(c.upper() for c in ciphertext if c.isalpha()).replace("J", "I")
    table = generate_table(key)
    raw_plain = ""
    for i in range(0, len(ciphertext), 2):
        r1, c1 = find_pos(table, ciphertext[i])
        r2, c2 = find_pos(table, ciphertext[i + 1])
        if r1 == r2:
            raw_plain += table[r1][(c1 - 1) % 5] + table[r2][(c2 - 1) % 5]
        elif c1 == c2:
            raw_plain += table[(r1 - 1) % 5][c1] + table[(r2 - 1) % 5][c2]
        else:
            raw_plain += table[r1][c2] + table[r2][c1]
    return raw_plain, clean_decrypted(raw_plain)


server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.bind(("127.0.0.1", 5000))
server.listen(1)

print("server waiting for connection...")
client, address = server.accept()
print("client connected: ", address)

data = client.recv(1024).decode()
print("Received cipher: ", data)

key = input("Enter secret key: ")
raw_plain, cleaned_plain = playfair_decrypt(data, key)
print("Decrypted digraphs:", raw_plain)
print("Decrypted plaintext:", cleaned_plain)

client.close()
server.close()