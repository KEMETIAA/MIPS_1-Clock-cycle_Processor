library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RegisterFile_tb is
end RegisterFile_tb;

architecture behaviour of RegisterFile_tb is 
       signal read_sel1 :  STD_LOGIC_VECTOR(4 downto 0) := "00000";
       signal read_sel2 :  STD_LOGIC_VECTOR(4 downto 0) := "00000";
       signal write_sel :  STD_LOGIC_VECTOR(4 downto 0) := "00000";
       signal write_data :  STD_LOGIC_VECTOR(31 downto 0) := x"00000000";
       signal write_ena:  STD_LOGIC:='0';
       signal data1:  STD_LOGIC_VECTOR(31 downto 0);
       signal data2:  STD_LOGIC_VECTOR(31 downto 0);
       signal clk:  STD_LOGIC;
begin
    unitundertest : entity work.RegisterFile
            port map(
                read_sel1=>read_sel1,
                read_sel2=>read_sel2,
                write_sel=>write_sel,
                write_data=>write_data,
                write_ena=>write_ena,
                data1=>data1,
                data2=>data2,
                clk=>clk
            );
    
    process 
        constant clkperiod : time := 100 ns;
    begin 
        for i in  1 to 8 loop
            clk<='0'; wait for clkperiod/2;
            clk<='1'; wait for clkperiod/2;
        end loop;
        wait;
    end process;

    stim_proc:process
        constant clkperiod : time := 100 ns;
    begin
        read_sel1<="00000";
        read_sel2<="10000";
        write_sel<="10001";

        write_data<=x"ABCDEF67";
        wait for clkperiod/4;
        write_ena<='1';
        wait for clkperiod*3/4;
        write_ena<='0';
        read_sel2<="10001";

        -- try to write to zero register
        write_data<=x"12345678";
        write_sel<="00000";
        wait for clkperiod/4;
        write_ena<='1';
        wait for clkperiod*3/4;
        write_ena<='0';

        -- try to write without write ena
        write_data<=x"67676767";
        write_sel<="10001";
        write_ena<='0';
        wait;
    end process;

end behaviour;
