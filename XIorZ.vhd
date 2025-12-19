LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY XIorZ IS
	PORT(
		Xi: IN std_logic_vector(5 downto 0);
		Start, Step: IN std_logic;
		R: OUT std_logic_vector(5 downto 0);
		RESET: OUT std_logic
	);
END XIorZ;

ARCHITECTURE structural OF XIorZ IS

COMPONENT Yor0
	PORT(
	Y: IN std_logic_vector(5 downto 0);
	OPa: IN std_logic;
	Yor0: OUT std_logic_vector(5 downto 0)
	);
END COMPONENT;

signal sig_cbo: std_logic;

BEGIN
	U1_Yor0: Yor0
		PORT MAP(
			Y => Xi,
			OPa => Start AND Step,
			Yor0 => R
		);
	
	RESET <= Start AND (NOT Step);
END structural;
