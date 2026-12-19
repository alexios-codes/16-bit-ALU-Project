library IEEE;
use ieee.std_logic_1164.all;
-- This is the package that we will use for the implementation of the 16 bit ALU --
-- It contains all the basic gates/components & the one bit alu --

package alu1bit_pkg is

	-- Basic Gates --
	component and_gate is
		port(in1, in2: in std_logic;
			  out1: out std_logic);
	end component;

	component or_gate is
		port(in1, in2: in std_logic;
			  out1: out std_logic);
	end component;

	component xor_gate is
		port(in1, in2: in std_logic;
			  out1: out std_logic);
		end component;

	component inverter is
		port(in1: in std_logic;
			  out1: out std_logic);
	end component;

	-- Adder --
	component fulladder is
		port(in1, in2, cin: in std_logic;
			  sum, cout: out std_logic);
	end component;

	-- Multiplexers --
	component mul2in1 is 
		port(in1, in2, op: in std_logic;
			  out1: out std_logic);
	end component;

	component mul4in1 is
		port(and_gate, or_gate, sum, xor_gate: in std_logic;
			  op: in std_logic_vector(1 downto 0);
			  result: out std_logic);
	end component;
		 
	-- 1-bit ALU --
	component alu_1bit is
		port(a, b, ainvert, binvert, alu_cin: in std_logic;
			  alu_op: in std_logic_vector(1 downto 0);
			  alu_cout, finalresult: out std_logic);
	end component;

end package alu1bit_pkg;