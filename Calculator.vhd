LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Calculator IS
	PORT(
		clk   : IN std_logic;
		xi    : IN std_logic_vector(5 downto 0);
		reset	: IN std_logic;
		enable: IN std_logic;
		opau	: IN std_logic;
		sum   : OUT std_logic_vector(9 downto 0);
		ov    : OUT std_logic
	);
END Calculator;

ARCHITECTURE LogicFunction OF Calculator IS


COMPONENT ax_plus_b_ROM
	PORT(
		address : IN std_logic_vector(5 downto 0);
		data    : OUT std_logic_vector(9 downto 0)
	);
END COMPONENT;

COMPONENT Adder
	PORT(
		X  : IN std_logic_vector(9 downto 0);
		Y  : IN std_logic_vector(9 downto 0);
		R  : OUT std_logic_vector(9 downto 0);
		OV : OUT std_logic
	);
END COMPONENT;

COMPONENT REG
	PORT(
		CLK   : IN std_logic;
		RESET : IN std_logic;
		ENABLE: IN std_logic;
		OVi	: IN std_logic;
		OV		: OUT std_logic;
		D     : IN std_logic_vector(9 downto 0);
		Q     : OUT std_logic_vector(9 downto 0)
	);
END COMPONENT;

COMPONENT MUX
	PORT(
		A   : IN std_logic_vector(9 downto 0);
		B   : IN std_logic_vector(9 downto 0);
		OPc : IN std_logic;
		Y   : OUT std_logic_vector(9 downto 0)
	);
END COMPONENT;

signal sig_term_value      : std_logic_vector(9 downto 0);
signal sig_sum_reg         : std_logic_vector(9 downto 0);
signal sig_sum_next        : std_logic_vector(9 downto 0);
signal sig_ovi					: std_logic;

BEGIN

	u1_rom : ax_plus_b_ROM
		PORT MAP(
			address => xi,
			data    => sig_term_value
		);

	u1_adder : Adder
		PORT MAP(
			X  => sig_term_value,
			Y  => sig_sum_reg,
			R  => sig_sum_next,
			OV => sig_ovi
		);

	u1_reg : REG
		PORT MAP(
			CLK   => clk,
			RESET => reset,
			ENABLE => enable,
			OVi 	=> sig_ovi,
			OV 	=> ov,
			D     => sig_sum_next,
			Q     => sig_sum_reg
		);

	u1_mux : MUX
		PORT MAP(
			A   => sig_sum_reg,
			B   => sig_term_value,
			OPc => opau,
			Y   => sum
		);

END LogicFunction;
