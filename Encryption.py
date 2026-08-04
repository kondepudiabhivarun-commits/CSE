key = int(input("Enter key for encryption : "))
message = []

print("Enter the text you want to encrypt (Press Enter on an empty line to finish):")
while True:
    text = input().strip()
    if text == "":
        break
    message.append(text)

print("\n--- Encrypted Message ---")

# Step 1: Loop through each line in your stored message list
for line in message:
    encrypted_line = []
    
    # Step 2: Loop through every single character (including spaces)
    for char in line:
        if char.isalpha():  # Encrypt only alphabetic letters
            # Determine if it's uppercase (65) or lowercase (97) base
            base = ord('A') if char.isupper() else ord('a')
            
            # Shift the ASCII value and wrap around the 26-letter alphabet
            encrypted_ascii = (ord(char) - base + key) % 26 + base
            encrypted_line.append(chr(encrypted_ascii))
        else:
            # Leave spaces and punctuation completely unchanged
            encrypted_line.append(char)
            
    # Join characters back into a string and print the complete line
    print("".join(encrypted_line))
