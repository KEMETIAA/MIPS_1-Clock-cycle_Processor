library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DataMemory is
    port (
        clk : in std_logic;
        address : in std_logic_vector(31 downto 0);
        writeData : in std_logic_vector(31 downto 0);
        memWrite : in std_logic;
        memRead: in std_logic;
        readData : out std_logic_vector(31 downto 0)
    );
end dataMemory;

architecture Behavioral of DataMemory is
    type MemoryArray is array (0 to 63)
        of std_logic_vector(31 downto 0);

    signal RAM : MemoryArray := (others => (others => '0'));

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if memwrite = '1' then
                RAM(to_integer(unsigned(address(7 downto 2)))) <= writedata;
            end if;
        end if;

    readdata <= RAM(to_integer(unsigned(address(7 downto 2)))) when memRead = '1' else x"00000000";

    end process;

end Behavioral;