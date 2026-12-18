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
        assert tb_Alu_op_in = "0010"
            report "FAIL: Alu_Op=00 expected 0010" severity error;

        -- 2. Alu_Op = "01" (beq,bne)
        tb_Alu_Op <= "01";
        tb_funct  <= "000000";
        wait for 10 ns;
        assert tb_Alu_op_in = "0010"
            report "FAIL: Alu_Op=01 expected 0010" severity error;

        -- 3.R-type instructions
        tb_Alu_Op <= "10";

        -- ADD 
        tb_funct <= "100000";
        wait for 10 ns;
        assert tb_Alu_op_in = "0010"
            report "FAIL: R-type ADD expected 0010" severity error;

        -- AND 
        tb_funct <= "100100";
        wait for 10 ns;
        assert tb_Alu_op_in = "0000"
            report "FAIL: R-type AND expected 0000" severity error;

        -- NOR 
        tb_funct <= "100111";
        wait for 10 ns;
        assert tb_Alu_op_in = "1100"
            report "FAIL: R-type NOR expected 1100" severity error;

        -- OR 
        tb_funct <= "100101";
        wait for 10 ns;
        assert tb_Alu_op_in = "0001"
            report "FAIL: R-type OR expected 0001" severity error;

        -- SUB 
        tb_funct <= "100010";
        wait for 10 ns;
        assert tb_Alu_op_in = "0110"
            report "FAIL: R-type SUB expected 0110" severity error;
        --STL
        tb_Alu_Op <= "11";
        tb_funct  <= "101010";
        wait for 10 ns;
        assert tb_Alu_op_in = "0111"
            report "FAIL: Alu_Op=11 expected 0111" severity error;

        report "All Alu_Control test cases completed." severity note;
        wait;
    end process;

end sim;