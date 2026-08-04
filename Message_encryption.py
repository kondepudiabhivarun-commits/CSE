key = int(input("Enter key for encryption/decryption: "))
message = []

print("Enter your text (Press Enter on an empty line to finish):")
while True:
    text = input()
    if text == "":
        break
    message.append(text)

# 1. ENCRYPTION (Direct Shift)
encrypted_lines = []
for line in message:
    # Shift every single character (letters, spaces, punctuation) by the key
    enc_line = "".join([chr(ord(char) + key) for char in line])
    encrypted_lines.append(enc_line)

print("\n--- Encrypted Message ---")
print("\n".join(encrypted_lines))


# 2. DECRYPTION (Exact Reverse)
decrypted_lines = []
for line in encrypted_lines:
    # Subtract the exact same key to bring it back to the original state
    dec_line = "".join([chr(ord(char) - key) for char in line])
    decrypted_lines.append(dec_line)

print("\n--- Decrypted Back to Original ---")
print("\n".join(decrypted_lines))
#ifmmp!xpsme
