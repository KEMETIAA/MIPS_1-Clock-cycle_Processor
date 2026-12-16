library IEEE;
use IEEE.std_logic_1164.all;

entity SignExtend_tb is
end SignExtend_tb;

architecture tb_arch of SignExtend_tb is 
signal a: STD_LOGIC_VECTOR(15 downto 0);
signal b: STD_LOGIC_VECTOR(31 downto 0);
begin
    uut : entity work.SignExtend
        port map(
            a=>a,
            b=>b
        ); 
    process
    begin
        a<= x"80DC"; wait for 100 ns;
        a<= x"267E"; wait for 100 ns;
        wait;
    end process;
end tb_arch;