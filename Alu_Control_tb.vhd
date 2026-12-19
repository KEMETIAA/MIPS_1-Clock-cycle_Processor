library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Alu_Control_tb is
end Alu_Control_tb;

architecture sim of Alu_Control_tb is

    component Alu_Control
        port(
            Alu_Op    : in  STD_LOGIC_VECTOR(1 downto 0);
            funct     : in  STD_LOGIC_VECTOR(5 downto 0);
            Alu_op_in : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal tb_Alu_Op    : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');
    signal tb_funct     : STD_LOGIC_VECTOR(5 downto 0) := (others => '0');
    signal tb_Alu_op_in : STD_LOGIC_VECTOR(3 downto 0);

begin

    uut: Alu_Control
        port map (
            Alu_Op    => tb_Alu_Op,
            funct     => tb_funct,
            Alu_op_in => tb_Alu_op_in
        );

    stim_proc: process
    begin
        -- 1. Alu_Op = "00" (lw,sw)
        tb_Alu_Op <= "00";
        tb_funct  <= "000000";
        wait for 10 ns;

        -- 2. Alu_Op = "01" (beq,bne)
        tb_Alu_Op <= "01";
        tb_funct  <= "000000";
        wait for 10 ns;

        -- 3.R-type instructions
        tb_Alu_Op <= "10";

        -- ADD 
        tb_funct <= "100000";
        wait for 10 ns;

        -- AND 
        tb_funct <= "100100";
        wait for 10 ns;

        -- NOR 
        tb_funct <= "100111";
        wait for 10 ns;

        -- OR 
        tb_funct <= "100101";
        wait for 10 ns;

        -- SUB 
        tb_funct <= "100010";
        wait for 10 ns;

        -- SLT 
        tb_funct  <= "101010";
        wait for 10 ns;

        wait;
    end process;

end sim;
