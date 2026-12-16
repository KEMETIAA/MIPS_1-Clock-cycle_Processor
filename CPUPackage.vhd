library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
use IEEE.math_real.all;

package CPUPackage is 
    component RegisterFile is

            port(
                read_sel1 : in STD_LOGIC_VECTOR(4 downto 0);
                read_sel2 : in STD_LOGIC_VECTOR(4 downto 0);
                write_sel : in STD_LOGIC_VECTOR(4 downto 0);
                write_data : in STD_LOGIC_VECTOR(31 downto 0);
                write_ena: in STD_LOGIC;
                data1: out STD_LOGIC_VECTOR(31 downto 0);
                data2: out STD_LOGIC_VECTOR(31 downto 0);
                clk: in STD_LOGIC
            );
    end component;
    component  Control is 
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
    end component;
    component alu is
        port(
        data1: in STD_LOGIC_VECTOR(31 downto 0);
        data2: in STD_LOGIC_VECTOR(31 downto 0);
        aluop: in STD_LOGIC_VECTOR(3 downto 0);
        dataout : out STD_LOGIC_VECTOR(31 downto 0);
        zflag : out STD_LOGIC
        );
    end component;

    component Alu_Control is
    port(
       Alu_Op : in STD_Logic_Vector(1 downto 0);
       funct: in STD_Logic_Vector (5 downto 0);
       Alu_op_in : out STD_Logic_Vector(3 downto 0)
    );
    end component;

    component DataMemory is
    port (
        clk : in std_logic;
        address : in std_logic_vector(31 downto 0);
        writeData : in std_logic_vector(31 downto 0);
        memWrite : in std_logic;
        memRead: in std_logic;
        readData : out std_logic_vector(31 downto 0)
    );
    end component;
    component InstructionMemory is
    port (
        clk : in std_logic;
        address : in std_logic_vector(31 downto 0);
        memRead: in std_logic;
        readData : out std_logic_vector(31 downto 0)
    );
    end component;
    component PC IS
    PORT (
        clk,rst : IN  STD_LOGIC := '0';     -- input pin (1 bit)
        pc_in : IN  STD_LOGIC_VECTOR(31 DOWNTO 0) := x"00000000"; -- input pin (32 bits)
        pc_out : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)      -- output pin (32 bits)
    );
    END component;

    component SignExtend is
    port(
        a : in  STD_LOGIC_VECTOR(15 downto 0);
        b : out STD_LOGIC_VECTOR(31 downto 0)
    );
    end component;

    component ShiftLeft2 is
    generic(
        isize : INTEGER := 32;
        osize : INTEGER := 32
    );
    port(
        a : in STD_LOGIC_VECTOR(isize-1 downto 0);
        b : out STD_LOGIC_VECTOR(osize-1 downto 0)
    );
    end component;
end CPUPackage;