LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Adder IS
	PORT(
		X: IN std_logic_vector(9 downto 0);
		Y: IN std_logic_vector(9 downto 0);
		R: OUT std_logic_vector(9 downto 0);
		OV: OUT std_logic
	);
END Adder;

ARCHITECTURE structural OF Adder IS

COMPONENT AU_Module
	PORT(
		A: IN std_logic_vector(9 downto 0);
		B: IN std_logic_vector(9 downto 0);
		CBi: IN std_logic;
		OPau: IN std_logic;
		OV: OUT std_logic;
		CBo: OUT std_logic;
		R: OUT std_logic_vector(9 downto 0)
	);
END COMPONENT;

signal sig_cbo: std_logic;

BEGIN
	U1_AU_Module: AU_Module
		PORT MAP(
			A => X,
			B => Y,
			CBi => '0',
			OV => OV,
			CBo => sig_cbo,
			OPau => '0',
			R => R
		);

END structural;
