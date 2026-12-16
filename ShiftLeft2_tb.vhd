library IEEE;
use IEEE.std_logic_1164.all;

entity ShiftLeft2_tb is
end ShiftLeft2_tb;

architecture sim of ShiftLeft2_tb is
    constant DEF_SIZE : integer := 32;
    constant NARROW_SIZE : integer := 8;

    -- Signals for default 32-bit instance
    signal a_32 : std_logic_vector(DEF_SIZE - 1 downto 0) := (others => '0');
    signal b_32 : std_logic_vector(DEF_SIZE - 1 downto 0);

    -- Signals for overridden 8-bit instance
    signal a_8  : std_logic_vector(NARROW_SIZE - 1 downto 0) := (others => '0');
    signal b_8  : std_logic_vector(NARROW_SIZE - 1 downto 0);
begin
    -- Default generic instance (isize = 32, osize = 32)
    uut_32 : entity work.ShiftLeft2
        port map (
            a => a_32,
            b => b_32
        );

    -- Custom generic map instance (isize = 8, osize = 8)
    uut_8 : entity work.ShiftLeft2
        generic map (
            isize => NARROW_SIZE,
            osize => NARROW_SIZE
        )
        port map (
            a => a_8,
            b => b_8
        );

    stim : process
    begin
        -- 1. Zero input
        a_32 <= x"00000000";
        a_8  <= x"00";
        wait for 10 ns;
        assert b_32 = x"00000000" report "Fail on 32-bit zero" severity error;
        assert b_8  = x"00"       report "Fail on 8-bit zero"  severity error;

        -- 2. Shift by 2 check (x * 4)
        a_32 <= x"00000001";
        a_8  <= x"01";
        wait for 10 ns;
        assert b_32 = x"00000004" report "Fail on 32-bit 0x1" severity error;
        assert b_8  = x"04"       report "Fail on 8-bit 0x1"  severity error;

        -- 3. Typical branch/word offset value
        a_32 <= x"000000A3";
        a_8  <= x"2B";
        wait for 10 ns;
        assert b_32 = x"0000028C" report "Fail on 32-bit 0xA3" severity error;
        assert b_8  = x"AC"       report "Fail on 8-bit 0x2B"  severity error;

        -- 4. Top 2 bits dropped (a(isize-1 downto isize-2) are discarded)
        a_32 <= x"C0000003";
        a_8  <= x"C3";
        wait for 10 ns;
        assert b_32 = x"0000000C" report "Fail on 32-bit top-bit drop" severity error;
        assert b_8  = x"0C"       report "Fail on 8-bit top-bit drop"  severity error;

        report "All ShiftLeft2 testbench checks passed." severity note;
        wait; -- stop simulation cleanly
    end process;
end sim;