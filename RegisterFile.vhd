library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

entity RegisterFile is
    port(
        read_sel1 : in STD_LOGIC_VECTOR(4 downto 0);
        read_sel2 : in STD_LOGIC_VECTOR(4 downto 0);
        write_sel : in STD_LOGIC_VECTOR(4 downto 0);
        write_data : in STD_LOGIC_VECTOR(31 downto 0);
        write_ena: in STD_LOGIC;
        data1: out STD_LOGIC_VECTOR(31 downto 0);
        data2: out STD_LOGIC_VECTOR(31 downto 0);
        clk: in STD_LOGIC
    );
end RegisterFile;

architecture register_file_arch of RegisterFile is
    type register_array is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
    signal registers : register_array := (others=>(others=>'0'));
begin
    data1 <= registers(to_integer(unsigned(read_sel1)));
    data2 <= registers(to_integer(unsigned(read_sel2)));

    process(clk)
    begin
            if rising_edge(clk) then if write_ena = '1' then if not(to_integer(unsigned(write_sel)) = 0) then
                registers(to_integer(unsigned(write_sel)))<= write_data;
            end if;
        end if;
        end if;
    end process;

end register_file_arch;