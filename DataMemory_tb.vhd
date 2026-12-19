library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DataMemory_tb is
end DataMemory_tb;

architecture behaviour of DataMemory_tb is
    signal address : STD_LOGIC_VECTOR(31 downto 0) := x"00000000";
    signal writeData : STD_LOGIC_VECTOR(31 downto 0) := x"00000000";
    signal memWrite : STD_LOGIC:='0';
    signal memRead : STD_LOGIC:='0';
    signal readData : STD_LOGIC_VECTOR(31 downto 0);
    signal clk : STD_LOGIC;
begin
    unitundertest : entity work.DataMemory
            port map(
                clk=>clk,
                address=>address,
                writeData=>writeData,
                memWrite=>memWrite,
                memRead=>memRead,
                readData=>readData
            );

    process
        constant clkperiod : time := 100 ns;
    begin
        for i in 1 to 10 loop
            clk<='0'; wait for clkperiod/2;
            clk<='1'; wait for clkperiod/2;
        end loop;
        wait;
    end process;

    stim_proc:process
        constant clkperiod : time := 100 ns;
    begin
        -- read the first word
        address<=x"00000000";
        writeData<=x"00000000";
        memRead<='1';
        wait for clkperiod;

        -- write to two consecutive words
        memRead<='0';
        writeData<=x"ABCDEF67";
        wait for clkperiod/4;
        memWrite<='1';
        wait for clkperiod*3/4;

        address<=x"00000004";
        writeData<=x"12345678";
        wait for clkperiod;

        -- read the second word
        memWrite<='0';
        memRead<='1';
        wait for clkperiod;

        -- try to write without memWrite
        address<=x"00000000";
        memRead<='0';
        writeData<=x"FFFFFFFF";
        wait for clkperiod;
        memRead<='1';
        wait for clkperiod;

        -- overwrite the first word and read it back
        memRead<='0';
        writeData<=x"67676767";
        wait for clkperiod/4;
        memWrite<='1';
        wait for clkperiod*3/4;
        memWrite<='0';
        memRead<='1';
        wait for clkperiod;

        -- write to the last word and read it back
        address<=x"000000FC";
        memRead<='0';
        writeData<=x"DEADBEEF";
        wait for clkperiod/4;
        memWrite<='1';
        wait for clkperiod*3/4;
        memWrite<='0';
        memRead<='1';
        wait;
    end process;

end behaviour;
