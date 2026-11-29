import socket


def normalize_key(key):
    cleaned = "".join(c.upper() for c in key if c.isalpha()).replace("J", "I")
    return "".join(dict.fromkeys(cleaned))


def generate_table(key):
    key = normalize_key(key)
    alphabet = "ABCDEFGHIKLMNOPQRSTUVWXYZ"
    table_chars = key + "".join(c for c in alphabet if c not in key)
    return [list(table_chars[i:i + 5]) for i in range(0, 25, 5)]


def prepare_text(text):
    text = "".join(c.upper() for c in text if c.isalpha()).replace("J", "I")
    pairs = []
    i = 0
    while i < len(text):
        a = text[i]
        if i + 1 < len(text):
            b = text[i + 1]
            if a == b:
                pairs.append(a + "X")
                i += 1
            else:
                pairs.append(a + b)
                i += 2
        else:
            pairs.append(a + "X")
            i += 1
    return "".join(pairs)


def find_pos(table, char):
    for r, row in enumerate(table):
        if char in row:
            return r, row.index(char)
    raise ValueError(f"Character not in Playfair table: {char}")


def playfair_encrypt(text, key):
    table = generate_table(key)
    prepared = prepare_text(text)
    cipher = ""
    for i in range(0, len(prepared), 2):
        r1, c1 = find_pos(table, prepared[i])
        r2, c2 = find_pos(table, prepared[i + 1])
        if r1 == r2:
            cipher += table[r1][(c1 + 1) % 5] + table[r2][(c2 + 1) % 5]
        elif c1 == c2:
            cipher += table[(r1 + 1) % 5][c1] + table[(r2 + 1) % 5][c2]
        else:
            cipher += table[r1][c2] + table[r2][c1]
    return cipher


client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect(("127.0.0.1", 5000))

text = input("Enter plaintext: ")
key = input("Enter secret key: ")
ciphertext = playfair_encrypt(text, key)

print("Encrypted Text:", ciphertext)
client.send(ciphertext.encode())

client.close()

# Sample Input: Plaintext = MONSOON
# Key = DECCAN
# Sample Output: Encrypted = OPCUMYPA  
# Decrypted digraphs = MONSXOON