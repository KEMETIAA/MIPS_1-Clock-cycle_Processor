module Control
  (input  [5:0] instruction,
   input  [5:0] funct,
   output RegDst,
   output Jump,
   output Branch,
   output MemRead,
   output MemtoReg,
   output [1:0] ALUOp,
   output MemWrite,
   output ALUSrc,
   output RegWrite,
   output LWR,
   output bg,
   output orequal,
   output bspecial,
   output JM,
   output JAL,
   output JR);
  wire n19;
  wire n22;
  wire [1:0] n26;
  wire n30;
  wire n33;
  wire n36;
  wire n40;
  wire n44;
  wire n47;
  wire n49;
  wire n51;
  wire n53;
  wire n55;
  wire n57;
  wire n60;
  wire n63;
  wire n66;
  wire n69;
  wire n71;
  wire n74;
  wire n77;
  wire n80;
  wire [1:0] n83;
  wire n85;
  wire n87;
  wire [1:0] n89;
  wire n92;
  wire n96;
  wire n99;
  wire n101;
  wire [1:0] n103;
  wire n106;
  wire n109;
  wire n111;
  wire n113;
  wire [1:0] n115;
  wire n117;
  wire n119;
  wire n121;
  wire n123;
  wire n125;
  wire [1:0] n127;
  wire n129;
  wire n131;
  wire n134;
  wire n137;
  wire n139;
  wire n142;
  wire n145;
  wire n147;
  wire n148;
  wire n150;
  wire n153;
  assign RegDst = n22; //(module output)
  assign Jump = n74; //(module output)
  assign Branch = n125; //(module output)
  assign MemRead = n51; //(module output)
  assign MemtoReg = n53; //(module output)
  assign ALUOp = n127; //(module output)
  assign MemWrite = n66; //(module output)
  assign ALUSrc = n69; //(module output)
  assign RegWrite = n57; //(module output)
  assign LWR = n60; //(module output)
  assign bg = n117; //(module output)
  assign orequal = n119; //(module output)
  assign bspecial = n129; //(module output)
  assign JM = n139; //(module output)
  assign JAL = n150; //(module output)
  assign JR = n153; //(module output)
  /*# Control.vhd:48:20 */
  assign n19 = instruction == 6'b000000;
  /*# Control.vhd:48:5 */
  assign n22 = n19 ? 1'b1 : 1'b0;
  /*# Control.vhd:48:5 */
  assign n26 = n19 ? 2'b10 : 2'b00;
  /*# Control.vhd:48:5 */
  assign n30 = n19 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:20 */
  assign n33 = instruction == 6'b100011;
  /*# Control.vhd:54:5 */
  assign n36 = n33 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n40 = n33 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n44 = n33 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n47 = n33 ? 1'b1 : n30;
  /*# Control.vhd:61:20 */
  assign n49 = instruction == 6'b100110;
  /*# Control.vhd:61:5 */
  assign n51 = n49 ? 1'b1 : n36;
  /*# Control.vhd:61:5 */
  assign n53 = n49 ? 1'b1 : n40;
  /*# Control.vhd:61:5 */
  assign n55 = n49 ? 1'b1 : n44;
  /*# Control.vhd:61:5 */
  assign n57 = n49 ? 1'b1 : n47;
  /*# Control.vhd:61:5 */
  assign n60 = n49 ? 1'b1 : 1'b0;
  /*# Control.vhd:69:20 */
  assign n63 = instruction == 6'b101011;
  /*# Control.vhd:69:5 */
  assign n66 = n63 ? 1'b1 : 1'b0;
  /*# Control.vhd:69:5 */
  assign n69 = n63 ? 1'b1 : n55;
  /*# Control.vhd:74:20 */
  assign n71 = instruction == 6'b000010;
  /*# Control.vhd:74:5 */
  assign n74 = n71 ? 1'b1 : 1'b0;
  /*# Control.vhd:78:20 */
  assign n77 = instruction == 6'b000100;
  /*# Control.vhd:78:5 */
  assign n80 = n77 ? 1'b1 : 1'b0;
  /*# Control.vhd:78:5 */
  assign n83 = n77 ? 2'b01 : n26;
  /*# Control.vhd:83:20 */
  assign n85 = instruction == 6'b100000;
  /*# Control.vhd:83:5 */
  assign n87 = n85 ? 1'b1 : n80;
  /*# Control.vhd:83:5 */
  assign n89 = n85 ? 2'b01 : n83;
  /*# Control.vhd:83:5 */
  assign n92 = n85 ? 1'b1 : 1'b0;
  /*# Control.vhd:83:5 */
  assign n96 = n85 ? 1'b1 : 1'b0;
  /*# Control.vhd:90:20 */
  assign n99 = instruction == 6'b100001;
  /*# Control.vhd:90:5 */
  assign n101 = n99 ? 1'b1 : n87;
  /*# Control.vhd:90:5 */
  assign n103 = n99 ? 2'b01 : n89;
  /*# Control.vhd:90:5 */
  assign n106 = n99 ? 1'b1 : 1'b0;
  /*# Control.vhd:90:5 */
  assign n109 = n99 ? 1'b1 : n96;
  /*# Control.vhd:97:20 */
  assign n111 = instruction == 6'b101000;
  /*# Control.vhd:97:5 */
  assign n113 = n111 ? 1'b1 : n101;
  /*# Control.vhd:97:5 */
  assign n115 = n111 ? 2'b01 : n103;
  /*# Control.vhd:97:5 */
  assign n117 = n111 ? 1'b1 : n106;
  /*# Control.vhd:97:5 */
  assign n119 = n111 ? 1'b1 : n92;
  /*# Control.vhd:97:5 */
  assign n121 = n111 ? 1'b1 : n109;
  /*# Control.vhd:105:20 */
  assign n123 = instruction == 6'b101001;
  /*# Control.vhd:105:5 */
  assign n125 = n123 ? 1'b1 : n113;
  /*# Control.vhd:105:5 */
  assign n127 = n123 ? 2'b01 : n115;
  /*# Control.vhd:105:5 */
  assign n129 = n123 ? 1'b1 : n121;
  /*# Control.vhd:111:20 */
  assign n131 = instruction == 6'b000001;
  /*# Control.vhd:111:5 */
  assign n134 = n131 ? 1'b1 : 1'b0;
  /*# Control.vhd:115:20 */
  assign n137 = instruction == 6'b011100;
  /*# Control.vhd:115:5 */
  assign n139 = n137 ? 1'b1 : n134;
  /*# Control.vhd:115:5 */
  assign n142 = n137 ? 1'b1 : 1'b0;
  /*# Control.vhd:120:20 */
  assign n145 = instruction == 6'b000000;
  /*# Control.vhd:120:41 */
  assign n147 = funct == 6'b001001;
  /*# Control.vhd:120:31 */
  assign n148 = n147 & n145;
  /*# Control.vhd:120:5 */
  assign n150 = n148 ? 1'b1 : n142;
  /*# Control.vhd:120:5 */
  assign n153 = n148 ? 1'b1 : 1'b0;
endmodule

