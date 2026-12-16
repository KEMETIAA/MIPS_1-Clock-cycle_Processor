module shiftleft2_Bshiftarch_32_32
  (input  [31:0] a,
   output [31:0] b);
  wire [31:0] n545;
  assign b = n545; //(module output)
  /*# ShiftLeft2.vhd:18:27 */
  assign n545 = a << 31'b0000000000000000000000000000010;
endmodule

module shiftleft2_Bshiftarch_26_28
  (input  [25:0] a,
   output [27:0] b);
  wire [27:0] n540;
  wire [27:0] n542;
  assign b = n542; //(module output)
  /*# ShiftLeft2.vhd:18:38 */
  assign n540 = {2'b0, a};  // uext
  /*# ShiftLeft2.vhd:18:27 */
  assign n542 = n540 << 31'b0000000000000000000000000000010;
endmodule

module datamemory_Bbehavioral
  (input  clk,
   input  [31:0] address,
   input  [31:0] writedata,
   input  memwrite,
   input  memread,
   output [31:0] readdata);
  wire [5:0] n517;
  wire [5:0] n525;
  wire [31:0] n531;
  wire [31:0] n537; // mem_rd
  assign readdata = n531; //(module output)
  /*# DataMemory.vhd:28:48 */
  assign n517 = address[7:2]; // extract
  /*# DataMemory.vhd:32:48 */
  assign n525 = address[7:2]; // extract
  /*# DataMemory.vhd:32:64 */
  assign n531 = memread ? n537 : 32'b00000000000000000000000000000000;
  /*# DataMemory.vhd:32:21 */
  reg [31:0] ram[63:0] ; // memory
  initial begin
    ram[63] = 32'b00000000000000000000000000000000;
    ram[62] = 32'b00000000000000000000000000000000;
    ram[61] = 32'b00000000000000000000000000000000;
    ram[60] = 32'b00000000000000000000000000000000;
    ram[59] = 32'b00000000000000000000000000000000;
    ram[58] = 32'b00000000000000000000000000000000;
    ram[57] = 32'b00000000000000000000000000000000;
    ram[56] = 32'b00000000000000000000000000000000;
    ram[55] = 32'b00000000000000000000000000000000;
    ram[54] = 32'b00000000000000000000000000000000;
    ram[53] = 32'b00000000000000000000000000000000;
    ram[52] = 32'b00000000000000000000000000000000;
    ram[51] = 32'b00000000000000000000000000000000;
    ram[50] = 32'b00000000000000000000000000000000;
    ram[49] = 32'b00000000000000000000000000000000;
    ram[48] = 32'b00000000000000000000000000000000;
    ram[47] = 32'b00000000000000000000000000000000;
    ram[46] = 32'b00000000000000000000000000000000;
    ram[45] = 32'b00000000000000000000000000000000;
    ram[44] = 32'b00000000000000000000000000000000;
    ram[43] = 32'b00000000000000000000000000000000;
    ram[42] = 32'b00000000000000000000000000000000;
    ram[41] = 32'b00000000000000000000000000000000;
    ram[40] = 32'b00000000000000000000000000000000;
    ram[39] = 32'b00000000000000000000000000000000;
    ram[38] = 32'b00000000000000000000000000000000;
    ram[37] = 32'b00000000000000000000000000000000;
    ram[36] = 32'b00000000000000000000000000000000;
    ram[35] = 32'b00000000000000000000000000000000;
    ram[34] = 32'b00000000000000000000000000000000;
    ram[33] = 32'b00000000000000000000000000000000;
    ram[32] = 32'b00000000000000000000000000000000;
    ram[31] = 32'b00000000000000000000000000000000;
    ram[30] = 32'b00000000000000000000000000000000;
    ram[29] = 32'b00000000000000000000000000000000;
    ram[28] = 32'b00000000000000000000000000000000;
    ram[27] = 32'b00000000000000000000000000000000;
    ram[26] = 32'b00000000000000000000000000000000;
    ram[25] = 32'b00000000000000000000000000000000;
    ram[24] = 32'b00000000000000000000000000000000;
    ram[23] = 32'b00000000000000000000000000000000;
    ram[22] = 32'b00000000000000000000000000000000;
    ram[21] = 32'b00000000000000000000000000000000;
    ram[20] = 32'b00000000000000000000000000000000;
    ram[19] = 32'b00000000000000000000000000000000;
    ram[18] = 32'b00000000000000000000000000000000;
    ram[17] = 32'b00000000000000000000000000000000;
    ram[16] = 32'b00000000000000000000000000000000;
    ram[15] = 32'b00000000000000000000000000000000;
    ram[14] = 32'b00000000000000000000000000000000;
    ram[13] = 32'b00000000000000000000000000000000;
    ram[12] = 32'b00000000000000000000000000000000;
    ram[11] = 32'b00000000000000000000000000000000;
    ram[10] = 32'b00000000000000000000000000000000;
    ram[9] = 32'b00000000000000000000000000000000;
    ram[8] = 32'b00000000000000000000000000000000;
    ram[7] = 32'b00000000000000000000000000000000;
    ram[6] = 32'b00000000000000000000000000000000;
    ram[5] = 32'b00000000000000000000000000000000;
    ram[4] = 32'b00000000000000000000000000000000;
    ram[3] = 32'b00000000000000000000000000000000;
    ram[2] = 32'b00000000000000000000000000000000;
    ram[1] = 32'b00000000000000000000000000000000;
    ram[0] = 32'b00000000000000000000000000000000;
    end
  assign n537 = ram[n525];
  always @(posedge clk)
    if (memwrite)
      ram[n517] <= writedata;
  /*# DataMemory.vhd:32:21 */
  /*# DataMemory.vhd:28:21 */
endmodule

module alu_Balu_arch
  (input  [31:0] data1,
   input  [31:0] data2,
   input  [3:0] aluop,
   output [31:0] dataout,
   output zflag);
  wire [32:0] result;
  wire [31:0] bb;
  wire [31:0] outsignal;
  wire vflag;
  wire [31:0] n454;
  wire [31:0] n456;
  wire n457;
  wire [31:0] n458;
  wire [32:0] n460;
  wire n461;
  wire [32:0] n462;
  wire [32:0] n463;
  wire n464;
  wire [32:0] n465;
  wire [32:0] n467;
  wire [32:0] n469;
  wire [32:0] n470;
  wire n472;
  wire n473;
  wire n474;
  wire n475;
  wire n476;
  wire n477;
  wire n478;
  wire n479;
  wire n480;
  wire [31:0] n482;
  wire n484;
  wire [31:0] n485;
  wire [31:0] n486;
  wire n488;
  wire [31:0] n489;
  wire [31:0] n490;
  wire n492;
  wire [31:0] n493;
  wire [31:0] n494;
  wire n496;
  wire [31:0] n497;
  wire [31:0] n498;
  wire [31:0] n499;
  wire n501;
  wire [31:0] n502;
  wire n503;
  wire n504;
  wire [31:0] n506;
  wire n509;
  wire n510;
  assign dataout = outsignal; //(module output)
  assign zflag = n510; //(module output)
  /*# alu.vhd:16:8 */
  assign result = n465; // (signal)
  /*# alu.vhd:17:8 */
  assign bb = n458; // (signal)
  /*# alu.vhd:18:8 */
  assign outsignal = n485; // (signal)
  /*# alu.vhd:19:8 */
  assign vflag = n480; // (signal)
  /*# alu.vhd:21:37 */
  assign n454 = ~data2;
  /*# alu.vhd:21:48 */
  assign n456 = n454 + 32'b00000000000000000000000000000001;
  /*# alu.vhd:21:63 */
  assign n457 = aluop[2]; // extract
  /*# alu.vhd:21:53 */
  assign n458 = n457 ? n456 : data2;
  /*# alu.vhd:22:36 */
  assign n460 = {1'b0, data1};
  /*# alu.vhd:22:59 */
  assign n461 = bb[31]; // extract
  /*# alu.vhd:22:63 */
  assign n462 = {n461, bb};
  /*# alu.vhd:22:54 */
  assign n463 = n460 + n462;
  /*# alu.vhd:22:89 */
  assign n464 = aluop[2]; // extract
  /*# alu.vhd:22:79 */
  assign n465 = n464 ? n463 : n470;
  /*# alu.vhd:22:125 */
  assign n467 = {1'b0, data1};
  /*# alu.vhd:22:149 */
  assign n469 = {1'b0, bb};
  /*# alu.vhd:22:143 */
  assign n470 = n467 + n469;
  /*# alu.vhd:23:33 */
  assign n472 = data1[31]; // extract
  /*# alu.vhd:23:46 */
  assign n473 = data2[31]; // extract
  /*# alu.vhd:23:38 */
  assign n474 = n472 != n473;
  /*# alu.vhd:23:67 */
  assign n475 = result[31]; // extract
  /*# alu.vhd:23:79 */
  assign n476 = data1[31]; // extract
  /*# alu.vhd:23:72 */
  assign n477 = n475 == n476;
  /*# alu.vhd:23:57 */
  assign n478 = ~n477;
  /*# alu.vhd:23:52 */
  assign n479 = n478 & n474;
  /*# alu.vhd:23:22 */
  assign n480 = n479 ? 1'b1 : 1'b0;
  /*# alu.vhd:25:24 */
  assign n482 = data1 & data2;
  /*# alu.vhd:25:45 */
  assign n484 = aluop == 4'b0000;
  /*# alu.vhd:25:34 */
  assign n485 = n484 ? n482 : n489;
  /*# alu.vhd:26:19 */
  assign n486 = data1 | data2;
  /*# alu.vhd:26:39 */
  assign n488 = aluop == 4'b0001;
  /*# alu.vhd:25:54 */
  assign n489 = n488 ? n486 : n493;
  /*# alu.vhd:27:19 */
  assign n490 = result[31:0]; // extract
  /*# alu.vhd:27:45 */
  assign n492 = aluop == 4'b0010;
  /*# alu.vhd:26:48 */
  assign n493 = n492 ? n490 : n497;
  /*# alu.vhd:28:19 */
  assign n494 = result[31:0]; // extract
  /*# alu.vhd:28:44 */
  assign n496 = aluop == 4'b0110;
  /*# alu.vhd:27:54 */
  assign n497 = n496 ? n494 : n502;
  /*# alu.vhd:29:24 */
  assign n498 = data1 | data2;
  /*# alu.vhd:29:14 */
  assign n499 = ~n498;
  /*# alu.vhd:29:46 */
  assign n501 = aluop == 4'b1100;
  /*# alu.vhd:28:52 */
  assign n502 = n501 ? n499 : n506;
  /*# alu.vhd:30:41 */
  assign n503 = result[31]; // extract
  /*# alu.vhd:30:46 */
  assign n504 = n503 ^ vflag;
  /*# alu.vhd:30:32 */
  assign n506 = {31'b0000000000000000000000000000000, n504};
  /*# alu.vhd:34:46 */
  assign n509 = outsignal == 32'b00000000000000000000000000000000;
  /*# alu.vhd:34:18 */
  assign n510 = n509 ? 1'b1 : 1'b0;
endmodule

module alu_control_Bhadidigger
  (input  [1:0] alu_op,
   input  [5:0] funct,
   output [3:0] alu_op_in);
  wire n406;
  wire [3:0] n407;
  wire n410;
  wire [3:0] n411;
  wire n414;
  wire n416;
  wire n417;
  wire [3:0] n418;
  wire n421;
  wire n423;
  wire n424;
  wire [3:0] n425;
  wire n428;
  wire n430;
  wire n431;
  wire [3:0] n432;
  wire n435;
  wire n437;
  wire n438;
  wire [3:0] n439;
  wire n442;
  wire n444;
  wire n445;
  wire [3:0] n446;
  wire n449;
  wire [3:0] n450;
  assign alu_op_in = n407; //(module output)
  /*# Alu_Control.vhd:16:29 */
  assign n406 = alu_op == 2'b00;
  /*# Alu_Control.vhd:16:17 */
  assign n407 = n406 ? 4'b0010 : n411;
  /*# Alu_Control.vhd:17:29 */
  assign n410 = alu_op == 2'b01;
  /*# Alu_Control.vhd:16:36 */
  assign n411 = n410 ? 4'b0110 : n418;
  /*# Alu_Control.vhd:18:29 */
  assign n414 = alu_op == 2'b10;
  /*# Alu_Control.vhd:18:46 */
  assign n416 = funct == 6'b100000;
  /*# Alu_Control.vhd:18:36 */
  assign n417 = n416 & n414;
  /*# Alu_Control.vhd:17:36 */
  assign n418 = n417 ? 4'b0010 : n425;
  /*# Alu_Control.vhd:19:29 */
  assign n421 = alu_op == 2'b10;
  /*# Alu_Control.vhd:19:46 */
  assign n423 = funct == 6'b100100;
  /*# Alu_Control.vhd:19:36 */
  assign n424 = n423 & n421;
  /*# Alu_Control.vhd:18:56 */
  assign n425 = n424 ? 4'b0000 : n432;
  /*# Alu_Control.vhd:20:29 */
  assign n428 = alu_op == 2'b10;
  /*# Alu_Control.vhd:20:46 */
  assign n430 = funct == 6'b100111;
  /*# Alu_Control.vhd:20:36 */
  assign n431 = n430 & n428;
  /*# Alu_Control.vhd:19:56 */
  assign n432 = n431 ? 4'b1100 : n439;
  /*# Alu_Control.vhd:21:29 */
  assign n435 = alu_op == 2'b10;
  /*# Alu_Control.vhd:21:46 */
  assign n437 = funct == 6'b100101;
  /*# Alu_Control.vhd:21:36 */
  assign n438 = n437 & n435;
  /*# Alu_Control.vhd:20:56 */
  assign n439 = n438 ? 4'b0001 : n446;
  /*# Alu_Control.vhd:22:29 */
  assign n442 = alu_op == 2'b10;
  /*# Alu_Control.vhd:22:46 */
  assign n444 = funct == 6'b100010;
  /*# Alu_Control.vhd:22:36 */
  assign n445 = n444 & n442;
  /*# Alu_Control.vhd:21:56 */
  assign n446 = n445 ? 4'b0110 : n450;
  /*# Alu_Control.vhd:23:29 */
  assign n449 = alu_op == 2'b11;
  /*# Alu_Control.vhd:22:56 */
  assign n450 = n449 ? 4'b0111 : 4'b0000;
endmodule

module signextend_Bsignextendarch
  (input  [15:0] a,
   output [31:0] b);
  wire [31:0] c;
  wire [31:0] n397;
  wire n398;
  wire n399;
  wire [31:0] n400;
  wire [31:0] n402;
  assign b = c; //(module output)
  /*# SignExtend.vhd:12:8 */
  assign c = n400; // (signal)
  /*# SignExtend.vhd:14:18 */
  assign n397 = {16'b0000000000000000, a};
  /*# SignExtend.vhd:14:28 */
  assign n398 = a[15]; // extract
  /*# SignExtend.vhd:14:33 */
  assign n399 = ~n398;
  /*# SignExtend.vhd:14:22 */
  assign n400 = n399 ? n397 : n402;
  /*# SignExtend.vhd:14:52 */
  assign n402 = {16'b1111111111111111, a};
endmodule

module registerfile_Bregister_file_arch
  (input  [4:0] read_sel1,
   input  [4:0] read_sel2,
   input  [4:0] write_sel,
   input  [31:0] write_data,
   input  write_ena,
   output [31:0] data1,
   output [31:0] data2,
   input  clk);
  wire [30:0] n375;
  wire [31:0] n376;
  wire n378;
  wire n379;
  wire n386;
  wire [31:0] n392; // mem_rd
  wire [31:0] n393; // mem_rd
  assign data1 = n393; //(module output)
  assign data2 = n392; //(module output)
  /*# RegisterFile.vhd:28:69 */
  assign n375 = {26'b0, write_sel};  // uext
  /*# RegisterFile.vhd:28:101 */
  assign n376 = {1'b0, n375};  // uext
  /*# RegisterFile.vhd:28:101 */
  assign n378 = n376 == 32'b00000000000000000000000000000000;
  /*# RegisterFile.vhd:28:65 */
  assign n379 = ~n378;
  /*# RegisterFile.vhd:28:38 */
  assign n386 = n379 & write_ena;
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
  assign n392 = registers[read_sel2];
  assign n393 = registers[read_sel1];
  always @(posedge clk)
    if (n386)
      registers[write_sel] <= write_data;
  /*# RegisterFile.vhd:24:24 */
  /*# RegisterFile.vhd:23:24 */
  /*# RegisterFile.vhd:29:27 */
endmodule

module control_Bcontrolarch
  (input  [5:0] instruction,
   input  [5:0] funct,
   output regdst,
   output jump,
   output branch,
   output memread,
   output memtoreg,
   output [1:0] aluop,
   output memwrite,
   output alusrc,
   output regwrite,
   output lwr,
   output bg,
   output orequal,
   output bspecial,
   output jm,
   output jal,
   output jr);
  wire n194;
  wire n197;
  wire [1:0] n201;
  wire n205;
  wire n208;
  wire n211;
  wire n215;
  wire n219;
  wire n222;
  wire n224;
  wire n226;
  wire n228;
  wire n230;
  wire n232;
  wire n234;
  wire n236;
  wire n238;
  wire n241;
  wire n244;
  wire n247;
  wire n250;
  wire n252;
  wire n255;
  wire n258;
  wire n261;
  wire [1:0] n264;
  wire n266;
  wire n268;
  wire [1:0] n270;
  wire n273;
  wire n277;
  wire n280;
  wire n282;
  wire [1:0] n284;
  wire n287;
  wire n290;
  wire n292;
  wire n294;
  wire [1:0] n296;
  wire n298;
  wire n300;
  wire n302;
  wire n304;
  wire n306;
  wire [1:0] n308;
  wire n310;
  wire n312;
  wire n314;
  wire n316;
  wire n319;
  wire n322;
  wire n324;
  wire n326;
  wire n329;
  wire n332;
  wire n334;
  wire n336;
  wire n338;
  wire n340;
  wire n342;
  wire n344;
  wire n346;
  wire n348;
  wire n349;
  wire n351;
  wire n353;
  wire n356;
  assign regdst = n197; //(module output)
  assign jump = n334; //(module output)
  assign branch = n306; //(module output)
  assign memread = n336; //(module output)
  assign memtoreg = n234; //(module output)
  assign aluop = n308; //(module output)
  assign memwrite = n247; //(module output)
  assign alusrc = n338; //(module output)
  assign regwrite = n351; //(module output)
  assign lwr = n241; //(module output)
  assign bg = n298; //(module output)
  assign orequal = n300; //(module output)
  assign bspecial = n310; //(module output)
  assign jm = n342; //(module output)
  assign jal = n353; //(module output)
  assign jr = n356; //(module output)
  /*# Control.vhd:48:20 */
  assign n194 = instruction == 6'b000000;
  /*# Control.vhd:48:5 */
  assign n197 = n194 ? 1'b1 : 1'b0;
  /*# Control.vhd:48:5 */
  assign n201 = n194 ? 2'b10 : 2'b00;
  /*# Control.vhd:48:5 */
  assign n205 = n194 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:20 */
  assign n208 = instruction == 6'b100011;
  /*# Control.vhd:54:5 */
  assign n211 = n208 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n215 = n208 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n219 = n208 ? 1'b1 : 1'b0;
  /*# Control.vhd:54:5 */
  assign n222 = n208 ? 1'b1 : n205;
  /*# Control.vhd:61:20 */
  assign n224 = instruction == 6'b001000;
  /*# Control.vhd:61:5 */
  assign n226 = n224 ? 1'b1 : n219;
  /*# Control.vhd:61:5 */
  assign n228 = n224 ? 1'b1 : n222;
  /*# Control.vhd:66:20 */
  assign n230 = instruction == 6'b100110;
  /*# Control.vhd:66:5 */
  assign n232 = n230 ? 1'b1 : n211;
  /*# Control.vhd:66:5 */
  assign n234 = n230 ? 1'b1 : n215;
  /*# Control.vhd:66:5 */
  assign n236 = n230 ? 1'b1 : n226;
  /*# Control.vhd:66:5 */
  assign n238 = n230 ? 1'b1 : n228;
  /*# Control.vhd:66:5 */
  assign n241 = n230 ? 1'b1 : 1'b0;
  /*# Control.vhd:74:20 */
  assign n244 = instruction == 6'b101011;
  /*# Control.vhd:74:5 */
  assign n247 = n244 ? 1'b1 : 1'b0;
  /*# Control.vhd:74:5 */
  assign n250 = n244 ? 1'b1 : n236;
  /*# Control.vhd:79:20 */
  assign n252 = instruction == 6'b000010;
  /*# Control.vhd:79:5 */
  assign n255 = n252 ? 1'b1 : 1'b0;
  /*# Control.vhd:83:20 */
  assign n258 = instruction == 6'b000100;
  /*# Control.vhd:83:5 */
  assign n261 = n258 ? 1'b1 : 1'b0;
  /*# Control.vhd:83:5 */
  assign n264 = n258 ? 2'b01 : n201;
  /*# Control.vhd:88:20 */
  assign n266 = instruction == 6'b100000;
  /*# Control.vhd:88:5 */
  assign n268 = n266 ? 1'b1 : n261;
  /*# Control.vhd:88:5 */
  assign n270 = n266 ? 2'b01 : n264;
  /*# Control.vhd:88:5 */
  assign n273 = n266 ? 1'b1 : 1'b0;
  /*# Control.vhd:88:5 */
  assign n277 = n266 ? 1'b1 : 1'b0;
  /*# Control.vhd:95:20 */
  assign n280 = instruction == 6'b100001;
  /*# Control.vhd:95:5 */
  assign n282 = n280 ? 1'b1 : n268;
  /*# Control.vhd:95:5 */
  assign n284 = n280 ? 2'b01 : n270;
  /*# Control.vhd:95:5 */
  assign n287 = n280 ? 1'b1 : 1'b0;
  /*# Control.vhd:95:5 */
  assign n290 = n280 ? 1'b1 : n277;
  /*# Control.vhd:102:20 */
  assign n292 = instruction == 6'b101000;
  /*# Control.vhd:102:5 */
  assign n294 = n292 ? 1'b1 : n282;
  /*# Control.vhd:102:5 */
  assign n296 = n292 ? 2'b01 : n284;
  /*# Control.vhd:102:5 */
  assign n298 = n292 ? 1'b1 : n287;
  /*# Control.vhd:102:5 */
  assign n300 = n292 ? 1'b1 : n273;
  /*# Control.vhd:102:5 */
  assign n302 = n292 ? 1'b1 : n290;
  /*# Control.vhd:110:20 */
  assign n304 = instruction == 6'b101001;
  /*# Control.vhd:110:5 */
  assign n306 = n304 ? 1'b1 : n294;
  /*# Control.vhd:110:5 */
  assign n308 = n304 ? 2'b01 : n296;
  /*# Control.vhd:110:5 */
  assign n310 = n304 ? 1'b1 : n302;
  /*# Control.vhd:116:20 */
  assign n312 = instruction == 6'b000001;
  /*# Control.vhd:116:5 */
  assign n314 = n312 ? 1'b1 : n232;
  /*# Control.vhd:116:5 */
  assign n316 = n312 ? 1'b1 : n250;
  /*# Control.vhd:116:5 */
  assign n319 = n312 ? 1'b1 : 1'b0;
  /*# Control.vhd:122:20 */
  assign n322 = instruction == 6'b000011;
  /*# Control.vhd:122:5 */
  assign n324 = n322 ? 1'b1 : n255;
  /*# Control.vhd:122:5 */
  assign n326 = n322 ? 1'b1 : n238;
  /*# Control.vhd:122:5 */
  assign n329 = n322 ? 1'b1 : 1'b0;
  /*# Control.vhd:130:20 */
  assign n332 = instruction == 6'b011100;
  /*# Control.vhd:130:5 */
  assign n334 = n332 ? 1'b1 : n324;
  /*# Control.vhd:130:5 */
  assign n336 = n332 ? 1'b1 : n314;
  /*# Control.vhd:130:5 */
  assign n338 = n332 ? 1'b1 : n316;
  /*# Control.vhd:130:5 */
  assign n340 = n332 ? 1'b1 : n326;
  /*# Control.vhd:130:5 */
  assign n342 = n332 ? 1'b1 : n319;
  /*# Control.vhd:130:5 */
  assign n344 = n332 ? 1'b1 : n329;
  /*# Control.vhd:139:20 */
  assign n346 = instruction == 6'b000000;
  /*# Control.vhd:139:41 */
  assign n348 = funct == 6'b001001;
  /*# Control.vhd:139:31 */
  assign n349 = n348 & n346;
  /*# Control.vhd:139:5 */
  assign n351 = n349 ? 1'b1 : n340;
  /*# Control.vhd:139:5 */
  assign n353 = n349 ? 1'b1 : n344;
  /*# Control.vhd:139:5 */
  assign n356 = n349 ? 1'b1 : 1'b0;
endmodule

module instructionmemory_Bbehavioral
  (input  clk,
   input  [31:0] address,
   input  memread,
   output [31:0] readdata);
  reg [1023:0] ram;
  wire [5:0] n162;
  wire [4:0] n164;
  wire [31:0] n169;
  wire [31:0] n174; // mem_rd
  assign readdata = n169; //(module output)
  /*# InstructionMemory.vhd:18:12 */
  always @*
    ram = 1024'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111110000000000000000010000010000000001000000000000000101000000000000000000000000000000000001000000000100000000000111111110000000100100000111110000000100100100000000010010000000000010000; // (isignal)
  initial
    ram = 1024'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111110000000000000000010000010000000001000000000000000101000000000000000000000000000000000001000000000100000000000111111110000000100100000111110000000100100100000000010010000000000010000;
  /*# InstructionMemory.vhd:50:48 */
  assign n162 = address[7:2]; // extract
  /*# InstructionMemory.vhd:50:21 */
  assign n164 = n162[4:0];  // trunc
  /*# InstructionMemory.vhd:50:64 */
  assign n169 = memread ? n174 : 32'b00000000000000000000000000000000;
  /*# InstructionMemory.vhd:50:21 */
  reg [31:0] n172[31:0] ; // memory
  initial begin
    n172[31] = 32'b00000000000000000000000000000000;
    n172[30] = 32'b00000000000000000000000000000000;
    n172[29] = 32'b00000000000000000000000000000000;
    n172[28] = 32'b00000000000000000000000000000000;
    n172[27] = 32'b00000000000000000000000000000000;
    n172[26] = 32'b00000000000000000000000000000000;
    n172[25] = 32'b00000000000000000000000000000000;
    n172[24] = 32'b00000000000000000000000000000000;
    n172[23] = 32'b00000000000000000000000000000000;
    n172[22] = 32'b00000000000000000000000000000000;
    n172[21] = 32'b00000000000000000000000000000000;
    n172[20] = 32'b00000000000000000000000000000000;
    n172[19] = 32'b00000000000000000000000000000000;
    n172[18] = 32'b00000000000000000000000000000000;
    n172[17] = 32'b00000000000000000000000000000000;
    n172[16] = 32'b00000000000000000000000000000000;
    n172[15] = 32'b00000000000000000000000000000000;
    n172[14] = 32'b00000000000000000000000000000000;
    n172[13] = 32'b00000000000000000000000000000000;
    n172[12] = 32'b00000000000000000000000000000000;
    n172[11] = 32'b00000000000000000000000000000000;
    n172[10] = 32'b00000000000000000000000000000000;
    n172[9] = 32'b00000000000000000000000000000000;
    n172[8] = 32'b00000000000000000000000000000000;
    n172[7] = 32'b00000000000000000000000000000000;
    n172[6] = 32'b00000000000000000000000000000000;
    n172[5] = 32'b00000011111000000000000000001000;
    n172[4] = 32'b00100000000010000000000000001010;
    n172[3] = 32'b00000000000000000000000000000000;
    n172[2] = 32'b00100000000010000000000011111111;
    n172[1] = 32'b00000001001000001111100000001001;
    n172[0] = 32'b00100000000010010000000000010000;
    end
  assign n174 = n172[n164];
  /*# InstructionMemory.vhd:50:21 */
endmodule

module pc_Bbehavioral
  (input  clk,
   input  rst,
   input  [31:0] pc_in,
   output [31:0] pc_out);
  reg [31:0] n157;
  assign pc_out = n157; //(module output)
  /*# PC.vhd:24:9 */
  always @(posedge clk or posedge rst)
    if (rst)
      n157 <= 32'b00000000000000000000000000000000;
    else
      n157 <= pc_in;
endmodule

module DataPath
  (input  clk,
   input  reset,
   output [31:0] writeData,
   output [31:0] dataAddr,
   output memwrite);
  wire [31:0] read_data1;
  wire [31:0] addressorjump;
  wire [31:0] finaladdress;
  wire [31:0] addressorbranch;
  wire [31:0] branchaddress;
  wire [31:0] jaddress;
  wire [31:0] shiftedbranchaddress;
  wire [31:0] read_data2;
  wire [31:0] nextpc;
  wire [31:0] immediate;
  wire [31:0] alu_res;
  wire [31:0] instr;
  wire [31:0] memorydata;
  wire [31:0] regwritedata;
  wire [31:0] alu_b;
  reg [31:0] pc_in;
  reg [31:0] pc_out;
  wire [5:0] funct;
  wire regdst;
  wire jump;
  wire zero;
  wire pcsrc;
  wire branch;
  wire memread;
  wire memtoreg;
  wire memorywrite;
  wire alusrc;
  wire regwrite;
  wire lwr;
  wire jm;
  wire jal;
  wire jr;
  wire [1:0] aluop;
  wire [4:0] writereg;
  wire [3:0] aluoperation;
  wire [27:0] shiftedjumpaddress;
  wire [31:0] mem_addr;
  wire [5:0] n5;
  wire [31:0] program_counter_n6;
  localparam n9 = 1'b1;
  wire [31:0] instruction_memory_n10;
  wire [5:0] n13;
  wire control_module_n14;
  wire control_module_n15;
  wire control_module_n16;
  wire control_module_n17;
  wire control_module_n18;
  wire [1:0] control_module_n19;
  wire control_module_n20;
  wire control_module_n21;
  wire control_module_n22;
  wire control_module_n23;
  wire control_module_n27;
  wire control_module_n28;
  wire control_module_n29;
  wire \control_module.bg ;
  wire \control_module.orequal ;
  wire \control_module.bspecial ;
  wire [4:0] n62;
  wire n63;
  wire n64;
  wire [4:0] n65;
  wire [4:0] n66;
  wire n67;
  wire n68;
  wire n69;
  wire [4:0] n70;
  wire [4:0] n73;
  wire [4:0] n74;
  wire [31:0] rf_inst_n75;
  wire [31:0] rf_inst_n76;
  wire [15:0] n81;
  wire [31:0] signextender_n82;
  wire [3:0] alucontrol_n85;
  wire n88;
  wire [31:0] n89;
  wire [31:0] alu_inst_n90;
  wire alu_inst_n91;
  wire [31:0] n96;
  wire [31:0] data_memory_n97;
  wire n100;
  wire n101;
  wire [31:0] n102;
  wire n103;
  wire n104;
  wire n105;
  wire [31:0] n106;
  localparam [31:0] n108 = 32'b00000000000000000000000000000100;
  localparam [3:0] n109 = 4'b0010;
  wire [31:0] pcadd4_n110;
  wire \pcadd4.zflag ;
  wire [25:0] n115;
  wire [27:0] jaddress_shift2_n116;
  wire [31:0] baddress_shift2_n119;
  wire [3:0] n122;
  wire [31:0] n123;
  localparam [3:0] n124 = 4'b0010;
  wire [31:0] brancher_n125;
  wire \brancher.zflag ;
  wire n130;
  wire n131;
  wire [31:0] n132;
  wire n133;
  wire [31:0] n134;
  wire n135;
  wire n136;
  wire n137;
  wire [31:0] n138;
  wire n139;
  wire n140;
  wire [31:0] n141;
  wire [31:0] n142;
  wire n143;
  wire n144;
  reg [31:0] n145;
  wire n146;
  wire n147;
  reg [4:0] n148;
  assign writeData = regwritedata; //(module output)
  assign dataAddr = alu_res; //(module output)
  assign memwrite = memorywrite; //(module output)
  /*# DataPath.vhd:19:12 */
  assign read_data1 = rf_inst_n75; // (signal)
  /*# DataPath.vhd:19:23 */
  assign addressorjump = n134; // (signal)
  /*# DataPath.vhd:19:37 */
  assign finaladdress = n138; // (signal)
  /*# DataPath.vhd:19:50 */
  assign addressorbranch = n132; // (signal)
  /*# DataPath.vhd:19:66 */
  assign branchaddress = brancher_n125; // (signal)
  /*# DataPath.vhd:19:80 */
  assign jaddress = n123; // (signal)
  /*# DataPath.vhd:19:89 */
  assign shiftedbranchaddress = baddress_shift2_n119; // (signal)
  /*# DataPath.vhd:19:110 */
  assign read_data2 = rf_inst_n76; // (signal)
  /*# DataPath.vhd:19:121 */
  assign nextpc = pcadd4_n110; // (signal)
  /*# DataPath.vhd:19:128 */
  assign immediate = signextender_n82; // (signal)
  /*# DataPath.vhd:19:138 */
  assign alu_res = alu_inst_n90; // (signal)
  /*# DataPath.vhd:19:146 */
  assign instr = instruction_memory_n10; // (signal)
  /*# DataPath.vhd:19:152 */
  assign memorydata = data_memory_n97; // (signal)
  /*# DataPath.vhd:19:163 */
  assign regwritedata = n145; // (signal)
  /*# DataPath.vhd:19:176 */
  assign alu_b = n89; // (signal)
  /*# DataPath.vhd:20:12 */
  always @*
    pc_in = finaladdress; // (isignal)
  initial
    pc_in = 32'b00000000000000000000000000000000;
  /*# DataPath.vhd:20:18 */
  always @*
    pc_out = program_counter_n6; // (isignal)
  initial
    pc_out = 32'b00000000000000000000000000000000;
  /*# DataPath.vhd:21:12 */
  assign funct = n5; // (signal)
  /*# DataPath.vhd:22:12 */
  assign regdst = control_module_n14; // (signal)
  /*# DataPath.vhd:22:19 */
  assign jump = control_module_n15; // (signal)
  /*# DataPath.vhd:22:24 */
  assign zero = alu_inst_n91; // (signal)
  /*# DataPath.vhd:22:29 */
  assign pcsrc = n130; // (signal)
  /*# DataPath.vhd:22:36 */
  assign branch = control_module_n16; // (signal)
  /*# DataPath.vhd:22:44 */
  assign memread = control_module_n17; // (signal)
  /*# DataPath.vhd:22:53 */
  assign memtoreg = control_module_n18; // (signal)
  /*# DataPath.vhd:22:63 */
  assign memorywrite = control_module_n20; // (signal)
  /*# DataPath.vhd:22:76 */
  assign alusrc = control_module_n21; // (signal)
  /*# DataPath.vhd:22:84 */
  assign regwrite = control_module_n22; // (signal)
  /*# DataPath.vhd:23:12 */
  assign lwr = control_module_n23; // (signal)
  /*# DataPath.vhd:23:40 */
  assign jm = control_module_n27; // (signal)
  /*# DataPath.vhd:23:44 */
  assign jal = control_module_n28; // (signal)
  /*# DataPath.vhd:23:49 */
  assign jr = control_module_n29; // (signal)
  /*# DataPath.vhd:24:12 */
  assign aluop = control_module_n19; // (signal)
  /*# DataPath.vhd:25:12 */
  assign writereg = n148; // (signal)
  /*# DataPath.vhd:26:12 */
  assign aluoperation = alucontrol_n85; // (signal)
  /*# DataPath.vhd:27:12 */
  assign shiftedjumpaddress = jaddress_shift2_n116; // (signal)
  /*# DataPath.vhd:28:12 */
  assign mem_addr = n96; // (signal)
  /*# DataPath.vhd:31:19 */
  assign n5 = instr[5:0]; // extract
  /*# DataPath.vhd:36:5 */
  pc_Bbehavioral program_counter (
    .clk(clk),
    .rst(reset),
    .pc_in(pc_in),
    .pc_out(program_counter_n6));
  /*# DataPath.vhd:43:5 */
  instructionmemory_Bbehavioral instruction_memory (
    .clk(clk),
    .address(pc_out),
    .memread(1'b1),
    .readdata(instruction_memory_n10));
  /*# DataPath.vhd:53:29 */
  assign n13 = instr[31:26]; // extract
  /*# DataPath.vhd:51:5 */
  control_Bcontrolarch control_module (
    .instruction(n13),
    .funct(funct),
    .regdst(control_module_n14),
    .jump(control_module_n15),
    .branch(control_module_n16),
    .memread(control_module_n17),
    .memtoreg(control_module_n18),
    .aluop(control_module_n19),
    .memwrite(control_module_n20),
    .alusrc(control_module_n21),
    .regwrite(control_module_n22),
    .lwr(control_module_n23),
    .bg(),
    .orequal(),
    .bspecial(),
    .jm(control_module_n27),
    .jal(control_module_n28),
    .jr(control_module_n29));
  /*# DataPath.vhd:73:22 */
  assign n62 = instr[15:11]; // extract
  /*# DataPath.vhd:73:62 */
  assign n63 = ~jal;
  /*# DataPath.vhd:73:55 */
  assign n64 = n63 & regdst;
  /*# DataPath.vhd:73:37 */
  assign n65 = n64 ? n62 : n70;
  /*# DataPath.vhd:74:19 */
  assign n66 = instr[20:16]; // extract
  /*# DataPath.vhd:74:45 */
  assign n67 = ~regdst;
  /*# DataPath.vhd:74:57 */
  assign n68 = ~jal;
  /*# DataPath.vhd:74:50 */
  assign n69 = n68 & n67;
  /*# DataPath.vhd:74:9 */
  assign n70 = n69 ? n66 : 5'b11111;
  /*# DataPath.vhd:80:32 */
  assign n73 = instr[25:21]; // extract
  /*# DataPath.vhd:81:32 */
  assign n74 = instr[20:16]; // extract
  /*# DataPath.vhd:76:6 */
  registerfile_Bregister_file_arch rf_inst (
    .read_sel1(n73),
    .read_sel2(n74),
    .write_sel(writereg),
    .write_data(regwritedata),
    .write_ena(regwrite),
    .clk(clk),
    .data1(rf_inst_n75),
    .data2(rf_inst_n76));
  /*# DataPath.vhd:90:19 */
  assign n81 = instr[15:0]; // extract
  /*# DataPath.vhd:88:6 */
  signextend_Bsignextendarch signextender (
    .a(n81),
    .b(signextender_n82));
  /*# DataPath.vhd:94:5 */
  alu_control_Bhadidigger alucontrol (
    .alu_op(aluop),
    .funct(funct),
    .alu_op_in(alucontrol_n85));
  /*# DataPath.vhd:101:37 */
  assign n88 = ~alusrc;
  /*# DataPath.vhd:101:25 */
  assign n89 = n88 ? read_data2 : immediate;
  /*# DataPath.vhd:102:5 */
  alu_Balu_arch alu_inst (
    .data1(read_data1),
    .data2(alu_b),
    .aluop(aluoperation),
    .dataout(alu_inst_n90),
    .zflag(alu_inst_n91));
  /*# DataPath.vhd:110:28 */
  assign n96 = lwr ? read_data1 : alu_res;
  /*# DataPath.vhd:111:5 */
  datamemory_Bbehavioral data_memory (
    .clk(clk),
    .address(mem_addr),
    .writedata(read_data2),
    .memwrite(memorywrite),
    .memread(memread),
    .readdata(data_memory_n97));
  /*# DataPath.vhd:121:57 */
  assign n100 = ~jal;
  /*# DataPath.vhd:121:50 */
  assign n101 = n100 & memtoreg;
  /*# DataPath.vhd:121:30 */
  assign n102 = n101 ? memorydata : n106;
  /*# DataPath.vhd:121:88 */
  assign n103 = ~memtoreg;
  /*# DataPath.vhd:121:101 */
  assign n104 = ~jal;
  /*# DataPath.vhd:121:93 */
  assign n105 = n104 & n103;
  /*# DataPath.vhd:121:62 */
  assign n106 = n105 ? alu_res : nextpc;
  /*# DataPath.vhd:122:5 */
  alu_Balu_arch pcadd4 (
    .data1(pc_out),
    .data2(32'b00000000000000000000000000000100),
    .aluop(4'b0010),
    .dataout(pcadd4_n110),
    .zflag());
  /*# DataPath.vhd:137:19 */
  assign n115 = instr[25:0]; // extract
  /*# DataPath.vhd:131:5 */
  shiftleft2_Bshiftarch_26_28 jaddress_shift2 (
    .a(n115),
    .b(jaddress_shift2_n116));
  /*# DataPath.vhd:141:5 */
  shiftleft2_Bshiftarch_32_32 baddress_shift2 (
    .a(immediate),
    .b(baddress_shift2_n119));
  /*# DataPath.vhd:146:23 */
  assign n122 = nextpc[31:28]; // extract
  /*# DataPath.vhd:146:38 */
  assign n123 = {n122, shiftedjumpaddress};
  /*# DataPath.vhd:148:5 */
  alu_Balu_arch brancher (
    .data1(nextpc),
    .data2(shiftedbranchaddress),
    .aluop(4'b0010),
    .dataout(brancher_n125),
    .zflag());
  /*# DataPath.vhd:156:19 */
  assign n130 = zero & branch;
  /*# DataPath.vhd:157:42 */
  assign n131 = ~pcsrc;
  /*# DataPath.vhd:157:31 */
  assign n132 = n131 ? nextpc : branchaddress;
  /*# DataPath.vhd:158:48 */
  assign n133 = ~jump;
  /*# DataPath.vhd:158:38 */
  assign n134 = n133 ? addressorbranch : jaddress;
  /*# DataPath.vhd:159:43 */
  assign n135 = ~jm;
  /*# DataPath.vhd:159:56 */
  assign n136 = ~jr;
  /*# DataPath.vhd:159:49 */
  assign n137 = n136 & n135;
  /*# DataPath.vhd:159:35 */
  assign n138 = n137 ? addressorjump : n141;
  /*# DataPath.vhd:159:95 */
  assign n139 = ~jr;
  /*# DataPath.vhd:159:89 */
  assign n140 = n139 & jm;
  /*# DataPath.vhd:159:61 */
  assign n141 = n140 ? memorydata : n142;
  /*# DataPath.vhd:159:100 */
  assign n142 = jr ? read_data1 : addressorjump;
  /*# DataPath.vhd:19:163 */
  assign n143 = jal | n105;
  /*# DataPath.vhd:19:163 */
  assign n144 = n143 | n101;
  /*# DataPath.vhd:19:163 */
  always @(n144)
    n145 <= n102;
  /*# DataPath.vhd:25:12 */
  assign n146 = jal | n69;
  /*# DataPath.vhd:25:12 */
  assign n147 = n146 | n64;
  /*# DataPath.vhd:25:12 */
  always @(n147)
    n148 <= n65;
endmodule

