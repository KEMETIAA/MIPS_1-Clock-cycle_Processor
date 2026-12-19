library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Main_Module is
    port(
        CLK: IN STD_LOGIC;
        RST: IN STD_LOGIC;
        Writedata,dataadr: OUT STD_LOGIC_VECTOR(31 downto 0);
        memwrite: OUT STD_LOGIC
    );
end Main_Module;

architecture Structural of Main_Module is
begin
    MIPS : entity work.DataPath
        port map(
            clk       => CLK,
            reset     => RST,
            writeData => Writedata,
            dataAddr  => dataadr,
            memwrite  => memwrite
        );
end Structural;
