library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity InstructionMemory is
    port (
        clk : in std_logic;
        address : in std_logic_vector(31 downto 0);
        memRead: in std_logic;
        readData : out std_logic_vector(31 downto 0)
    );
end InstructionMemory;

architecture Behavioral of InstructionMemory is
    type MemoryArray is array (0 to 31)
        of std_logic_vector(31 downto 0);

    signal RAM : MemoryArray := (
            -- 0      => x"20020005", -- addi $2, $0, 5
            -- 1      => x"2003000c", -- addi $3, $0, 12
            -- 2      => x"2067fff7", -- addi $7, $3, -9
            -- 3      => x"00e22025", -- or   $4, $7, $2
            -- 4      => x"00642824", -- and  $5, $3, $4
            -- 5      => x"00a42820", -- add  $5, $5, $4
            -- 6      => x"10a7000a", -- beq  $5, $7, end
            -- 7      => x"0064202a", -- slt  $4, $3, $4
            -- 8      => x"10800001", -- beq  $4, $0, around
            -- 9      => x"20050000", -- addi $5, $0, 0
            -- 10     => x"00e2202a", -- slt  $4, $7, $2
            -- 11     => x"00853820", -- add  $7, $4, $5
            -- 12     => x"00e23822", -- sub  $7, $7, $2
            -- 13     => x"ac670044", -- sw   $7, 68($3)
            -- 14     => x"8c020050", -- lw   $2, 80($0)
            -- 15     => x"08000011", -- j    end
            -- 16     => x"20020001", -- addi $2, $0, 1
            -- 17     => x"ac020054", -- sw   $2, 84($0)
                0      => x"20090010", -- addi $t0, $zero, 16     ($t0 = 0x10, target PC)
                1      => x"0120F809", -- sw   $t0, 0($zero)      (DataMem[0] = 0x10)
                2      => x"200800FF", -- jm   0($zero)           (PC <= DataMem[0] = 0x10)
                3      => x"00000000",
                4      => x"2008000A",
                5      => x"03E00008",
                others => x"00000000"
    );

begin
    process(clk,address,memRead)
    begin

    readdata <= RAM(to_integer(unsigned(address(7 downto 2)))) when memRead = '1' else x"00000000";

    end process;

end Behavioral;