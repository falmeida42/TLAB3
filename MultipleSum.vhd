LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY MultipleSum IS
	PORT(
		clk   : IN std_logic;
		xi    : IN std_logic_vector(5 downto 0);
		Rst   : in std_logic;
		step  : IN std_logic;
		start : IN std_logic;
		sum   : OUT std_logic_vector(9 downto 0);
		ov    : OUT std_logic
	);
END MultipleSum;

ARCHITECTURE LogicFunction OF MultipleSum IS


COMPONENT Control
	PORT(
		Start, Step, clk, iReset: IN std_logic;
		Reset, Opau, Enable: OUT std_logic
	);
END COMPONENT;

COMPONENT Calculator
	PORT(
		clk   : IN std_logic;
		xi    : IN std_logic_vector(5 downto 0);
		reset	: IN std_logic;
		enable: IN std_logic;
		opau	: IN std_logic;
		sum   : OUT std_logic_vector(9 downto 0);
		ov    : OUT std_logic
	);
END COMPONENT;

signal sig_reset				: std_logic;
signal sig_enable				: std_logic;
signal sig_opau				: std_logic;

BEGIN

	u1_control: Control
		PORT MAP(
			Start => Start,
			Step => Step,
			clk => clk,
			iReset => Rst,
			Reset => sig_reset,
			Enable => sig_enable,
			Opau => sig_opau
		);

	u1_calculator: Calculator
		Port Map(
			clk => clk,
			xi => xi,
			reset => sig_reset,
			enable => sig_enable,
			opau => sig_opau,
			sum => sum,
			ov => ov
		);

END LogicFunction;
