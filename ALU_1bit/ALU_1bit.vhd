library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Declaration of the one bit ALU --
entity alu_1bit is
    port(a, b, ainvert, binvert, alu_cin: in std_logic;
          alu_op: in std_logic_vector(1 downto 0);
          alu_cout, finalresult: out std_logic);
end alu_1bit;

architecture structural of alu_1bit is

-- Components that will be needed to implement the ALU --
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

component fulladder is
    port(in1, in2, cin: in std_logic;
          sum, cout: out std_logic);
end component;

component mul2in1 is 
    port(in1, in2, op: in std_logic;
          out1: out std_logic);
end component;

component mul4in1 is
    port(and_gate, or_gate, sum, xor_gate: in std_logic;
          op: in std_logic_vector(1 downto 0);
          result: out std_logic);
end component;

-- Signals --
signal S_a: std_logic;
signal S_b: std_logic;
signal S_ainvert: std_logic;
signal S_binvert: std_logic;
signal S_and: std_logic;
signal S_or: std_logic;
signal S_fulladder: std_logic;
signal S_xor: std_logic;

-- Port mapping, matching the inputs/outputs to signals --
begin
    U0: inverter port map(in1 => a, 
								  out1 => S_ainvert);
								  
    U1: inverter port map(in1 => b, 
								  out1 => S_binvert);
								  
    U2: mul2in1 port map(in1 => a, 
	                      in2 => S_ainvert, 
								 op => ainvert, 
								 out1 => S_a);
								 
    U3: mul2in1 port map(in1 => b, 
								 in2 => S_binvert, 
								 op => binvert, 
								 out1 => S_b);
								 
    U4: and_gate port map(in1 => S_a, 
								  in2 => S_b, 
								  out1 => S_and);
								  
    U5: or_gate port map(in1 => S_a, 
								 in2 => S_b, 
								 out1 => S_or);
								 
    U6: fulladder port map(in1 => S_a, 
									in2 => S_b, 
									cin => alu_cin, 
									cout => alu_cout, 
									sum => S_fulladder);
									
    U7: xor_gate port map(in1 => S_a, 
								  in2 => S_b, 
								  out1 => S_xor);
								  
    U8: mul4in1 port map(and_gate => S_and, 
								 or_gate => S_or, 
								 sum => S_fulladder, 
								 xor_gate => S_xor, 
								 op => alu_op, 
								 result => finalresult); 
end structural;