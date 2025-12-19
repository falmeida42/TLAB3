LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY REG IS
PORT(CLK, RESET, ENABLE: IN std_logic;
		D: IN std_logic_vector(9 downto 0);
		OVi: IN std_logic;
		Q : OUT std_logic_vector(9 downto 0);
		OV : OUT std_logic);
END REG;

ARCHITECTURE structural OF REG IS

COMPONENT FFD
		PORT(CLK : in std_logic;
		RESET : in std_logic;
		SET : in std_logic;
		D : IN std_logic;
		EN : IN std_logic;
		Q : out std_logic);
END COMPONENT;
		
BEGIN

	U0_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(0),
			Q => Q(0),
			SET => '0',
			RESET => RESET
		);
		
	U1_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(1),
			Q => Q(1),
			SET => '0',
			RESET => RESET
		);
	
	U2_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(2),
			Q => Q(2),
			SET => '0',
			RESET => RESET
		);	

	U3_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(3),
			Q => Q(3),
			SET => '0',
			RESET => RESET
		);	
		
	U4_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(4),
			Q => Q(4),
			SET => '0',
			RESET => RESET
		);
	
	U5_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(5),
			Q => Q(5),
			SET => '0',
			RESET => RESET
		);

	U6_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(6),
			Q => Q(6),
			SET => '0',
			RESET => RESET
		);

	U7_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(7),
			Q => Q(7),
			SET => '0',
			RESET => RESET
		);
		
	U8_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(8),
			Q => Q(8),
			SET => '0',
			RESET => RESET
	   );
	
	U9_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => D(9),
			Q => Q(9),
			SET => '0',
			RESET => RESET
		);
		
	U10_FFD: FFD
		PORT MAP(
			CLK => CLK,
			EN => ENABLE,
			D => OVi,
			Q => OV,
			SET => '0',
			RESET => RESET
		);

END structural;