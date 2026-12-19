LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY PC IS
    PORT (
        clk,rst : IN  STD_LOGIC :='0';
        pc_in : IN  STD_LOGIC_VECTOR(31 DOWNTO 0) :=x"00000000";
        pc_out : OUT STD_LOGIC_VECTOR(31 DOWNTO 0) :=x"00000000"
    );
END PC;

ARCHITECTURE Behavioral OF PC IS
BEGIN
    PROCESS (clk, rst)
    BEGIN
        IF rst = '1' THEN
            pc_out <= (OTHERS => '0');
        ELSIF rising_edge(clk) THEN
            pc_out <= pc_in;
        END IF;
    END PROCESS;
END Behavioral;
