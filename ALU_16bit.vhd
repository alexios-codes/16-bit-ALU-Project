library ieee;
use ieee.std_logic_1164.all;

-- Importing the package that contains the 1 bit alu and all the components that implement it --
library work;
use work.alu1bit_pkg.all;

-- ALU 16 bit -- 
entity ALU_16bit is
	port(a, b: in std_logic_vector(15 downto 0);
		  opcode: in std_logic_vector(2 downto 0);
		  finalresult: out std_logic_vector(15 downto 0);
		  overflow: out std_logic);
end ALU_16bit;


architecture structural of ALU_16bit is

	-- Declaration of the control circuit as a component --
	component control_circuit is
		port(opcode: in std_logic_vector(2 downto 0); -- The opcode is a three bit number
			  operation: out std_logic_vector(1 downto 0); -- The operation is a two bit number 
		     ainvert, binvert, cin: out std_logic);
	end component;
	
	-- Signals --
	signal S_operation: std_logic_vector(1 downto 0);
	signal S_ainvert, S_binvert, S_cin: std_logic;
	signal S_carry: std_logic_vector(15 downto 0); -- The carry that goes from alu to alu
	
	-- Port mapping, matching inputs/outputs to signals --
	begin
		CC: control_circuit port map(opcode => opcode, 
											  operation => S_operation, 
											  ainvert => S_ainvert,
											  binvert => S_binvert, 
										     cin => S_cin);
											  
		Gen_ALU : for i in 0 to 15 generate -- Creating 16 one bit alu with a loop
		
			FIRST_ALU: if i=0 generate -- Special case for the first one because the carry in is different	 
				ALU_0: alu_1bit port map(a => a(i), 
												 b => b(i) , 
												 ainvert => S_ainvert, 
												 binvert => S_binvert,
												 alu_cin => S_cin,
												 alu_op => S_operation, 
												 alu_cout => S_carry(i), 
												 finalresult => finalresult(i));
				end generate FIRST_ALU;
			
			ALU_REMAINING: if i > 0 generate -- For all the alu except the first
				ALU_I: alu_1bit port map(a => a(i), 
												 b => b(i) , 
												 ainvert => S_ainvert, 
												 binvert => S_binvert,
												 alu_cin => S_carry(i-1),
												 alu_op => S_operation, 
												 alu_cout => S_carry(i), 
												 finalresult => finalresult(i));
				end generate ALU_REMAINING;
			end generate Gen_ALU;
			
		overflow <= S_carry(15) xor S_carry(14); -- The overflow based on the formula that is given
		
end structural;