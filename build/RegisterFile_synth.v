module RegisterFile
  (input  [4:0] read_sel1,
   input  [4:0] read_sel2,
   input  [4:0] write_sel,
   input  [31:0] write_data,
   input  write_ena,
   output [31:0] data1,
   output [31:0] data2,
   input  clk);
  wire [30:0] n16;
  wire [31:0] n17;
  wire n19;
  wire n20;
  wire n27;
  wire [31:0] n33; // mem_rd
  wire [31:0] n34; // mem_rd
  assign data1 = n34; //(module output)
  assign data2 = n33; //(module output)
  /*# RegisterFile.vhd:28:69 */
  assign n16 = {26'b0, write_sel};  // uext
  /*# RegisterFile.vhd:28:101 */
  assign n17 = {1'b0, n16};  // uext
  /*# RegisterFile.vhd:28:101 */
  assign n19 = n17 == 32'b00000000000000000000000000000000;
  /*# RegisterFile.vhd:28:65 */
  assign n20 = ~n19;
  /*# RegisterFile.vhd:28:38 */
  assign n27 = n20 & write_ena;
  /*# RegisterFile.vhd:23:24 */
  reg [31:0] registers[31:0] ; // memory
  initial begin
    registers[31] = 32'b00000000000000000000000000000000;
    registers[30] = 32'b00000000000000000000000000000000;
    registers[29] = 32'b00000000000000000000000000000000;
    registers[28] = 32'b00000000000000000000000000000000;
    registers[27] = 32'b00000000000000000000000000000000;
    registers[26] = 32'b00000000000000000000000000000000;
    registers[25] = 32'b00000000000000000000000000000000;
    registers[24] = 32'b00000000000000000000000000000000;
    registers[23] = 32'b00000000000000000000000000000000;
    registers[22] = 32'b00000000000000000000000000000000;
    registers[21] = 32'b00000000000000000000000000000000;
    registers[20] = 32'b00000000000000000000000000000000;
    registers[19] = 32'b00000000000000000000000000000000;
    registers[18] = 32'b00000000000000000000000000000000;
    registers[17] = 32'b00000000000000000000000000000000;
    registers[16] = 32'b00000000000000000000000000000000;
    registers[15] = 32'b00000000000000000000000000000000;
    registers[14] = 32'b00000000000000000000000000000000;
    registers[13] = 32'b00000000000000000000000000000000;
    registers[12] = 32'b00000000000000000000000000000000;
    registers[11] = 32'b00000000000000000000000000000000;
    registers[10] = 32'b00000000000000000000000000000000;
    registers[9] = 32'b00000000000000000000000000000000;
    registers[8] = 32'b00000000000000000000000000000000;
    registers[7] = 32'b00000000000000000000000000000000;
    registers[6] = 32'b00000000000000000000000000000000;
    registers[5] = 32'b00000000000000000000000000000000;
    registers[4] = 32'b00000000000000000000000000000000;
    registers[3] = 32'b00000000000000000000000000000000;
    registers[2] = 32'b00000000000000000000000000000000;
    registers[1] = 32'b00000000000000000000000000000000;
    registers[0] = 32'b00000000000000000000000000000000;
    end
  assign n33 = registers[read_sel2];
  assign n34 = registers[read_sel1];
  always @(posedge clk)
    if (n27)
      registers[write_sel] <= write_data;
  /*# RegisterFile.vhd:24:24 */
  /*# RegisterFile.vhd:23:24 */
  /*# RegisterFile.vhd:29:27 */
endmodule

