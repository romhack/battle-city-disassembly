#!/usr/bin/env python3
"""
Battle City NES Level Data Converter

Converts binary level data from Battle City (NES) to ASCII art and vice versa.
Each byte contains 2 nibbles (4 bits each) representing block types 0-F.
Levels are always 13 blocks wide and 13 blocks tall.
"""

# Block type to ASCII character mapping
# Battle City tile types
BLOCK_MAP = {
    0x0: ']',  # Right brick wall
    0x1: '_',  # Down brick wall
    0x2: '[',  # Left brick wall
    0x3: '-',  # Up brick wall
    0x4: '#',  # Full brick block
    0x5: '}',  # Right armor wall
    0x6: 'v',  # Down armor wall
    0x7: '{',  # Left armor wall
    0x8: '^',  # Up armor wall
    0x9: '@',  # Full armor block
    0xA: '~',  # Water block
    0xB: 'T',  # Tree block
    0xC: '*',  # Ice block
    0xD: ' ',  # Empty space (default)
    0xE: ' ',  # Empty space (alternate)
    0xF: ' ',  # Empty space (alternate)
}

# Reverse mapping: ASCII character to block type (space maps to 0xD by default)
CHAR_TO_BLOCK = {' ': 0xD}  # Default empty block is 0xD
for block, char in BLOCK_MAP.items():
    if char not in CHAR_TO_BLOCK:
        CHAR_TO_BLOCK[char] = block

def convert_battle_city_level(input_file, output_file):
    """
    Convert Battle City binary level data to ASCII art.
    Level width is fixed at 13 blocks (Battle City standard).
    
    Battle City level format: 13x13 blocks with 1 padding nibble after each row.
    Each row: 13 blocks + 1 padding = 14 nibbles = 7 bytes per row
    Total: 13 rows × 7 bytes = 91 bytes
    
    Args:
        input_file: Path to binary level file
        output_file: Path to output ASCII file
    """
    LEVEL_WIDTH = 13   # Battle City levels are 13 blocks wide
    LEVEL_HEIGHT = 13  # Battle City levels are 13 blocks tall
    NIBBLES_PER_ROW = 14  # 13 blocks + 1 padding nibble
    
    try:
        # Read binary data
        with open(input_file, 'rb') as f:
            data = f.read()
        
        # Convert bytes to block types, accounting for padding nibbles
        lines = []
        nibble_index = 0
        
        for row in range(LEVEL_HEIGHT):
            row_blocks = []
            
            for col in range(LEVEL_WIDTH):
                # Calculate byte and nibble position
                byte_index = nibble_index // 2
                is_low_nibble = (nibble_index % 2) == 1
                
                if byte_index >= len(data):
                    row_blocks.append('?')
                else:
                    byte = data[byte_index]
                    if is_low_nibble:
                        # Low nibble (bits 0-3)
                        block_value = byte & 0x0F
                    else:
                        # High nibble (bits 4-7)
                        block_value = (byte >> 4) & 0x0F
                    
                    row_blocks.append(BLOCK_MAP.get(block_value, '?'))
                
                nibble_index += 1
            
            # Skip the padding nibble at the end of each row
            nibble_index += 1
            
            lines.append(''.join(row_blocks))
        
        ascii_art = '\n'.join(lines)
        
        # Save to file
        with open(output_file, 'w', encoding='utf-8') as f:
            f.write(ascii_art)
        print(f"Battle City level saved to: {output_file}")
        print(f"Level dimensions: {LEVEL_WIDTH} x {LEVEL_HEIGHT} = {LEVEL_WIDTH * LEVEL_HEIGHT} blocks")
        print(f"Total bytes read: {len(data)} (expected: 91 bytes)")
        print(f"Format: {LEVEL_WIDTH} blocks + 1 padding nibble per row")
        
    except FileNotFoundError:
        print(f"Error: File '{input_file}' not found")
    except Exception as e:
        print(f"Error: {e}")

