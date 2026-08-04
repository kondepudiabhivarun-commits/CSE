# Step 1: Choose the operation
print("1. Encrypt text")
print("2. Decrypt text")
choice = input("Choose an option (1 or 2): ").strip()

if choice not in ['1', '2']:
    print("Invalid option. Exiting program.")
    exit()

# Step 2: Get the secret key
key = int(input("Enter key value: "))
lines = []

# Step 3: Get the multiline text input
print("\nEnter your text (Press Enter on an empty line to finish):")
while True:
    text = input()
    if text == "":
        break
    lines.append(text)

# Step 4: Process the text based on the choice
processed_lines = []

if choice == '1':
    # ENCRYPTION: Shift forward by adding the key
    for line in lines:
        enc_line = "".join([chr(ord(char) + key) for char in line])
        processed_lines.append(enc_line)
    
    print("\n--- Encrypted Message ---")
    print("\n".join(processed_lines))

elif choice == '2':
    # DECRYPTION: Shift backward by subtracting the key
    for line in lines:
        dec_line = "".join([chr(ord(char) - key) for char in line])
        processed_lines.append(dec_line)
    
    print("\n--- Decrypted Message ---")
    print("\n".join(processed_lines))

