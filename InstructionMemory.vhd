library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity InstructionMemory is
    port (
        clk : in std_logic;
        address : in std_logic_vector(31 downto 0);
        memRead: in std_logic;
        readData : out std_logic_vector(31 downto 0) := x"00000000"
    );
end InstructionMemory;

architecture Behavioral of InstructionMemory is
    type MemoryArray is array (0 to 31)
        of std_logic_vector(31 downto 0);

    signal RAM : MemoryArray := (
        -- PDF main program
        0 => x"20020005", -- addi $2, $0, 5
        1 => x"2003000C", -- addi $3, $0, 12
        2 => x"2067FFF7", -- addi $7, $3, -9
        3 => x"00E22025", -- or   $4, $7, $2
        4 => x"00642824", -- and  $5, $3, $4
        5 => x"00A42820", -- add  $5, $5, $4
        6 => x"10A7000A", -- beq  $5, $7, end
        7 => x"0064202A", -- slt  $4, $3, $4
        8 => x"10800001", -- beq  $4, $0, around
        9 => x"20050000", -- addi $5, $0, 0
        10 => x"00E2202A", -- around: slt $4, $7, $2
        11 => x"00853820", -- add  $7, $4, $5
        12 => x"00E23822", -- sub  $7, $7, $2
        13 => x"AC670044", -- sw   $7, 68($3)  → MEM[80] = 7
        14 => x"8C020050", -- lw   $2, 80($0)
        15 => x"08000011", -- j    end
        16 => x"20020001", -- addi $2, $0, 1
        17 => x"AC020054", -- end: sw $2, 84($0) → MEM[84] = 7

        -- Bonus: custom LWR
        18 => x"20090008", -- addi $9, $0, 8
        19 => x"200A0004", -- addi $10, $0, 4
        20 => x"200B0019", -- addi $11, $0, 25
        21 => x"AC0B000C", -- sw   $11, 12($0)
        22 => x"012A4030", -- lwr  $8, $9, $10  → $8 = MEM[8 + 4]
        23 => x"AC080010", -- sw   $8, 16($0)   → MEM[16] = 25

        -- Bonus: JAL, JALR, JALM, JM
        24 => x"0C00001C", -- jal  entry 28     → $31 = 100
        25 => x"AC1F0014", -- sw   $31, 20($0)  → MEM[20] = 120
        26 => x"70000014", -- jalm 20($0)       → entry 30, $31 = 108
        27 => x"0800001B", -- j    entry 27     (final loop)
        28 => x"AC1F0018", -- sw   $31, 24($0)  → MEM[24] = 100
        29 => x"03E0F809", -- jalr $31, $31     → entry 25, $31 = 120
        30 => x"AC1F001C", -- sw   $31, 28($0)  → MEM[28] = 108
        31 => x"0400001C"  -- jm   28($0)       → entry 27
    );

begin
    process(clk,address,memRead)
    begin

    readdata <= RAM(to_integer(unsigned(address(7 downto 2)))) when memRead = '1' else x"00000000";

    end process;

end Behavioral;