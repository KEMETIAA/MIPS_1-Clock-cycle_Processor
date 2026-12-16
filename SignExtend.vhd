library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SignExtend is
    port(
        a : in  STD_LOGIC_VECTOR(15 downto 0);
        b : out STD_LOGIC_VECTOR(31 downto 0)
    );
end SignExtend;

architecture SignExtendArch of SignExtend is
signal c : STD_LOGIC_VECTOR(31 downto 0);
begin
    c <= x"0000" & a when a(15) = '0' else x"FFFF" & a;
        b<=c;
end SignExtendArch;