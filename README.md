# hex0rgb — RGB ↔ HEX Converter

A lightweight batch script for converting between RGB and HEX color representations on Windows.

## Overview

`hex0rgb` is a command-line tool written in Windows Batch that provides bidirectional color conversion:

- **RGB → HEX**: Convert decimal RGB values (0–255 each) to a hexadecimal color code
- **HEX → RGB**: Parse a 6-digit hexadecimal color code back into RGB components

## Usage

Run the script directly from the Command Prompt or by double-clicking:

```
rgb_hex.bat
```

### Menu

```
RGB to HEX Converter
1. RGB to HEX
2. HEX to RGB
3. Exit
Select action:
```

### RGB → HEX

1. Select option `1`
2. Enter the Red, Green, and Blue values (each 0–255)
3. The script outputs the corresponding HEX code (e.g., `#FFA500`)

**Input prompt:**
```
Enter R (0-255): 255
Enter G (0-255): 165
Enter B (0-255): 0
RGB(255,165,0) = #FFA500
```

### HEX → RGB

1. Select option `2`
2. Enter a HEX color code with or without the leading `#` (e.g., `#40E0D0` or `40E0D0`)
3. The script outputs the corresponding RGB triple

**Input prompt:**
```
Enter HEX (e.g. #FFA500 or FFA500): #40E0D0
#40E0D0 = RGB(64,224,208)
```

## Technical Details

### Architecture

The script uses three functional subroutines:

| Subroutine | Purpose |
|---|---|
| `:dec2hex` | Converts a decimal number (0–255) to two-character HEX string |
| `:hex2dec` | Converts a two-character HEX string to decimal number |
| `:lenloop` | Counts string length via character-wise iteration |

### Color Model

- **RGB**: Additive color model using Red, Green, Blue channels, each 0–255 (8 bits per channel)
- **HEX**: Hexadecimal representation — `RRGGBB` where each pair is a 0–255 value in base-16

### Conversion Logic

#### Decimal to HEX (`:dec2hex`)

```
first = num / 16       → high nibble
second = num % 16      → low nibble
result = hex_chars[first] + hex_chars[second]
```

#### HEX to Decimal (`:hex2dec`)

```
for each character (0..1):
    dec = dec * 16 + hex_chars.indexOf(char)
```

### Validation

- RGB values are checked to be within the 0–255 range
- HEX input must be exactly 6 characters (after stripping optional `#`)
- Invalid input redirects to an error message and returns to the menu

## Limitations

- **Batch math**: Arithmetic is limited to 32-bit signed integers (sufficient for 0–255)
- **No lowercase HEX**: The lookup table uses uppercase letters (`A–F`); lowercase input will produce incorrect results
- **No input sanitization**: Non-numeric input may cause script errors
- **String length detection**: Uses a loop with string slicing; inefficient for long strings but adequate for 6-char HEX

## Requirements

- Windows 2000 or later
- No external dependencies — uses only built-in `cmd.exe` commands

## Examples

| RGB | HEX | Color |
|---|---|---|
| `rgb(255, 165, 0)` | `#FFA500` | Orange |
| `rgb(64, 224, 208)` | `#40E0D0` | Turquoise |
| `rgb(0, 0, 0)` | `#000000` | Black |
| `rgb(255, 255, 255)` | `#FFFFFF` | White |
| `rgb(255, 0, 0)` | `#FF0000` | Red |
| `rgb(0, 255, 0)` | `#00FF00` | Green |
| `rgb(0, 0, 255)` | `#0000FF` | Blue |
