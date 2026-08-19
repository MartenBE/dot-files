import sys
import re


def rgb_to_ansi_256(r: int, g: int, b: int) -> int:
    """Converts an RGB color to the nearest 256-color terminal index."""
    # 1. Handle grayscale optimization
    if r == g == b:
        if r < 8:
            return 16
        if r > 248:
            return 231
        return round(((r - 8) / 240) * 23) + 232

    # 2. Standard 6x6x6 color cube calculation
    cube_steps = [0, 95, 135, 175, 215, 255]

    def find_closest_cube_index(value):
        for i in range(5):
            midpoint = (cube_steps[i] + cube_steps[i + 1]) / 2
            if value < midpoint:
                return i
        return 5

    cube_r = find_closest_cube_index(r)
    cube_g = find_closest_cube_index(g)
    cube_b = find_closest_cube_index(b)

    return 16 + (36 * cube_r) + (6 * cube_g) + cube_b


def main():
    # Ensure a hex argument is passed
    if len(sys.argv) < 2:
        print("Usage: python script.py <hex_code>")
        print("Example: python script.py #ff5733")
        sys.exit(1)

    # Clean the input string
    hex_input = sys.argv[1].lstrip("#").strip()

    # Validate 6-character hex format
    if not re.match(r"^[0-9a-fA-F]{6}$", hex_input):
        print(f"Error: '{sys.argv[1]}' is not a valid 6-digit hex code.")
        sys.exit(1)

    # Convert hex to RGB values
    r = int(hex_input[0:2], 16)
    g = int(hex_input[2:4], 16)
    b = int(hex_input[4:6], 16)

    # Calculate index
    ansi_index = rgb_to_ansi_256(r, g, b)

    # Output results
    print(f"Hex: #{hex_input}")
    print(f"RGB: ({r}, {g}, {b})")
    print(f"ANSI Index: {ansi_index}")
    print(f"Text preview: \033[38;5;{ansi_index}m■■■ Sample Text ■■■\033[0m")
    print(f"BG preview:   \033[48;5;{ansi_index}m   \033[0m")


if __name__ == "__main__":
    main()
