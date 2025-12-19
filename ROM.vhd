library ieee;
use ieee.std_logic_1164.all;

ENTITY ax_plus_b_ROM IS
 PORT(
    address : IN  std_logic_vector(5 downto 0);
    data    : OUT std_logic_vector(9 downto 0)
 );
END ax_plus_b_ROM;

ARCHITECTURE logicFunction OF ax_plus_b_ROM IS
BEGIN
    data <=
        "1100111101" when address = "100000" else -- -32 → -195
        "1101000011" when address = "100001" else -- -31 → -189
        "1101001001" when address = "100010" else -- -30 → -183
        "1101001111" when address = "100011" else -- -29 → -177
        "1101010111" when address = "100100" else -- -28 → -171
        "1101011101" when address = "100101" else -- -27 → -165
        "1101100101" when address = "100110" else -- -26 → -159
        "1101101011" when address = "100111" else -- -25 → -153
        "1101110001" when address = "101000" else -- -24 → -147
        "1101110111" when address = "101001" else -- -23 → -141
        "1101111111" when address = "101010" else -- -22 → -135
        "1110000101" when address = "101011" else -- -21 → -129
        "1110001101" when address = "101100" else -- -20 → -123
        "1110010011" when address = "101101" else -- -19 → -117
        "1110011011" when address = "101110" else -- -18 → -111
        "1110100001" when address = "101111" else -- -17 → -105
        "1110100111" when address = "110000" else -- -16 → -99
        "1110101111" when address = "110001" else -- -15 → -93
        "1110110101" when address = "110010" else -- -14 → -87
        "1110111111" when address = "110011" else -- -13 → -81
        "1111000101" when address = "110100" else -- -12 → -75
        "1111001111" when address = "110101" else -- -11 → -69
        "1111010101" when address = "110110" else -- -10 → -63
        "1111011111" when address = "110111" else -- -9  → -57
        "1111100101" when address = "111000" else -- -8  → -51
        "1111101111" when address = "111001" else -- -7  → -45
        "1111110101" when address = "111010" else -- -6  → -39
        "1111111111" when address = "111011" else -- -5  → -33
        "0000000101" when address = "111100" else -- -4  → -27
        "0000001111" when address = "111101" else -- -3  → -21
        "0000010101" when address = "111110" else -- -2  → -15
        "0000011111" when address = "111111" else -- -1  → -9

        "1111111101" when address = "000000" else --  0 → -3
        "0000000011" when address = "000001" else --  1 → 3
        "0000001001" when address = "000010" else --  2 → 9
        "0000010011" when address = "000011" else --  3 → 15
        "0000011101" when address = "000100" else --  4 → 21
        "0000100111" when address = "000101" else --  5 → 27
        "0000110001" when address = "000110" else --  6 → 33
        "0000111011" when address = "000111" else --  7 → 39
        "0001000101" when address = "001000" else --  8 → 45
        "0001001111" when address = "001001" else --  9 → 51
        "0001011001" when address = "001010" else -- 10 → 57
        "0001100011" when address = "001011" else -- 11 → 63
        "0001101101" when address = "001100" else -- 12 → 69
        "0001110111" when address = "001101" else -- 13 → 75
        "0010000001" when address = "001110" else -- 14 → 81
        "0010001011" when address = "001111" else -- 15 → 87
        "0010010101" when address = "010000" else -- 16 → 93
        "0010011111" when address = "010001" else -- 17 → 99
        "0010101001" when address = "010010" else -- 18 → 105
        "0010110011" when address = "010011" else -- 19 → 111
        "0010111101" when address = "010100" else -- 20 → 117
        "0011000111" when address = "010101" else -- 21 → 123
        "0011010001" when address = "010110" else -- 22 → 129
        "0011011011" when address = "010111" else -- 23 → 135
        "0011100101" when address = "011000" else -- 24 → 141
        "0011101111" when address = "011001" else -- 25 → 147
        "0011111001" when address = "011010" else -- 26 → 153
        "0100000011" when address = "011011" else -- 27 → 159
        "0100001101" when address = "011100" else -- 28 → 165
        "0100010111" when address = "011101" else -- 29 → 171
        "0100100001" when address = "011110" else -- 30 → 177
        "0100101011" when address = "011111" else -- 31 → 183

        "0000000000"; -- safety default
END logicFunction;
