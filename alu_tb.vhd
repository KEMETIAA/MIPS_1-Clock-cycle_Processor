library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity alu_tb is
end alu_tb;

architecture behaviour of alu_tb is 
       signal data1: STD_LOGIC_VECTOR(31 downto 0);
       signal data2: STD_LOGIC_VECTOR(31 downto 0);
       signal aluop: STD_LOGIC_VECTOR(3 downto 0);
       signal dataout : STD_LOGIC_VECTOR(31 downto 0);
       signal zflag : STD_LOGIC;
begin
    uut : entity work.alu
            port map(
                data1=>data1,
                data2=>data2,
                aluop=>aluop,
                dataout=>dataout,
                zflag=>zflag
            );
    
   

    stim_proc:process
    begin
        data1 <= x"F0F0AAAA";
        data2 <= x"0FF05555";
        aluop <= x"0";
        wait for 100 ns; -- 00F0 0000

        data1 <= x"AAAAAAAA";
        data2 <= x"55555555";
        aluop <= x"0"; 
        wait for 100 ns; -- expected 0 

                
        data1 <= x"12340000";
        data2 <= x"00005678";
        aluop <= x"1"; 
        wait for 100 ns; -- OR -> expected 12345678

                
        data1 <= x"00000000";
        data2 <= x"00000000";
        aluop <= x"C";
        wait for 100 ns; -- 0 nor 0 expected FFFFFFFF

                
        data1 <= x"00000015";
        data2 <= x"0000002B";
        aluop <= x"2";
        wait for 100 ns; -- 21 + 43 expected 00000040 (64)

                
        data1 <= x"FFFFFFFF";
        data2 <= x"00000001";
        aluop <= x"2";
        wait for 100 ns; -- expected -1 + 1 = 0

                
        data1 <= x"00000005";
        data2 <= x"00000008";
        aluop <= x"6";
        wait for 100 ns; -- 5-8 expected -3 FFFFFFFD

        data1 <= x"12345678";
        data2 <= x"12345678";
        aluop <= x"6";
        wait for 100 ns; -- expected 0

        data1 <= x"FFFFFFFF";
        data2 <= x"00000001";
        aluop <= x"7";
        wait for 100 ns; -- -1 < 1 expected true

        data1 <= x"0000000A";
        data2 <= x"00000003";
        aluop <= x"7";
        wait for 100 ns; -- 10<3? expected false

        data1 <= x"80000000";
        data2 <= x"00000001";
        aluop <= x"7";
        wait for 100 ns; -- -2,147,483,648 < 1 ? expected true
        wait;
    end process;

end behaviour;