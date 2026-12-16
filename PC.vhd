-- PC.vhd : the CIRCUIT (design) file  (ASUsim VHDL Tool, 2026-12-14)

-- LIBRARY : the ready-made types we use (STD_LOGIC = one bit: '0' / '1')
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- ENTITY : the outside of the circuit = its input and output pins
ENTITY PC IS
    PORT (
        clk,rst : IN  STD_LOGIC :='0';     -- input pin (1 bit)
        pc_in : IN  STD_LOGIC_VECTOR(31 DOWNTO 0) :=x"00000000"; -- input pin (32 bits)
        pc_out : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)       -- output pin (32 bits)
    );
END PC;

-- ARCHITECTURE : the inside of the circuit = what it does
ARCHITECTURE Behavioral OF PC IS
    -- internal wires (optional):  SIGNAL t : STD_LOGIC;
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