library ieee;
use ieee.std_logic_1164.all;

-- Control circuit that defines what operation the ALU will do based on the opcode --

entity control_circuit is
	port(opcode: in std_logic_vector(2 downto 0); -- The opcode is a three bit number -- 
		  operation: out std_logic_vector(1 downto 0); -- The operation is a two bit number --
		  ainvert, binvert, cin: out std_logic);
end control_circuit;


architecture behavioral of control_circuit is
begin
	-- Choosing the operation depending on the opcode --
	process(opcode)
	begin
	-- Initialization of values to avoid errors in case opcode = 111 --
	operation <= "00"; ainvert <= '0'; binvert <= '0'; cin<= '0'; 
	
		case opcode is 
			-- and --
			when "000" => 
				operation <= "00"; ainvert <= '0'; binvert <= '0'; cin<= '0'; 
				
			-- or --
			when "001" => 
				operation <= "01"; ainvert <= '0'; binvert <= '0'; cin <= '0'; 
				
			-- add --
			when "010" =>
				operation <= "10"; ainvert <= '0'; binvert <= '0'; cin <= '0';
				
			-- sub --
			when "011" =>
				operation <= "10"; ainvert <= '0'; binvert <= '1'; cin <= '1';
				
			-- nor --	
			when "100" =>
				operation <= "00"; ainvert <= '1'; binvert <= '1'; cin <= '0';
				
			-- nand --
			when "101" =>
				operation <= "01"; ainvert <= '1'; binvert <= '1'; cin <= '0';
				
			-- xor --
			when "110" =>
				operation <= "11"; ainvert <= '0'; binvert <= '0'; cin<= '0'; 
			
			-- When opcode is 111 --
			when others => null;
		end case;
	end process;
end behavioral;
			