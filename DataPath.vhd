library IEEE;
use IEEE.std_logic_1164.all;
use work.CPUPackage.all;

entity DataPath is
     port(
       clk, reset   : in  STD_LOGIC;
    --  -- -- instr        : in  STD_LOGIC_VECTOR(31 downto 0);
    --  -- -- zero         : out STD_LOGIC;
    --  -- -- aluoperation : in  STD_LOGIC_VECTOR(3 downto 0);
    --  -- -- regwrite     : in  STD_LOGIC;
    --   aluout       : buffer STD_LOGIC_VECTOR(31 downto 0)
      writeData, dataAddr: out STD_LOGIC_VECTOR(31 downto 0);
      memwrite : out STD_LOGIC
    );
end DataPath;

architecture DataPath_arch of DataPath is
    signal read_data1,addressorjump,finaladdress,addressorbranch,branchaddress,jaddress,shiftedbranchaddress,read_data2,nextpc,immediate,alu_res,instr,memorydata,RegWriteData,alu_b : STD_LOGIC_VECTOR(31 downto 0);
    signal PC_IN,PC_OUT : std_logic_vector(31 downto 0) := x"00000000";
    signal funct : STD_LOGIC_VECTOR(5 downto 0);
    signal RegDst,Jump,zero,PCSrc, Branch, MemRead, MemtoReg, MemoryWrite, ALUSrc, RegWrite : STD_LOGIC;
    signal LWR, bg, orequal, bspecial, JM, JAL, JR : STD_LOGIC;
    signal ALUOp : STD_LOGIC_VECTOR(1 downto 0);
    signal writeReg : STD_LOGIC_VECTOR(4 downto 0);
    signal aluoperation : STD_LOGIC_VECTOR(3 downto 0);
    signal shiftedjumpaddress : STD_LOGIC_VECTOR(27 downto 0);
    signal mem_addr : STD_LOGIC_VECTOR(31 downto 0);
begin

    funct <= instr(5 downto 0);
    memwrite <= MemoryWrite;
    writeData <= RegWriteData;
    dataAddr<=alu_res;

    Program_Counter : PC port map(
        clk =>clk,
        rst =>reset,
        pc_in => PC_IN,
        pc_out => PC_OUT
    );

    Instruction_Memory : InstructionMemory
     port map(
        clk => clk,
        address => PC_OUT,
        memRead => '1',
        readData => instr
    );

    Control_Module : Control
     port map(
        instruction => instr(31 downto 26),
        funct => funct,
        RegDst => RegDst,
        Jump => Jump,
        Branch => Branch,
        MemRead => MemRead,
        MemtoReg => MemtoReg,
        ALUOp => ALUOp,
        MemWrite => MemoryWrite,
        ALUSrc => ALUSrc,
        RegWrite => RegWrite,
        LWR => LWR,
        bg => bg,
        orequal => orequal,
        bspecial => bspecial,
        JM => JM,
        JAL => JAL,
        JR => JR
    );

    writeReg <= instr(15 downto 11) when RegDst = '1' and JAL='0' 
        else instr(20 downto 16) when RegDst='0' and JAL='0'
        else "11111" when JAL='1';
     RF_inst : RegisterFile
         port map (
            clk        => clk,
            write_ena  => regwrite,
            read_sel1  => instr(25 downto 21),
            read_sel2  => instr(20 downto 16),
            write_sel  => writeReg, 
            write_data => RegWriteData,             
            data1      => read_data1,
            data2      => read_data2
        );

     SignExtender : SignExtend -- we didnt build yet
     port map(
        a => instr(15 downto 0),
        b => immediate
    );

    AluControl : Alu_Control
     port map(
        Alu_Op => AluOP,
        funct => funct,
        Alu_op_in => aluoperation
    );

    alu_b <= read_data2 when ALUSrc = '0' else immediate;
    ALU_Inst : alu
        port map (
            data1   => read_data1,
            data2   => alu_b,
            aluop   => aluoperation,
            dataout => alu_res,
            zflag   => zero
        );
    mem_addr <= read_data1 when LWR = '1' else alu_res;
    Data_Memory : DataMemory
     port map(
        clk => clk,
        address => mem_addr,
        writeData => read_data2,
        memWrite => MemoryWrite,
        memRead => MemRead,
        readData => memorydata
    );
    
    RegWriteData<=memoryData when MemToReg = '1' and JAL='0' else alu_res when MemtoReg='0' and JAL ='0'else nextpc when JAL='1';  
    PCADD4 : alu
    port map (
        data1   => PC_OUT,
        data2   => x"00000004",
        aluop   => "0010",
        dataout => nextpc,
        zflag   => open
    );

    JADDRESS_SHIFT2 : ShiftLeft2
    generic map(
        isize => 26,
        osize => 28
    )
    port map(
        a => instr(25 downto 0),
        b => shiftedjumpaddress
    );

    BADDRESS_SHIFT2 : ShiftLeft2
    port map(
        a => immediate,
        b => shiftedbranchaddress
    );
    jaddress <= nextpc(31 downto 28) & shiftedjumpaddress;
    
    Brancher : alu
    port map (
        data1   => nextpc,
        data2   => shiftedbranchaddress,
        aluop   => "0010",
        dataout => branchaddress,
        zflag   => open
    );
    PCSrc <= zero and Branch;
    addressorbranch <= nextpc when PCSrc = '0' else branchaddress;
    addressorjump <= addressorbranch when Jump = '0' else jaddress;
    finaladdress <= addressorjump when JM = '0' and JR ='0' else memorydata when JM ='1'and JR='0' else read_data1 when JR='1'else addressorjump;
    PC_IN<= finaladdress;    
end DataPath_arch;