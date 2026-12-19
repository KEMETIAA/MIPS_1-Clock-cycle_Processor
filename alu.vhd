library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
entity alu is
    port(
        data1: in STD_LOGIC_VECTOR(31 downto 0);
        data2: in STD_LOGIC_VECTOR(31 downto 0);
        aluop: in STD_LOGIC_VECTOR(3 downto 0);
        dataout : out STD_LOGIC_VECTOR(31 downto 0) := x"00000000";
        zflag : out STD_LOGIC
    );
end alu;


architecture alu_arch of alu is
signal result : STD_LOGIC_VECTOR(32 downto 0);
signal bb : STD_LOGIC_VECTOR(31 downto 0);
signal outsignal : STD_LOGIC_VECTOR(31 downto 0);
signal vflag : STD_LOGIC; 
begin
    bb <= STD_LOGIC_VECTOR(unsigned(not data2) + 1) when aluop(2) = '1' else data2;
    result <= std_logic_vector(('0'&unsigned(data1)) + (bb(31)&unsigned(bb))) when aluop(2) = '1' else std_logic_vector(('0'&unsigned(data1)) + ('0'&unsigned(bb)));
        vflag <= '1' when (data1(31) /= data2(31)) and (not(result(31) = data1(31))) else '0';
    
    outsignal <= data1 and data2 when aluop = "0000" else
            data1 or data2 when aluop = "0001" else
            result(31 downto 0)  when aluop = "0010" else
            result(31 downto 0) when aluop ="0110" else 
            (not(data1 or data2)) when aluop = "1100" else
            x"0000000" & "000" & (result(31) xor vflag);
    
    dataout<=outsignal;

    zflag <= '1' when outsignal(31 downto 0) = x"00000000" else '0';

end alu_arch;