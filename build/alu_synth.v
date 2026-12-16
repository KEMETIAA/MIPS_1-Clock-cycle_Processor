module alu
  (input  [31:0] data1,
   input  [31:0] data2,
   input  [3:0] aluop,
   output [31:0] dataout,
   output zflag);
  wire [32:0] result;
  wire [31:0] bb;
  wire [31:0] outsignal;
  wire vflag;
  wire [31:0] n2;
  wire [31:0] n4;
  wire n5;
  wire [31:0] n6;
  wire [32:0] n8;
  wire n9;
  wire [32:0] n10;
  wire [32:0] n11;
  wire n12;
  wire [32:0] n13;
  wire [32:0] n15;
  wire [32:0] n17;
  wire [32:0] n18;
  wire n20;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire n25;
  wire n26;
  wire n27;
  wire n28;
  wire [31:0] n30;
  wire n32;
  wire [31:0] n33;
  wire [31:0] n34;
  wire n36;
  wire [31:0] n37;
  wire [31:0] n38;
  wire n40;
  wire [31:0] n41;
  wire [31:0] n42;
  wire n44;
  wire [31:0] n45;
  wire [31:0] n46;
  wire [31:0] n47;
  wire n49;
  wire [31:0] n50;
  wire n51;
  wire n52;
  wire [31:0] n54;
  wire n57;
  wire n58;
  assign dataout = outsignal; //(module output)
  assign zflag = n58; //(module output)
  /*# alu.vhd:16:8 */
  assign result = n13; // (signal)
  /*# alu.vhd:17:8 */
  assign bb = n6; // (signal)
  /*# alu.vhd:18:8 */
  assign outsignal = n33; // (signal)
  /*# alu.vhd:19:8 */
  assign vflag = n28; // (signal)
  /*# alu.vhd:21:37 */
  assign n2 = ~data2;
  /*# alu.vhd:21:48 */
  assign n4 = n2 + 32'b00000000000000000000000000000001;
  /*# alu.vhd:21:63 */
  assign n5 = aluop[2]; // extract
  /*# alu.vhd:21:53 */
  assign n6 = n5 ? n4 : data2;
  /*# alu.vhd:22:36 */
  assign n8 = {1'b0, data1};
  /*# alu.vhd:22:59 */
  assign n9 = bb[31]; // extract
  /*# alu.vhd:22:63 */
  assign n10 = {n9, bb};
  /*# alu.vhd:22:54 */
  assign n11 = n8 + n10;
  /*# alu.vhd:22:89 */
  assign n12 = aluop[2]; // extract
  /*# alu.vhd:22:79 */
  assign n13 = n12 ? n11 : n18;
  /*# alu.vhd:22:125 */
  assign n15 = {1'b0, data1};
  /*# alu.vhd:22:149 */
  assign n17 = {1'b0, bb};
  /*# alu.vhd:22:143 */
  assign n18 = n15 + n17;
  /*# alu.vhd:23:33 */
  assign n20 = data1[31]; // extract
  /*# alu.vhd:23:46 */
  assign n21 = data2[31]; // extract
  /*# alu.vhd:23:38 */
  assign n22 = n20 != n21;
  /*# alu.vhd:23:67 */
  assign n23 = result[31]; // extract
  /*# alu.vhd:23:79 */
  assign n24 = data1[31]; // extract
  /*# alu.vhd:23:72 */
  assign n25 = n23 == n24;
  /*# alu.vhd:23:57 */
  assign n26 = ~n25;
  /*# alu.vhd:23:52 */
  assign n27 = n26 & n22;
  /*# alu.vhd:23:22 */
  assign n28 = n27 ? 1'b1 : 1'b0;
  /*# alu.vhd:25:24 */
  assign n30 = data1 & data2;
  /*# alu.vhd:25:45 */
  assign n32 = aluop == 4'b0000;
  /*# alu.vhd:25:34 */
  assign n33 = n32 ? n30 : n37;
  /*# alu.vhd:26:19 */
  assign n34 = data1 | data2;
  /*# alu.vhd:26:39 */
  assign n36 = aluop == 4'b0001;
  /*# alu.vhd:25:54 */
  assign n37 = n36 ? n34 : n41;
  /*# alu.vhd:27:19 */
  assign n38 = result[31:0]; // extract
  /*# alu.vhd:27:45 */
  assign n40 = aluop == 4'b0010;
  /*# alu.vhd:26:48 */
  assign n41 = n40 ? n38 : n45;
  /*# alu.vhd:28:19 */
  assign n42 = result[31:0]; // extract
  /*# alu.vhd:28:44 */
  assign n44 = aluop == 4'b0110;
  /*# alu.vhd:27:54 */
  assign n45 = n44 ? n42 : n50;
  /*# alu.vhd:29:24 */
  assign n46 = data1 | data2;
  /*# alu.vhd:29:14 */
  assign n47 = ~n46;
  /*# alu.vhd:29:46 */
  assign n49 = aluop == 4'b1100;
  /*# alu.vhd:28:52 */
  assign n50 = n49 ? n47 : n54;
  /*# alu.vhd:30:41 */
  assign n51 = result[31]; // extract
  /*# alu.vhd:30:46 */
  assign n52 = n51 ^ vflag;
  /*# alu.vhd:30:32 */
  assign n54 = {31'b0000000000000000000000000000000, n52};
  /*# alu.vhd:34:46 */
  assign n57 = outsignal == 32'b00000000000000000000000000000000;
  /*# alu.vhd:34:18 */
  assign n58 = n57 ? 1'b1 : 1'b0;
endmodule

