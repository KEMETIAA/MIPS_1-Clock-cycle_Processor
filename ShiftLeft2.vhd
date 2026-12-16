library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.NUMERIC_STD.ALL;

entity ShiftLeft2 is
    generic(
        isize : INTEGER := 32;
        osize : INTEGER := 32
    );
    port(
        a : in STD_LOGIC_VECTOR(isize-1 downto 0);
        b : out STD_LOGIC_VECTOR(osize-1 downto 0)
    );
end ShiftLeft2;

architecture shiftArch of ShiftLeft2 is 
begin 
    b<=  STD_LOGIC_VECTOR(SHIFT_LEFT(resize(unsigned(a),osize),2));
end shiftArch;