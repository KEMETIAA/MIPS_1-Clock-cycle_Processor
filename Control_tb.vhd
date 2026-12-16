library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Control_tb is 
end Control_tb;

architecture tb_arch of Control_tb is 
    signal instruction : STD_LOGIC_VECTOR(5 downto 0);
    signal funct : STD_LOGIC_VECTOR(5 downto 0) := "000000";
    signal RegDst : STD_LOGIC;
    signal Jump : STD_LOGIC;
    signal Branch : STD_LOGIC;
    signal MemRead : STD_LOGIC;
    signal MemtoReg : STD_LOGIC;
    signal ALUOp : STD_LOGIC_VECTOR(1 downto 0);
    signal MemWrite : STD_LOGIC;
    signal ALUSrc : STD_LOGIC;
    signal RegWrite : STD_LOGIC;
    signal LWR : STD_LOGIC;
    signal bg : STD_LOGIC;
    signal orequal : STD_LOGIC;
    signal bspecial : STD_LOGIC;
    signal JM : STD_LOGIC;
    signal JAL : STD_LOGIC;
    signal JR : STD_LOGIC;
begin 
    uut : entity work.Control
    port map (
        instruction=>instruction,
        funct=>funct,
        RegDst => RegDst,
        Jump => Jump,
        Branch => Branch,
        MemRead => MemRead,
        MemtoReg => MemtoReg,
        ALUOp => ALUOp,
        MemWrite => MemWrite,
        ALUSrc => ALUSrc,
        RegWrite => RegWrite,
        LWR => LWR,
        bg=>bg,
        JM=>JM,
        JAL=>JAL,
        JR=>JR,
        bspecial=>bspecial,
        orequal=>orequal
    );
process
    begin
        instruction <= "000000"; funct<=  "000000"; wait for 100 ns; -- R-type
        instruction <= "000000"; funct <= "001001"; wait for 100 ns; -- JALR
        instruction <= "000001"; funct <= "000000"; wait for 100 ns; -- JM
        instruction <= "000010"; wait for 100 ns; -- Jump
        instruction <= "000100"; wait for 100 ns; -- beq
        instruction <= "011100"; wait for 100 ns; -- JALM
        instruction <= "100000"; wait for 100 ns; -- bge
        instruction <= "100001"; wait for 100 ns; -- bgt
        instruction <= "100011"; wait for 100 ns; -- lw
        instruction <= "100110"; wait for 100 ns; -- lwr
        instruction <= "101000"; wait for 100 ns; -- ble
        instruction <= "101001"; wait for 100 ns; -- blt
        instruction <= "101011"; wait for 100 ns; -- sw
        wait; 
    end process;
end tb_arch;