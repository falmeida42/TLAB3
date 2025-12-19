LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Yor0 IS
	PORT(
	Y: IN std_logic_vector(5 downto 0);
	OPa: IN std_logic;
	Yor0: OUT std_logic_vector(5 downto 0)
	);
END Yor0;

ARCHITECTURE LogicFunction OF Yor0 IS
BEGIN
  Yor0(0) <= Y(0) AND (NOT OPa);
  Yor0(1) <= Y(1) AND (NOT OPa);
  Yor0(2) <= Y(2) AND (NOT OPa);
  Yor0(3) <= Y(3) AND (NOT OPa);
  Yor0(4) <= Y(4) AND (NOT OPa);
  Yor0(5) <= Y(5) AND (NOT OPa);
  
END LogicFunction;