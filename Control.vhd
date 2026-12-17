library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Control is 
    port(
    instruction : in STD_LOGIC_VECTOR(5 downto 0);
    funct : in STD_LOGIC_VECTOR(5 downto 0);
    RegDst : out STD_LOGIC;
    Jump : out STD_LOGIC;
    Branch : out STD_LOGIC;
    MemRead : out STD_LOGIC;
    MemtoReg : out STD_LOGIC;
    ALUOp : out STD_LOGIC_VECTOR(1 downto 0);
    MemWrite : out STD_LOGIC;
    ALUSrc : out STD_LOGIC;
    RegWrite : out STD_LOGIC;
    LWR : out STD_LOGIC;
    bg : out STD_LOGIC;
    orequal : out STD_LOGIC;
    bspecial : out STD_LOGIC;
    JM : out STD_LOGIC;
    JAL : out STD_LOGIC;
    JR : out STD_LOGIC
    );
end Control;

architecture ControlArch of Control is 
begin
    process (instruction,funct)
    begin
    RegDst   <= '0';
    Jump     <= '0';
    Branch   <= '0';
    MemRead  <= '0';
    MemtoReg <= '0';
    ALUOp    <= "00";
    MemWrite <= '0';
    ALUSrc   <= '0';
    RegWrite <= '0';
    LWR      <= '0';
    bg       <= '0';
    orequal  <= '0';
    bspecial <= '0';
    JM       <= '0';
    JAL      <= '0';
    JR       <= '0';

    if instruction = "000000" then -- r type
        RegDst   <= '1';
        ALUOp    <= "10";
        RegWrite <= '1';  
    end if;

    if instruction = "100011" then -- lw
        MemRead  <= '1';
        MemtoReg <= '1';
        ALUSrc   <= '1';
        RegWrite <= '1'; 
    end if;

    if instruction = "001000" then -- addi
        ALUSrc   <= '1';
        RegWrite <= '1'; 
    end if;
    
    if instruction = "000000"and funct="110000" then -- lwr
        MemRead <='1';
        MemtoReg <= '1';
        ALUOp <= "10";
        RegWrite <= '1';
        LWR <= '1'; 
    end if;

    if instruction = "101011" then -- sw
        MemWrite <= '1';
        ALUSrc   <= '1';
    end if;

    if instruction = "000010" then
        Jump     <= '1'; 
    end if;

    if instruction = "000100" then -- beq
        Branch   <= '1';
        ALUOp    <= "01";
    end if;

    if instruction = "100000" then -- bge
        Branch   <= '1';
        ALUOp    <= "01";
        bspecial <= '1';
        orequal<='1';
    end if;
    
    if instruction = "100001" then -- bgt
        Branch   <= '1';
        ALUOp    <= "01";
        bspecial <= '1';
        bg<='1';
    end if;

    if instruction = "101000" then -- ble
        Branch   <= '1';
        ALUOp    <= "01";
        bspecial <= '1';
        bg<='1';
        orequal<='1';
    end if;

    if instruction = "101001" then -- blt
        Branch   <= '1';
        ALUOp    <= "01";
        bspecial <= '1';
    end if;

    if instruction = "000001" then -- JM
        JM       <= '1';  
        MemRead  <= '1';
        ALUSrc   <= '1';

    end if;
    if instruction = "000011" then -- JAL
       JAL<='1';
       Jump<='1';
       RegWrite<='1';

    end if;


    if instruction = "011100" then -- JALM
        JM       <= '1';
        JAL      <= '1';
        Jump     <= '1';
        MemRead  <= '1';
        ALUSrc   <= '1';
        RegWrite <= '1';
    end if;
    
    if instruction = "000000" and funct = "001001" then -- JALR
        JAL      <= '1';
        JR       <= '1';
        RegWrite <= '1';    
    end if;
    end process;
end ControlArch;
