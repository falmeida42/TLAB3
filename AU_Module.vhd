LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY AU_Module IS
	PORT(
		A: IN std_logic_vector(9 downto 0);
		B: IN std_logic_vector(9 downto 0);
		CBi: IN std_logic;
		OPau: IN std_logic;
		OV: OUT std_logic;
		CBo: OUT std_logic;
		R: OUT std_logic_vector(9 downto 0)
		);
END AU_Module;

ARCHITECTURE LogicFunction OF AU_Module IS
signal sig_b: std_logic_vector(9 downto 0);
signal sig_c: std_logic_vector(9 downto 0);
signal sig_cbi: std_logic;
signal sig_r9: std_logic;
BEGIN
  sig_b(0) <= B(0) XOR OPau;
  sig_b(1) <= B(1) XOR OPau;
  sig_b(2) <= B(2) XOR OPau;
  sig_b(3) <= B(3) XOR OPau;
  sig_b(4) <= B(4) XOR OPau;
  sig_b(5) <= B(5) XOR OPau;
  sig_b(6) <= B(6) XOR OPau;
  sig_b(7) <= B(7) XOR OPau;
  sig_b(8) <= B(8) XOR OPau;
  sig_b(9) <= B(9) XOR OPau;
  
  sig_c(0) <= CBi XOR OPau;
  
  R(0) <= A(0) XOR sig_b(0) XOR sig_c(0);
  sig_c(1) <= (A(0) AND sig_b(0)) OR (sig_c(0) AND (A(0) XOR sig_b(0)));

  R(1) <= A(1) XOR sig_b(1) XOR sig_c(1);
  sig_c(2) <= (A(1) AND sig_b(1)) OR (sig_c(1) AND (A(1) XOR sig_b(1)));

  R(2) <= A(2) XOR sig_b(2) XOR sig_c(2);
  sig_c(3) <= (A(2) AND sig_b(2)) OR (sig_c(2) AND (A(2) XOR sig_b(2)));
  
  R(3) <= A(3) XOR sig_b(3) XOR sig_c(3);
  sig_c(4) <= (A(3) AND sig_b(3)) OR (sig_c(3) AND (A(3) XOR sig_b(3)));
  
  R(4) <= A(4) XOR sig_b(4) XOR sig_c(4);
  sig_c(5) <= (A(4) AND sig_b(4)) OR (sig_c(4) AND (A(4) XOR sig_b(4)));
  
  R(5) <= A(5) XOR sig_b(5) XOR sig_c(5);
  sig_c(6) <= (A(5) AND sig_b(5)) OR (sig_c(5) AND (A(5) XOR sig_b(5)));
  
  R(6) <= A(6) XOR sig_b(6) XOR sig_c(6);
  sig_c(7) <= (A(6) AND sig_b(6)) OR (sig_c(6) AND (A(6) XOR sig_b(6)));

  R(7) <= A(7) XOR sig_b(7) XOR sig_c(7);
  sig_c(8) <= (A(7) AND sig_b(7)) OR (sig_c(7) AND (A(7) XOR sig_b(7)));
  
  R(8) <= A(8) XOR sig_b(8) XOR sig_c(8);
  sig_c(9) <= (A(8) AND sig_b(8)) OR (sig_c(8) AND (A(8) XOR sig_b(8)));

  sig_r9 <= A(9) XOR sig_b(9) XOR sig_c(9);
  R(9) <= sig_r9;
  CBo <= (((A(9) AND sig_b(9)) OR (sig_c(9) AND (A(9) XOR sig_b(9)))) XOR OPau);
  OV <= (NOT A(9) AND NOT sig_b(9) AND sig_r9) OR (A(9) AND sig_b(9) AND NOT sig_r9);

  END LogicFunction;