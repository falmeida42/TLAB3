LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY TLAB3 IS
	PORT(
		MCLK   : IN std_logic;
		Rst    	: in std_logic;
		Step  : IN std_logic;
		Start  	: in std_logic;
		X    : IN std_logic_vector(5 downto 0);
		Ov    : OUT std_logic;
		sum	   : out std_logic_vector(9 downto 0);
		HEX0  : OUT std_logic_vector(7 downto 0);
		HEX1  : OUT std_logic_vector(7 downto 0);
		HEX2  : OUT std_logic_vector(7 downto 0);
		HEX3  : OUT std_logic_vector(7 downto 0)
	);
END TLAB3;

ARCHITECTURE structural OF TLAB3 IS

COMPONENT CLKDIV
	PORT(
		clk_in: in std_logic;
		clk_out: out std_logic
	);
END COMPONENT;

COMPONENT MultipleSum
	PORT(
		clk   : IN std_logic;
		Rst   : in std_logic;
		xi    : IN std_logic_vector(5 downto 0);
		step  : IN std_logic;
		start : IN std_logic;
		sum   : OUT std_logic_vector(9 downto 0);
		ov    : OUT std_logic
	);
END COMPONENT;

COMPONENT bin2dec
	generic(
		n        : natural := 10;
		ndigits : natural := 3
	);
	port(
		bin : IN std_logic_vector(n-1 downto 0);
		dec : OUT std_logic_vector(ndigits*4-1 downto 0)
	);
END COMPONENT;

COMPONENT int7seg
	PORT(
		d    : IN std_logic_vector(3 downto 0);
		dOut : OUT std_logic_vector(7 downto 0)
	);
END COMPONENT;

signal sig_display_bin     : std_logic_vector(9 downto 0);
signal sig_display_dec     : std_logic_vector(11 downto 0);
signal sig_clk					: std_logic;

BEGIN

	u1_clkdiv: CLKDIV
		PORT MAP(
			clk_in => MCLK,
			clk_out => sig_clk
		);

	u1_multipleSum: MultipleSum
		PORT MAP(
			clk => sig_clk,
			xi => X,
			Rst => Rst,
			step => Step,
			start => Start,
			ov => Ov,
			sum => sig_display_bin
		);

	u1_bin2dec : bin2dec
		PORT MAP(
			bin => sig_display_bin,
			dec => sig_display_dec
		);

	u1_seg0 : int7seg
		PORT MAP(
			d    => sig_display_dec(3 downto 0),
			dOut => HEX0
		);

	u2_seg1 : int7seg
		PORT MAP(
			d    => sig_display_dec(7 downto 4),
			dOut => HEX1
		);

	u3_seg2 : int7seg
		PORT MAP(
			d    => sig_display_dec(11 downto 8),
			dOut => HEX2
		);
	
	 HEX3 <= "11111111";
	 sum <= sig_display_bin;
END structural;
