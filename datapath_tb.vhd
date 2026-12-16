library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath_tb is
end datapath_tb;

architecture behaviour of datapath_tb is 
        signal clk, reset   : STD_LOGIC := '0';
        signal memwrite : STD_LOGIC;
        signal writeData,dataAddr : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut : entity work.DataPath
            port map(
                clk=>clk,
                reset=>reset,
                writeData => writeData,
                dataAddr => dataAddr,
                memwrite => memwrite
            );
    
    process 
        constant clkperiod : time := 100 ns;
    begin 
        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        for i in  1 to 20 loop
            clk<='0'; wait for clkperiod/2;
            clk<='1'; wait for clkperiod/2;
        end loop;
        wait;
    end process;
end behaviour;