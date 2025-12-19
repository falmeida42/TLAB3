LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY MUX IS
	PORT(
		A: IN std_logic_vector(9 downto 0);
		B: IN std_logic_vector(9 downto 0);
		OPc: IN std_logic;
		Y: OUT std_logic_vector(9 downto 0)
	);	
END MUX;

ARCHITECTURE LogicFunction OF MUX IS
BEGIN
	Y(0) <= (A(0) AND NOT OPc) or (B(0) AND OPc);
	Y(1) <= (A(1) AND NOT OPc) or (B(1) AND OPc);
	Y(2) <= (A(2) AND NOT OPc) or (B(2) AND OPc);
	Y(3) <= (A(3) AND NOT OPc) or (B(3) AND OPc);
	Y(4) <= (A(4) AND NOT OPc) or (B(4) AND OPc);
	Y(5) <= (A(5) AND NOT OPc) or (B(5) AND OPc);
	Y(6) <= (A(6) AND NOT OPc) or (B(6) AND OPc);
	Y(7) <= (A(7) AND NOT OPc) or (B(7) AND OPc);
	Y(8) <= (A(8) AND NOT OPc) or (B(8) AND OPc);
	Y(9) <= (A(9) AND NOT OPc) or (B(9) AND OPc);
END LogicFunction;
