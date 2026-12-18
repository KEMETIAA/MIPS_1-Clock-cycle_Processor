library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Alu_Control is
    port(
       Alu_Op : in STD_Logic_Vector(1 downto 0);
       funct: in STD_Logic_Vector (5 downto 0);
       Alu_op_in : out STD_Logic_Vector(3 downto 0)
    );
    end Alu_Control;

    architecture HadiDigger of Alu_Control is
    
    begin
      Alu_op_in <=
         "0010" when Alu_Op = "00" else
         "0110" when Alu_Op = "01" else
         "0010" when Alu_Op = "10" and funct ="100000" else --add
         "0010" when Alu_Op = "10" and funct ="110000" else --lwr
         "0000" when Alu_Op = "10" and funct ="100100" else --and
         "1100" when Alu_Op = "10" and funct ="100111" else --nor'
         "0001" when Alu_Op = "10" and funct ="100101" else --or
         "0110" when Alu_Op = "10" and funct ="100010" else --sub
         "0111" when Alu_Op = "10" and funct ="101010" else "0000";--SLT 
    
    end HadiDigger;
