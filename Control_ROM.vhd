library ieee;
use ieee.std_logic_1164.all;

ENTITY Control_ROM IS
 PORT(
    address : IN  std_logic_vector(4 downto 0) := "00000";
    data    : OUT std_logic_vector(5 downto 0)
 );
END Control_ROM;

ARCHITECTURE logicFunction OF control_ROM IS
BEGIN
    data <=
        "000000" when address = "00000" else -- State = 000  / Start = 0 / Step = 0 => State = 000 / Enable = 0 / Restart = 0 / Opau = 0
		  "010001" when address = "01000" else -- State = 000  / Start = 1 / Step = 0 => State = 001 / Enable = 0 / Restart = 1 / Opau = 0
		  
		  "010001" when address = "01001" else -- State = 001  / Start = 1 / Step = 0 => State = 001 / Enable = 0 / Restart = 1 / Opau = 0
		  "100010" when address = "11001" else -- State = 001  / Start = 1 / Step = 1 => State = 010 / Enable = 0 / Restart = 0 / Opau = 1
		  
		  "100010" when address = "11010" else -- State = 010  / Start = 1 / Step = 1 => State = 010 / Enable = 0 / Restart = 0 / Opau = 1
		  "001011" when address = "01010" else -- State = 010  / Start = 1 / Step = 0 => State = 011 / Enable = 1 / Restart = 0 / Opau = 0
		  
		  "000100" when address = "11011" else -- State = 011  / Start = 1 / Step = 1 => State = 100 / Enable = 0 / Restart = 0 / Opau = 0
		  
		  "000000" when address = "10100" else -- State = 100  / Start = 0 / Step = 1 => State = 000 / Enable = 0 / Restart = 0 / Opau = 0
		  "000000" when address = "00100" else -- State = 100  / Start = 0 / Step = 0 => State = 000 / Enable = 0 / Restart = 0 / Opau = 0
		  
		  "000100" when address = "01100" else -- State = 100  / Start = 1 / Step = 0 => State = 100 / Enable = 0 / Restart = 0 / Opau = 0
		  "000100" when address = "11011" else -- State = 100  / Start = 1 / Step = 1 => State = 010 / Enable = 0 / Restart = 0 / Opau = 1
		  
        "000000"; -- safety default
		   
END logicFunction;
