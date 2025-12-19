LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Control IS
	PORT(
		Start  : IN  std_logic;
		Step   : IN  std_logic;
		clk    : IN  std_logic;
		iReset : IN  std_logic;
		Reset  : OUT std_logic;
		Opau   : OUT std_logic;
		Enable : OUT std_logic
	);
END Control;

ARCHITECTURE LogicFunction OF Control IS

	COMPONENT Control_ROM
		PORT(
			address : IN  std_logic_vector(4 downto 0) := "00000";
			data    : OUT std_logic_vector(5 downto 0)
		);
	END COMPONENT;

	COMPONENT FFD
		PORT(
			CLK   : IN  std_logic;
			RESET : IN  std_logic;
			SET   : IN  std_logic;
			D     : IN  std_logic;
			EN    : IN  std_logic;
			Q     : OUT std_logic
		);
	END COMPONENT;

	signal state      : std_logic_vector(2 downto 0) := "000";
	signal next_state : std_logic_vector(2 downto 0);

	signal sig_enable : std_logic;
	signal sig_reset  : std_logic;
	signal sig_opau   : std_logic;

BEGIN

	u1_Control_ROM : Control_ROM
	PORT MAP(
		address(0) => state(0),
		address(1) => state(1),
		address(2) => state(2),
		address(3) => Start,
		address(4) => Step,

		data(0) => next_state(0),
		data(1) => next_state(1),
		data(2) => next_state(2),
		data(3) => sig_enable,
		data(4) => sig_reset,
		data(5) => sig_opau
	);

	u_state_ff0 : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => next_state(0),
		EN    => '1',
		Q     => state(0)
	);

	u_state_ff1 : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => next_state(1),
		EN    => '1',
		Q     => state(1)
	);

	u_state_ff2 : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => next_state(2),
		EN    => '1',
		Q     => state(2)
	);


	enable_FFD : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => sig_enable,
		EN    => '1',
		Q     => Enable
	);

	reset_FFD : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => sig_reset,
		EN    => '1',
		Q     => Reset
	);

	opau_FFD : FFD
	PORT MAP(
		CLK   => clk,
		RESET => iReset,
		SET   => '0',
		D     => sig_opau,
		EN    => '1',
		Q     => Opau
	);

END LogicFunction;
