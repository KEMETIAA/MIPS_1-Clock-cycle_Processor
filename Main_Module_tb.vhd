library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Main_Module_tb is
end Main_Module_tb;

architecture behaviour of Main_Module_tb is
    signal CLK, RST : STD_LOGIC := '0';
    signal memwrite : STD_LOGIC;
    signal Writedata, dataadr : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut : entity work.Main_Module
        port map(
            CLK       => CLK,
            RST       => RST,
            Writedata => Writedata,
            dataadr   => dataadr,
            memwrite  => memwrite
        );

    process
        constant clkperiod : time := 100 ns;
    begin
        RST <= '1';
        wait for 100 ns;
        RST <= '0';
        for i in 1 to 32 loop
            CLK <= '0'; wait for clkperiod/2;
            CLK <= '1'; wait for clkperiod/2;
        end loop;
        wait;
    end process;
end behaviour;