def convert_ascii_to_binary(input_file, output_file):
    """
    Convert ASCII art level to Battle City binary level data.
    
    Battle City level format: 13x13 blocks with 1 padding nibble after each row.
    Each row: 13 blocks + 1 padding = 14 nibbles = 7 bytes per row
    Total: 13 rows × 7 bytes = 91 bytes
    
    Args:
        input_file: Path to ASCII text file
        output_file: Path to output binary file
    """
    LEVEL_WIDTH = 13   # Battle City levels are 13 blocks wide
    LEVEL_HEIGHT = 13  # Battle City levels are 13 blocks tall
    PADDING_VALUE = 0xD  # Use empty space (0xD) for padding
    
    try:
        # Read ASCII art
        with open(input_file, 'r', encoding='utf-8') as f:
            lines = f.read().splitlines()
        
        # Validate level dimensions
        if len(lines) != LEVEL_HEIGHT:
            print(f"Warning: Expected {LEVEL_HEIGHT} rows, got {len(lines)}")
        
        # Convert ASCII to nibbles
        nibbles = []
        for row_idx, line in enumerate(lines[:LEVEL_HEIGHT]):
            # Pad or trim line to exact width
            line = line.ljust(LEVEL_WIDTH)[:LEVEL_WIDTH]
            
            # Convert each character to block type
            for char in line:
                if char in CHAR_TO_BLOCK:
                    nibbles.append(CHAR_TO_BLOCK[char])
                else:
                    print(f"Warning: Unknown character '{char}' at row {row_idx + 1}, using space")
                    nibbles.append(0xD)  # Default to empty space
            
            # Add padding nibble at end of row
            nibbles.append(PADDING_VALUE)
        
        # Convert nibbles to bytes
        binary_data = bytearray()
        for i in range(0, len(nibbles), 2):
            if i + 1 < len(nibbles):
                # Combine two nibbles into one byte (high nibble first)
                byte = (nibbles[i] << 4) | nibbles[i + 1]
            else:
                # Odd number of nibbles (shouldn't happen with padding)
                byte = nibbles[i] << 4
            binary_data.append(byte)
        
        # Save to binary file
        with open(output_file, 'wb') as f:
            f.write(binary_data)
        
        print(f"Battle City level saved to: {output_file}")
        print(f"Level dimensions: {LEVEL_WIDTH} x {LEVEL_HEIGHT} = {LEVEL_WIDTH * LEVEL_HEIGHT} blocks")
        print(f"Total bytes written: {len(binary_data)} (expected: 91 bytes)")
        
    except FileNotFoundError:
        print(f"Error: File '{input_file}' not found")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 3:
        print("Battle City Level Converter")
        print("Usage:")
        print("  Binary to ASCII: python battle_city_level_converter.py <input.bin> <output.txt>")
        print("  ASCII to Binary: python battle_city_level_converter.py <input.txt> <output.bin>")
        print("\nExamples:")
        print("  python battle_city_level_converter.py level_01.bin level_01.txt")
        print("  python battle_city_level_converter.py level_01.txt level_01.bin")
        sys.exit(1)
    
    input_file = sys.argv[1]
    output_file = sys.argv[2]
    
    # Determine conversion direction based on file extensions
    if input_file.lower().endswith('.bin') and output_file.lower().endswith('.txt'):
        print("Converting: Binary to ASCII")
        convert_battle_city_level(input_file, output_file)
    elif input_file.lower().endswith('.txt') and output_file.lower().endswith('.bin'):
        print("Converting: ASCII to Binary")
        convert_ascii_to_binary(input_file, output_file)
    else:
        print("Error: Cannot determine conversion direction from file extensions")
        print("Use .bin -> .txt for binary to ASCII conversion")
        print("Use .txt -> .bin for ASCII to binary conversion")
        sys.exit(1)