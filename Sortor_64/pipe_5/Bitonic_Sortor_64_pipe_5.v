// -----------------------------------------------------------------------------
// Auto-generated Verilog for Bitonic Sorter
// N = 64, PIPE_NUM = 5
// Top module first, then partition modules, then comparator module
// -----------------------------------------------------------------------------

module Bitonic_Sortor_64_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire                    clk,
    input  wire [64*DW-1:0]        data_in,
    output wire [64*DW-1:0]        data_out,
    output wire [64*IW-1:0]        index_out
);

    // -------------------------------------------------------------------------
    // Internal signals
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_reg_0;
    reg  [64*DW-1:0] layer_out_reg_5;
    reg  [64*DW-1:0] layer_out_reg_9;
    reg  [64*DW-1:0] layer_out_reg_13;
    reg  [64*DW-1:0] layer_out_reg_17;
    reg  [64*DW-1:0] layer_out_reg_21;

    wire [64*IW-1:0] index_out_reg_0;
    reg  [64*IW-1:0] index_out_reg_5;
    reg  [64*IW-1:0] index_out_reg_9;
    reg  [64*IW-1:0] index_out_reg_13;
    reg  [64*IW-1:0] index_out_reg_17;
    reg  [64*IW-1:0] index_out_reg_21;

    wire [64*DW-1:0] layer_out_5;
    wire [64*DW-1:0] layer_out_9;
    wire [64*DW-1:0] layer_out_13;
    wire [64*DW-1:0] layer_out_17;
    wire [64*DW-1:0] layer_out_21;

    wire [64*IW-1:0] index_out_5;
    wire [64*IW-1:0] index_out_9;
    wire [64*IW-1:0] index_out_13;
    wire [64*IW-1:0] index_out_17;
    wire [64*IW-1:0] index_out_21;

    // -------------------------------------------------------------------------
    // Input stage
    // -------------------------------------------------------------------------
    assign layer_out_reg_0 = data_in;
    assign index_out_reg_0[0*IW +: IW] = 6'd0;
    assign index_out_reg_0[1*IW +: IW] = 6'd1;
    assign index_out_reg_0[2*IW +: IW] = 6'd2;
    assign index_out_reg_0[3*IW +: IW] = 6'd3;
    assign index_out_reg_0[4*IW +: IW] = 6'd4;
    assign index_out_reg_0[5*IW +: IW] = 6'd5;
    assign index_out_reg_0[6*IW +: IW] = 6'd6;
    assign index_out_reg_0[7*IW +: IW] = 6'd7;
    assign index_out_reg_0[8*IW +: IW] = 6'd8;
    assign index_out_reg_0[9*IW +: IW] = 6'd9;
    assign index_out_reg_0[10*IW +: IW] = 6'd10;
    assign index_out_reg_0[11*IW +: IW] = 6'd11;
    assign index_out_reg_0[12*IW +: IW] = 6'd12;
    assign index_out_reg_0[13*IW +: IW] = 6'd13;
    assign index_out_reg_0[14*IW +: IW] = 6'd14;
    assign index_out_reg_0[15*IW +: IW] = 6'd15;
    assign index_out_reg_0[16*IW +: IW] = 6'd16;
    assign index_out_reg_0[17*IW +: IW] = 6'd17;
    assign index_out_reg_0[18*IW +: IW] = 6'd18;
    assign index_out_reg_0[19*IW +: IW] = 6'd19;
    assign index_out_reg_0[20*IW +: IW] = 6'd20;
    assign index_out_reg_0[21*IW +: IW] = 6'd21;
    assign index_out_reg_0[22*IW +: IW] = 6'd22;
    assign index_out_reg_0[23*IW +: IW] = 6'd23;
    assign index_out_reg_0[24*IW +: IW] = 6'd24;
    assign index_out_reg_0[25*IW +: IW] = 6'd25;
    assign index_out_reg_0[26*IW +: IW] = 6'd26;
    assign index_out_reg_0[27*IW +: IW] = 6'd27;
    assign index_out_reg_0[28*IW +: IW] = 6'd28;
    assign index_out_reg_0[29*IW +: IW] = 6'd29;
    assign index_out_reg_0[30*IW +: IW] = 6'd30;
    assign index_out_reg_0[31*IW +: IW] = 6'd31;
    assign index_out_reg_0[32*IW +: IW] = 6'd32;
    assign index_out_reg_0[33*IW +: IW] = 6'd33;
    assign index_out_reg_0[34*IW +: IW] = 6'd34;
    assign index_out_reg_0[35*IW +: IW] = 6'd35;
    assign index_out_reg_0[36*IW +: IW] = 6'd36;
    assign index_out_reg_0[37*IW +: IW] = 6'd37;
    assign index_out_reg_0[38*IW +: IW] = 6'd38;
    assign index_out_reg_0[39*IW +: IW] = 6'd39;
    assign index_out_reg_0[40*IW +: IW] = 6'd40;
    assign index_out_reg_0[41*IW +: IW] = 6'd41;
    assign index_out_reg_0[42*IW +: IW] = 6'd42;
    assign index_out_reg_0[43*IW +: IW] = 6'd43;
    assign index_out_reg_0[44*IW +: IW] = 6'd44;
    assign index_out_reg_0[45*IW +: IW] = 6'd45;
    assign index_out_reg_0[46*IW +: IW] = 6'd46;
    assign index_out_reg_0[47*IW +: IW] = 6'd47;
    assign index_out_reg_0[48*IW +: IW] = 6'd48;
    assign index_out_reg_0[49*IW +: IW] = 6'd49;
    assign index_out_reg_0[50*IW +: IW] = 6'd50;
    assign index_out_reg_0[51*IW +: IW] = 6'd51;
    assign index_out_reg_0[52*IW +: IW] = 6'd52;
    assign index_out_reg_0[53*IW +: IW] = 6'd53;
    assign index_out_reg_0[54*IW +: IW] = 6'd54;
    assign index_out_reg_0[55*IW +: IW] = 6'd55;
    assign index_out_reg_0[56*IW +: IW] = 6'd56;
    assign index_out_reg_0[57*IW +: IW] = 6'd57;
    assign index_out_reg_0[58*IW +: IW] = 6'd58;
    assign index_out_reg_0[59*IW +: IW] = 6'd59;
    assign index_out_reg_0[60*IW +: IW] = 6'd60;
    assign index_out_reg_0[61*IW +: IW] = 6'd61;
    assign index_out_reg_0[62*IW +: IW] = 6'd62;
    assign index_out_reg_0[63*IW +: IW] = 6'd63;

    // -------------------------------------------------------------------------
    // Partition instances and pipeline registers
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Partition 0: layers 1 to 5
    // ---------------------------------------------------------------------
    Bitonic_Sortor_Part_0_pipe_5 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_0 (
        .data_in  (layer_out_reg_0),
        .index_in (index_out_reg_0),
        .data_out (layer_out_5),
        .index_out(index_out_5)
    );

    // ---------------------------------------------------------------------
    // Partition 1: layers 6 to 9
    // ---------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_5 <= layer_out_5;
    end

    always @(posedge clk) begin
        index_out_reg_5 <= index_out_5;
    end

    Bitonic_Sortor_Part_1_pipe_5 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_1 (
        .data_in  (layer_out_reg_5),
        .index_in (index_out_reg_5),
        .data_out (layer_out_9),
        .index_out(index_out_9)
    );

    // ---------------------------------------------------------------------
    // Partition 2: layers 10 to 13
    // ---------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_9 <= layer_out_9;
    end

    always @(posedge clk) begin
        index_out_reg_9 <= index_out_9;
    end

    Bitonic_Sortor_Part_2_pipe_5 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_2 (
        .data_in  (layer_out_reg_9),
        .index_in (index_out_reg_9),
        .data_out (layer_out_13),
        .index_out(index_out_13)
    );

    // ---------------------------------------------------------------------
    // Partition 3: layers 14 to 17
    // ---------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_13 <= layer_out_13;
    end

    always @(posedge clk) begin
        index_out_reg_13 <= index_out_13;
    end

    Bitonic_Sortor_Part_3_pipe_5 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_3 (
        .data_in  (layer_out_reg_13),
        .index_in (index_out_reg_13),
        .data_out (layer_out_17),
        .index_out(index_out_17)
    );

    // ---------------------------------------------------------------------
    // Partition 4: layers 18 to 21
    // ---------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_17 <= layer_out_17;
    end

    always @(posedge clk) begin
        index_out_reg_17 <= index_out_17;
    end

    Bitonic_Sortor_Part_4_pipe_5 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_4 (
        .data_in  (layer_out_reg_17),
        .index_in (index_out_reg_17),
        .data_out (layer_out_21),
        .index_out(index_out_21)
    );

    // -------------------------------------------------------------------------
    // Output registers
    // -------------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_21 <= layer_out_21;
    end

    always @(posedge clk) begin
        index_out_reg_21 <= index_out_21;
    end

    assign data_out  = layer_out_reg_21;
    assign index_out = index_out_reg_21;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_0_pipe_5
// =============================================================================
module Bitonic_Sortor_Part_0_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [64*DW-1:0] data_in,
    input  wire [64*IW-1:0] index_in,
    output wire [64*DW-1:0] data_out,
    output wire [64*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_1;
    wire [64*DW-1:0] layer_out_2;
    wire [64*DW-1:0] layer_out_3;
    wire [64*DW-1:0] layer_out_4;
    wire [64*DW-1:0] layer_out_5;

    wire [64*IW-1:0] index_out_1;
    wire [64*IW-1:0] index_out_2;
    wire [64*IW-1:0] index_out_3;
    wire [64*IW-1:0] index_out_4;
    wire [64*IW-1:0] index_out_5;

    // -------------------------------------------------------------------------
    // Comparator instances
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Layer 1
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_0 (
        .a_in     (data_in[0*DW +: DW]),
        .a_in_idx (index_in[0*IW +: IW]),
        .b_in     (data_in[1*DW +: DW]),
        .b_in_idx (index_in[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[0*DW +: DW]),
        .a_out_idx(index_out_1[0*IW +: IW]),
        .b_out    (layer_out_1[1*DW +: DW]),
        .b_out_idx(index_out_1[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_1 (
        .a_in     (data_in[2*DW +: DW]),
        .a_in_idx (index_in[2*IW +: IW]),
        .b_in     (data_in[3*DW +: DW]),
        .b_in_idx (index_in[3*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[2*DW +: DW]),
        .a_out_idx(index_out_1[2*IW +: IW]),
        .b_out    (layer_out_1[3*DW +: DW]),
        .b_out_idx(index_out_1[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_2 (
        .a_in     (data_in[4*DW +: DW]),
        .a_in_idx (index_in[4*IW +: IW]),
        .b_in     (data_in[5*DW +: DW]),
        .b_in_idx (index_in[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[4*DW +: DW]),
        .a_out_idx(index_out_1[4*IW +: IW]),
        .b_out    (layer_out_1[5*DW +: DW]),
        .b_out_idx(index_out_1[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_3 (
        .a_in     (data_in[6*DW +: DW]),
        .a_in_idx (index_in[6*IW +: IW]),
        .b_in     (data_in[7*DW +: DW]),
        .b_in_idx (index_in[7*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[6*DW +: DW]),
        .a_out_idx(index_out_1[6*IW +: IW]),
        .b_out    (layer_out_1[7*DW +: DW]),
        .b_out_idx(index_out_1[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_4 (
        .a_in     (data_in[8*DW +: DW]),
        .a_in_idx (index_in[8*IW +: IW]),
        .b_in     (data_in[9*DW +: DW]),
        .b_in_idx (index_in[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[8*DW +: DW]),
        .a_out_idx(index_out_1[8*IW +: IW]),
        .b_out    (layer_out_1[9*DW +: DW]),
        .b_out_idx(index_out_1[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_5 (
        .a_in     (data_in[10*DW +: DW]),
        .a_in_idx (index_in[10*IW +: IW]),
        .b_in     (data_in[11*DW +: DW]),
        .b_in_idx (index_in[11*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[10*DW +: DW]),
        .a_out_idx(index_out_1[10*IW +: IW]),
        .b_out    (layer_out_1[11*DW +: DW]),
        .b_out_idx(index_out_1[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_6 (
        .a_in     (data_in[12*DW +: DW]),
        .a_in_idx (index_in[12*IW +: IW]),
        .b_in     (data_in[13*DW +: DW]),
        .b_in_idx (index_in[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[12*DW +: DW]),
        .a_out_idx(index_out_1[12*IW +: IW]),
        .b_out    (layer_out_1[13*DW +: DW]),
        .b_out_idx(index_out_1[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_7 (
        .a_in     (data_in[14*DW +: DW]),
        .a_in_idx (index_in[14*IW +: IW]),
        .b_in     (data_in[15*DW +: DW]),
        .b_in_idx (index_in[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[14*DW +: DW]),
        .a_out_idx(index_out_1[14*IW +: IW]),
        .b_out    (layer_out_1[15*DW +: DW]),
        .b_out_idx(index_out_1[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_8 (
        .a_in     (data_in[16*DW +: DW]),
        .a_in_idx (index_in[16*IW +: IW]),
        .b_in     (data_in[17*DW +: DW]),
        .b_in_idx (index_in[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[16*DW +: DW]),
        .a_out_idx(index_out_1[16*IW +: IW]),
        .b_out    (layer_out_1[17*DW +: DW]),
        .b_out_idx(index_out_1[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_9 (
        .a_in     (data_in[18*DW +: DW]),
        .a_in_idx (index_in[18*IW +: IW]),
        .b_in     (data_in[19*DW +: DW]),
        .b_in_idx (index_in[19*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[18*DW +: DW]),
        .a_out_idx(index_out_1[18*IW +: IW]),
        .b_out    (layer_out_1[19*DW +: DW]),
        .b_out_idx(index_out_1[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_10 (
        .a_in     (data_in[20*DW +: DW]),
        .a_in_idx (index_in[20*IW +: IW]),
        .b_in     (data_in[21*DW +: DW]),
        .b_in_idx (index_in[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[20*DW +: DW]),
        .a_out_idx(index_out_1[20*IW +: IW]),
        .b_out    (layer_out_1[21*DW +: DW]),
        .b_out_idx(index_out_1[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_11 (
        .a_in     (data_in[22*DW +: DW]),
        .a_in_idx (index_in[22*IW +: IW]),
        .b_in     (data_in[23*DW +: DW]),
        .b_in_idx (index_in[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[22*DW +: DW]),
        .a_out_idx(index_out_1[22*IW +: IW]),
        .b_out    (layer_out_1[23*DW +: DW]),
        .b_out_idx(index_out_1[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_12 (
        .a_in     (data_in[24*DW +: DW]),
        .a_in_idx (index_in[24*IW +: IW]),
        .b_in     (data_in[25*DW +: DW]),
        .b_in_idx (index_in[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[24*DW +: DW]),
        .a_out_idx(index_out_1[24*IW +: IW]),
        .b_out    (layer_out_1[25*DW +: DW]),
        .b_out_idx(index_out_1[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_13 (
        .a_in     (data_in[26*DW +: DW]),
        .a_in_idx (index_in[26*IW +: IW]),
        .b_in     (data_in[27*DW +: DW]),
        .b_in_idx (index_in[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[26*DW +: DW]),
        .a_out_idx(index_out_1[26*IW +: IW]),
        .b_out    (layer_out_1[27*DW +: DW]),
        .b_out_idx(index_out_1[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_14 (
        .a_in     (data_in[28*DW +: DW]),
        .a_in_idx (index_in[28*IW +: IW]),
        .b_in     (data_in[29*DW +: DW]),
        .b_in_idx (index_in[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[28*DW +: DW]),
        .a_out_idx(index_out_1[28*IW +: IW]),
        .b_out    (layer_out_1[29*DW +: DW]),
        .b_out_idx(index_out_1[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_15 (
        .a_in     (data_in[30*DW +: DW]),
        .a_in_idx (index_in[30*IW +: IW]),
        .b_in     (data_in[31*DW +: DW]),
        .b_in_idx (index_in[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[30*DW +: DW]),
        .a_out_idx(index_out_1[30*IW +: IW]),
        .b_out    (layer_out_1[31*DW +: DW]),
        .b_out_idx(index_out_1[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_16 (
        .a_in     (data_in[32*DW +: DW]),
        .a_in_idx (index_in[32*IW +: IW]),
        .b_in     (data_in[33*DW +: DW]),
        .b_in_idx (index_in[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[32*DW +: DW]),
        .a_out_idx(index_out_1[32*IW +: IW]),
        .b_out    (layer_out_1[33*DW +: DW]),
        .b_out_idx(index_out_1[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_17 (
        .a_in     (data_in[34*DW +: DW]),
        .a_in_idx (index_in[34*IW +: IW]),
        .b_in     (data_in[35*DW +: DW]),
        .b_in_idx (index_in[35*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[34*DW +: DW]),
        .a_out_idx(index_out_1[34*IW +: IW]),
        .b_out    (layer_out_1[35*DW +: DW]),
        .b_out_idx(index_out_1[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_18 (
        .a_in     (data_in[36*DW +: DW]),
        .a_in_idx (index_in[36*IW +: IW]),
        .b_in     (data_in[37*DW +: DW]),
        .b_in_idx (index_in[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[36*DW +: DW]),
        .a_out_idx(index_out_1[36*IW +: IW]),
        .b_out    (layer_out_1[37*DW +: DW]),
        .b_out_idx(index_out_1[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_19 (
        .a_in     (data_in[38*DW +: DW]),
        .a_in_idx (index_in[38*IW +: IW]),
        .b_in     (data_in[39*DW +: DW]),
        .b_in_idx (index_in[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[38*DW +: DW]),
        .a_out_idx(index_out_1[38*IW +: IW]),
        .b_out    (layer_out_1[39*DW +: DW]),
        .b_out_idx(index_out_1[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_20 (
        .a_in     (data_in[40*DW +: DW]),
        .a_in_idx (index_in[40*IW +: IW]),
        .b_in     (data_in[41*DW +: DW]),
        .b_in_idx (index_in[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[40*DW +: DW]),
        .a_out_idx(index_out_1[40*IW +: IW]),
        .b_out    (layer_out_1[41*DW +: DW]),
        .b_out_idx(index_out_1[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_21 (
        .a_in     (data_in[42*DW +: DW]),
        .a_in_idx (index_in[42*IW +: IW]),
        .b_in     (data_in[43*DW +: DW]),
        .b_in_idx (index_in[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[42*DW +: DW]),
        .a_out_idx(index_out_1[42*IW +: IW]),
        .b_out    (layer_out_1[43*DW +: DW]),
        .b_out_idx(index_out_1[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_22 (
        .a_in     (data_in[44*DW +: DW]),
        .a_in_idx (index_in[44*IW +: IW]),
        .b_in     (data_in[45*DW +: DW]),
        .b_in_idx (index_in[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[44*DW +: DW]),
        .a_out_idx(index_out_1[44*IW +: IW]),
        .b_out    (layer_out_1[45*DW +: DW]),
        .b_out_idx(index_out_1[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_23 (
        .a_in     (data_in[46*DW +: DW]),
        .a_in_idx (index_in[46*IW +: IW]),
        .b_in     (data_in[47*DW +: DW]),
        .b_in_idx (index_in[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[46*DW +: DW]),
        .a_out_idx(index_out_1[46*IW +: IW]),
        .b_out    (layer_out_1[47*DW +: DW]),
        .b_out_idx(index_out_1[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_24 (
        .a_in     (data_in[48*DW +: DW]),
        .a_in_idx (index_in[48*IW +: IW]),
        .b_in     (data_in[49*DW +: DW]),
        .b_in_idx (index_in[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[48*DW +: DW]),
        .a_out_idx(index_out_1[48*IW +: IW]),
        .b_out    (layer_out_1[49*DW +: DW]),
        .b_out_idx(index_out_1[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_25 (
        .a_in     (data_in[50*DW +: DW]),
        .a_in_idx (index_in[50*IW +: IW]),
        .b_in     (data_in[51*DW +: DW]),
        .b_in_idx (index_in[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[50*DW +: DW]),
        .a_out_idx(index_out_1[50*IW +: IW]),
        .b_out    (layer_out_1[51*DW +: DW]),
        .b_out_idx(index_out_1[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_26 (
        .a_in     (data_in[52*DW +: DW]),
        .a_in_idx (index_in[52*IW +: IW]),
        .b_in     (data_in[53*DW +: DW]),
        .b_in_idx (index_in[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[52*DW +: DW]),
        .a_out_idx(index_out_1[52*IW +: IW]),
        .b_out    (layer_out_1[53*DW +: DW]),
        .b_out_idx(index_out_1[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_27 (
        .a_in     (data_in[54*DW +: DW]),
        .a_in_idx (index_in[54*IW +: IW]),
        .b_in     (data_in[55*DW +: DW]),
        .b_in_idx (index_in[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[54*DW +: DW]),
        .a_out_idx(index_out_1[54*IW +: IW]),
        .b_out    (layer_out_1[55*DW +: DW]),
        .b_out_idx(index_out_1[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_28 (
        .a_in     (data_in[56*DW +: DW]),
        .a_in_idx (index_in[56*IW +: IW]),
        .b_in     (data_in[57*DW +: DW]),
        .b_in_idx (index_in[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[56*DW +: DW]),
        .a_out_idx(index_out_1[56*IW +: IW]),
        .b_out    (layer_out_1[57*DW +: DW]),
        .b_out_idx(index_out_1[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_29 (
        .a_in     (data_in[58*DW +: DW]),
        .a_in_idx (index_in[58*IW +: IW]),
        .b_in     (data_in[59*DW +: DW]),
        .b_in_idx (index_in[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[58*DW +: DW]),
        .a_out_idx(index_out_1[58*IW +: IW]),
        .b_out    (layer_out_1[59*DW +: DW]),
        .b_out_idx(index_out_1[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_30 (
        .a_in     (data_in[60*DW +: DW]),
        .a_in_idx (index_in[60*IW +: IW]),
        .b_in     (data_in[61*DW +: DW]),
        .b_in_idx (index_in[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_1[60*DW +: DW]),
        .a_out_idx(index_out_1[60*IW +: IW]),
        .b_out    (layer_out_1[61*DW +: DW]),
        .b_out_idx(index_out_1[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_1_31 (
        .a_in     (data_in[62*DW +: DW]),
        .a_in_idx (index_in[62*IW +: IW]),
        .b_in     (data_in[63*DW +: DW]),
        .b_in_idx (index_in[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_1[62*DW +: DW]),
        .a_out_idx(index_out_1[62*IW +: IW]),
        .b_out    (layer_out_1[63*DW +: DW]),
        .b_out_idx(index_out_1[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 2
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_0 (
        .a_in     (layer_out_1[0*DW +: DW]),
        .a_in_idx (index_out_1[0*IW +: IW]),
        .b_in     (layer_out_1[2*DW +: DW]),
        .b_in_idx (index_out_1[2*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[0*DW +: DW]),
        .a_out_idx(index_out_2[0*IW +: IW]),
        .b_out    (layer_out_2[2*DW +: DW]),
        .b_out_idx(index_out_2[2*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_1 (
        .a_in     (layer_out_1[1*DW +: DW]),
        .a_in_idx (index_out_1[1*IW +: IW]),
        .b_in     (layer_out_1[3*DW +: DW]),
        .b_in_idx (index_out_1[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[1*DW +: DW]),
        .a_out_idx(index_out_2[1*IW +: IW]),
        .b_out    (layer_out_2[3*DW +: DW]),
        .b_out_idx(index_out_2[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_2 (
        .a_in     (layer_out_1[4*DW +: DW]),
        .a_in_idx (index_out_1[4*IW +: IW]),
        .b_in     (layer_out_1[6*DW +: DW]),
        .b_in_idx (index_out_1[6*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[4*DW +: DW]),
        .a_out_idx(index_out_2[4*IW +: IW]),
        .b_out    (layer_out_2[6*DW +: DW]),
        .b_out_idx(index_out_2[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_3 (
        .a_in     (layer_out_1[5*DW +: DW]),
        .a_in_idx (index_out_1[5*IW +: IW]),
        .b_in     (layer_out_1[7*DW +: DW]),
        .b_in_idx (index_out_1[7*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[5*DW +: DW]),
        .a_out_idx(index_out_2[5*IW +: IW]),
        .b_out    (layer_out_2[7*DW +: DW]),
        .b_out_idx(index_out_2[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_4 (
        .a_in     (layer_out_1[8*DW +: DW]),
        .a_in_idx (index_out_1[8*IW +: IW]),
        .b_in     (layer_out_1[10*DW +: DW]),
        .b_in_idx (index_out_1[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[8*DW +: DW]),
        .a_out_idx(index_out_2[8*IW +: IW]),
        .b_out    (layer_out_2[10*DW +: DW]),
        .b_out_idx(index_out_2[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_5 (
        .a_in     (layer_out_1[9*DW +: DW]),
        .a_in_idx (index_out_1[9*IW +: IW]),
        .b_in     (layer_out_1[11*DW +: DW]),
        .b_in_idx (index_out_1[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[9*DW +: DW]),
        .a_out_idx(index_out_2[9*IW +: IW]),
        .b_out    (layer_out_2[11*DW +: DW]),
        .b_out_idx(index_out_2[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_6 (
        .a_in     (layer_out_1[12*DW +: DW]),
        .a_in_idx (index_out_1[12*IW +: IW]),
        .b_in     (layer_out_1[14*DW +: DW]),
        .b_in_idx (index_out_1[14*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[12*DW +: DW]),
        .a_out_idx(index_out_2[12*IW +: IW]),
        .b_out    (layer_out_2[14*DW +: DW]),
        .b_out_idx(index_out_2[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_7 (
        .a_in     (layer_out_1[13*DW +: DW]),
        .a_in_idx (index_out_1[13*IW +: IW]),
        .b_in     (layer_out_1[15*DW +: DW]),
        .b_in_idx (index_out_1[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[13*DW +: DW]),
        .a_out_idx(index_out_2[13*IW +: IW]),
        .b_out    (layer_out_2[15*DW +: DW]),
        .b_out_idx(index_out_2[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_8 (
        .a_in     (layer_out_1[16*DW +: DW]),
        .a_in_idx (index_out_1[16*IW +: IW]),
        .b_in     (layer_out_1[18*DW +: DW]),
        .b_in_idx (index_out_1[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[16*DW +: DW]),
        .a_out_idx(index_out_2[16*IW +: IW]),
        .b_out    (layer_out_2[18*DW +: DW]),
        .b_out_idx(index_out_2[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_9 (
        .a_in     (layer_out_1[17*DW +: DW]),
        .a_in_idx (index_out_1[17*IW +: IW]),
        .b_in     (layer_out_1[19*DW +: DW]),
        .b_in_idx (index_out_1[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[17*DW +: DW]),
        .a_out_idx(index_out_2[17*IW +: IW]),
        .b_out    (layer_out_2[19*DW +: DW]),
        .b_out_idx(index_out_2[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_10 (
        .a_in     (layer_out_1[20*DW +: DW]),
        .a_in_idx (index_out_1[20*IW +: IW]),
        .b_in     (layer_out_1[22*DW +: DW]),
        .b_in_idx (index_out_1[22*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[20*DW +: DW]),
        .a_out_idx(index_out_2[20*IW +: IW]),
        .b_out    (layer_out_2[22*DW +: DW]),
        .b_out_idx(index_out_2[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_11 (
        .a_in     (layer_out_1[21*DW +: DW]),
        .a_in_idx (index_out_1[21*IW +: IW]),
        .b_in     (layer_out_1[23*DW +: DW]),
        .b_in_idx (index_out_1[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[21*DW +: DW]),
        .a_out_idx(index_out_2[21*IW +: IW]),
        .b_out    (layer_out_2[23*DW +: DW]),
        .b_out_idx(index_out_2[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_12 (
        .a_in     (layer_out_1[24*DW +: DW]),
        .a_in_idx (index_out_1[24*IW +: IW]),
        .b_in     (layer_out_1[26*DW +: DW]),
        .b_in_idx (index_out_1[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[24*DW +: DW]),
        .a_out_idx(index_out_2[24*IW +: IW]),
        .b_out    (layer_out_2[26*DW +: DW]),
        .b_out_idx(index_out_2[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_13 (
        .a_in     (layer_out_1[25*DW +: DW]),
        .a_in_idx (index_out_1[25*IW +: IW]),
        .b_in     (layer_out_1[27*DW +: DW]),
        .b_in_idx (index_out_1[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[25*DW +: DW]),
        .a_out_idx(index_out_2[25*IW +: IW]),
        .b_out    (layer_out_2[27*DW +: DW]),
        .b_out_idx(index_out_2[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_14 (
        .a_in     (layer_out_1[28*DW +: DW]),
        .a_in_idx (index_out_1[28*IW +: IW]),
        .b_in     (layer_out_1[30*DW +: DW]),
        .b_in_idx (index_out_1[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[28*DW +: DW]),
        .a_out_idx(index_out_2[28*IW +: IW]),
        .b_out    (layer_out_2[30*DW +: DW]),
        .b_out_idx(index_out_2[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_15 (
        .a_in     (layer_out_1[29*DW +: DW]),
        .a_in_idx (index_out_1[29*IW +: IW]),
        .b_in     (layer_out_1[31*DW +: DW]),
        .b_in_idx (index_out_1[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[29*DW +: DW]),
        .a_out_idx(index_out_2[29*IW +: IW]),
        .b_out    (layer_out_2[31*DW +: DW]),
        .b_out_idx(index_out_2[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_16 (
        .a_in     (layer_out_1[32*DW +: DW]),
        .a_in_idx (index_out_1[32*IW +: IW]),
        .b_in     (layer_out_1[34*DW +: DW]),
        .b_in_idx (index_out_1[34*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[32*DW +: DW]),
        .a_out_idx(index_out_2[32*IW +: IW]),
        .b_out    (layer_out_2[34*DW +: DW]),
        .b_out_idx(index_out_2[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_17 (
        .a_in     (layer_out_1[33*DW +: DW]),
        .a_in_idx (index_out_1[33*IW +: IW]),
        .b_in     (layer_out_1[35*DW +: DW]),
        .b_in_idx (index_out_1[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[33*DW +: DW]),
        .a_out_idx(index_out_2[33*IW +: IW]),
        .b_out    (layer_out_2[35*DW +: DW]),
        .b_out_idx(index_out_2[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_18 (
        .a_in     (layer_out_1[36*DW +: DW]),
        .a_in_idx (index_out_1[36*IW +: IW]),
        .b_in     (layer_out_1[38*DW +: DW]),
        .b_in_idx (index_out_1[38*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[36*DW +: DW]),
        .a_out_idx(index_out_2[36*IW +: IW]),
        .b_out    (layer_out_2[38*DW +: DW]),
        .b_out_idx(index_out_2[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_19 (
        .a_in     (layer_out_1[37*DW +: DW]),
        .a_in_idx (index_out_1[37*IW +: IW]),
        .b_in     (layer_out_1[39*DW +: DW]),
        .b_in_idx (index_out_1[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[37*DW +: DW]),
        .a_out_idx(index_out_2[37*IW +: IW]),
        .b_out    (layer_out_2[39*DW +: DW]),
        .b_out_idx(index_out_2[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_20 (
        .a_in     (layer_out_1[40*DW +: DW]),
        .a_in_idx (index_out_1[40*IW +: IW]),
        .b_in     (layer_out_1[42*DW +: DW]),
        .b_in_idx (index_out_1[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[40*DW +: DW]),
        .a_out_idx(index_out_2[40*IW +: IW]),
        .b_out    (layer_out_2[42*DW +: DW]),
        .b_out_idx(index_out_2[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_21 (
        .a_in     (layer_out_1[41*DW +: DW]),
        .a_in_idx (index_out_1[41*IW +: IW]),
        .b_in     (layer_out_1[43*DW +: DW]),
        .b_in_idx (index_out_1[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[41*DW +: DW]),
        .a_out_idx(index_out_2[41*IW +: IW]),
        .b_out    (layer_out_2[43*DW +: DW]),
        .b_out_idx(index_out_2[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_22 (
        .a_in     (layer_out_1[44*DW +: DW]),
        .a_in_idx (index_out_1[44*IW +: IW]),
        .b_in     (layer_out_1[46*DW +: DW]),
        .b_in_idx (index_out_1[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[44*DW +: DW]),
        .a_out_idx(index_out_2[44*IW +: IW]),
        .b_out    (layer_out_2[46*DW +: DW]),
        .b_out_idx(index_out_2[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_23 (
        .a_in     (layer_out_1[45*DW +: DW]),
        .a_in_idx (index_out_1[45*IW +: IW]),
        .b_in     (layer_out_1[47*DW +: DW]),
        .b_in_idx (index_out_1[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[45*DW +: DW]),
        .a_out_idx(index_out_2[45*IW +: IW]),
        .b_out    (layer_out_2[47*DW +: DW]),
        .b_out_idx(index_out_2[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_24 (
        .a_in     (layer_out_1[48*DW +: DW]),
        .a_in_idx (index_out_1[48*IW +: IW]),
        .b_in     (layer_out_1[50*DW +: DW]),
        .b_in_idx (index_out_1[50*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[48*DW +: DW]),
        .a_out_idx(index_out_2[48*IW +: IW]),
        .b_out    (layer_out_2[50*DW +: DW]),
        .b_out_idx(index_out_2[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_25 (
        .a_in     (layer_out_1[49*DW +: DW]),
        .a_in_idx (index_out_1[49*IW +: IW]),
        .b_in     (layer_out_1[51*DW +: DW]),
        .b_in_idx (index_out_1[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[49*DW +: DW]),
        .a_out_idx(index_out_2[49*IW +: IW]),
        .b_out    (layer_out_2[51*DW +: DW]),
        .b_out_idx(index_out_2[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_26 (
        .a_in     (layer_out_1[52*DW +: DW]),
        .a_in_idx (index_out_1[52*IW +: IW]),
        .b_in     (layer_out_1[54*DW +: DW]),
        .b_in_idx (index_out_1[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[52*DW +: DW]),
        .a_out_idx(index_out_2[52*IW +: IW]),
        .b_out    (layer_out_2[54*DW +: DW]),
        .b_out_idx(index_out_2[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_27 (
        .a_in     (layer_out_1[53*DW +: DW]),
        .a_in_idx (index_out_1[53*IW +: IW]),
        .b_in     (layer_out_1[55*DW +: DW]),
        .b_in_idx (index_out_1[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[53*DW +: DW]),
        .a_out_idx(index_out_2[53*IW +: IW]),
        .b_out    (layer_out_2[55*DW +: DW]),
        .b_out_idx(index_out_2[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_28 (
        .a_in     (layer_out_1[56*DW +: DW]),
        .a_in_idx (index_out_1[56*IW +: IW]),
        .b_in     (layer_out_1[58*DW +: DW]),
        .b_in_idx (index_out_1[58*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[56*DW +: DW]),
        .a_out_idx(index_out_2[56*IW +: IW]),
        .b_out    (layer_out_2[58*DW +: DW]),
        .b_out_idx(index_out_2[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_29 (
        .a_in     (layer_out_1[57*DW +: DW]),
        .a_in_idx (index_out_1[57*IW +: IW]),
        .b_in     (layer_out_1[59*DW +: DW]),
        .b_in_idx (index_out_1[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_2[57*DW +: DW]),
        .a_out_idx(index_out_2[57*IW +: IW]),
        .b_out    (layer_out_2[59*DW +: DW]),
        .b_out_idx(index_out_2[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_30 (
        .a_in     (layer_out_1[60*DW +: DW]),
        .a_in_idx (index_out_1[60*IW +: IW]),
        .b_in     (layer_out_1[62*DW +: DW]),
        .b_in_idx (index_out_1[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[60*DW +: DW]),
        .a_out_idx(index_out_2[60*IW +: IW]),
        .b_out    (layer_out_2[62*DW +: DW]),
        .b_out_idx(index_out_2[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_2_31 (
        .a_in     (layer_out_1[61*DW +: DW]),
        .a_in_idx (index_out_1[61*IW +: IW]),
        .b_in     (layer_out_1[63*DW +: DW]),
        .b_in_idx (index_out_1[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_2[61*DW +: DW]),
        .a_out_idx(index_out_2[61*IW +: IW]),
        .b_out    (layer_out_2[63*DW +: DW]),
        .b_out_idx(index_out_2[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 3
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_0 (
        .a_in     (layer_out_2[0*DW +: DW]),
        .a_in_idx (index_out_2[0*IW +: IW]),
        .b_in     (layer_out_2[1*DW +: DW]),
        .b_in_idx (index_out_2[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[0*DW +: DW]),
        .a_out_idx(index_out_3[0*IW +: IW]),
        .b_out    (layer_out_3[1*DW +: DW]),
        .b_out_idx(index_out_3[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_1 (
        .a_in     (layer_out_2[2*DW +: DW]),
        .a_in_idx (index_out_2[2*IW +: IW]),
        .b_in     (layer_out_2[3*DW +: DW]),
        .b_in_idx (index_out_2[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[2*DW +: DW]),
        .a_out_idx(index_out_3[2*IW +: IW]),
        .b_out    (layer_out_3[3*DW +: DW]),
        .b_out_idx(index_out_3[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_2 (
        .a_in     (layer_out_2[4*DW +: DW]),
        .a_in_idx (index_out_2[4*IW +: IW]),
        .b_in     (layer_out_2[5*DW +: DW]),
        .b_in_idx (index_out_2[5*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[4*DW +: DW]),
        .a_out_idx(index_out_3[4*IW +: IW]),
        .b_out    (layer_out_3[5*DW +: DW]),
        .b_out_idx(index_out_3[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_3 (
        .a_in     (layer_out_2[6*DW +: DW]),
        .a_in_idx (index_out_2[6*IW +: IW]),
        .b_in     (layer_out_2[7*DW +: DW]),
        .b_in_idx (index_out_2[7*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[6*DW +: DW]),
        .a_out_idx(index_out_3[6*IW +: IW]),
        .b_out    (layer_out_3[7*DW +: DW]),
        .b_out_idx(index_out_3[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_4 (
        .a_in     (layer_out_2[8*DW +: DW]),
        .a_in_idx (index_out_2[8*IW +: IW]),
        .b_in     (layer_out_2[9*DW +: DW]),
        .b_in_idx (index_out_2[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[8*DW +: DW]),
        .a_out_idx(index_out_3[8*IW +: IW]),
        .b_out    (layer_out_3[9*DW +: DW]),
        .b_out_idx(index_out_3[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_5 (
        .a_in     (layer_out_2[10*DW +: DW]),
        .a_in_idx (index_out_2[10*IW +: IW]),
        .b_in     (layer_out_2[11*DW +: DW]),
        .b_in_idx (index_out_2[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[10*DW +: DW]),
        .a_out_idx(index_out_3[10*IW +: IW]),
        .b_out    (layer_out_3[11*DW +: DW]),
        .b_out_idx(index_out_3[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_6 (
        .a_in     (layer_out_2[12*DW +: DW]),
        .a_in_idx (index_out_2[12*IW +: IW]),
        .b_in     (layer_out_2[13*DW +: DW]),
        .b_in_idx (index_out_2[13*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[12*DW +: DW]),
        .a_out_idx(index_out_3[12*IW +: IW]),
        .b_out    (layer_out_3[13*DW +: DW]),
        .b_out_idx(index_out_3[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_7 (
        .a_in     (layer_out_2[14*DW +: DW]),
        .a_in_idx (index_out_2[14*IW +: IW]),
        .b_in     (layer_out_2[15*DW +: DW]),
        .b_in_idx (index_out_2[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[14*DW +: DW]),
        .a_out_idx(index_out_3[14*IW +: IW]),
        .b_out    (layer_out_3[15*DW +: DW]),
        .b_out_idx(index_out_3[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_8 (
        .a_in     (layer_out_2[16*DW +: DW]),
        .a_in_idx (index_out_2[16*IW +: IW]),
        .b_in     (layer_out_2[17*DW +: DW]),
        .b_in_idx (index_out_2[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[16*DW +: DW]),
        .a_out_idx(index_out_3[16*IW +: IW]),
        .b_out    (layer_out_3[17*DW +: DW]),
        .b_out_idx(index_out_3[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_9 (
        .a_in     (layer_out_2[18*DW +: DW]),
        .a_in_idx (index_out_2[18*IW +: IW]),
        .b_in     (layer_out_2[19*DW +: DW]),
        .b_in_idx (index_out_2[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[18*DW +: DW]),
        .a_out_idx(index_out_3[18*IW +: IW]),
        .b_out    (layer_out_3[19*DW +: DW]),
        .b_out_idx(index_out_3[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_10 (
        .a_in     (layer_out_2[20*DW +: DW]),
        .a_in_idx (index_out_2[20*IW +: IW]),
        .b_in     (layer_out_2[21*DW +: DW]),
        .b_in_idx (index_out_2[21*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[20*DW +: DW]),
        .a_out_idx(index_out_3[20*IW +: IW]),
        .b_out    (layer_out_3[21*DW +: DW]),
        .b_out_idx(index_out_3[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_11 (
        .a_in     (layer_out_2[22*DW +: DW]),
        .a_in_idx (index_out_2[22*IW +: IW]),
        .b_in     (layer_out_2[23*DW +: DW]),
        .b_in_idx (index_out_2[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[22*DW +: DW]),
        .a_out_idx(index_out_3[22*IW +: IW]),
        .b_out    (layer_out_3[23*DW +: DW]),
        .b_out_idx(index_out_3[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_12 (
        .a_in     (layer_out_2[24*DW +: DW]),
        .a_in_idx (index_out_2[24*IW +: IW]),
        .b_in     (layer_out_2[25*DW +: DW]),
        .b_in_idx (index_out_2[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[24*DW +: DW]),
        .a_out_idx(index_out_3[24*IW +: IW]),
        .b_out    (layer_out_3[25*DW +: DW]),
        .b_out_idx(index_out_3[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_13 (
        .a_in     (layer_out_2[26*DW +: DW]),
        .a_in_idx (index_out_2[26*IW +: IW]),
        .b_in     (layer_out_2[27*DW +: DW]),
        .b_in_idx (index_out_2[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[26*DW +: DW]),
        .a_out_idx(index_out_3[26*IW +: IW]),
        .b_out    (layer_out_3[27*DW +: DW]),
        .b_out_idx(index_out_3[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_14 (
        .a_in     (layer_out_2[28*DW +: DW]),
        .a_in_idx (index_out_2[28*IW +: IW]),
        .b_in     (layer_out_2[29*DW +: DW]),
        .b_in_idx (index_out_2[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[28*DW +: DW]),
        .a_out_idx(index_out_3[28*IW +: IW]),
        .b_out    (layer_out_3[29*DW +: DW]),
        .b_out_idx(index_out_3[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_15 (
        .a_in     (layer_out_2[30*DW +: DW]),
        .a_in_idx (index_out_2[30*IW +: IW]),
        .b_in     (layer_out_2[31*DW +: DW]),
        .b_in_idx (index_out_2[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[30*DW +: DW]),
        .a_out_idx(index_out_3[30*IW +: IW]),
        .b_out    (layer_out_3[31*DW +: DW]),
        .b_out_idx(index_out_3[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_16 (
        .a_in     (layer_out_2[32*DW +: DW]),
        .a_in_idx (index_out_2[32*IW +: IW]),
        .b_in     (layer_out_2[33*DW +: DW]),
        .b_in_idx (index_out_2[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[32*DW +: DW]),
        .a_out_idx(index_out_3[32*IW +: IW]),
        .b_out    (layer_out_3[33*DW +: DW]),
        .b_out_idx(index_out_3[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_17 (
        .a_in     (layer_out_2[34*DW +: DW]),
        .a_in_idx (index_out_2[34*IW +: IW]),
        .b_in     (layer_out_2[35*DW +: DW]),
        .b_in_idx (index_out_2[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[34*DW +: DW]),
        .a_out_idx(index_out_3[34*IW +: IW]),
        .b_out    (layer_out_3[35*DW +: DW]),
        .b_out_idx(index_out_3[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_18 (
        .a_in     (layer_out_2[36*DW +: DW]),
        .a_in_idx (index_out_2[36*IW +: IW]),
        .b_in     (layer_out_2[37*DW +: DW]),
        .b_in_idx (index_out_2[37*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[36*DW +: DW]),
        .a_out_idx(index_out_3[36*IW +: IW]),
        .b_out    (layer_out_3[37*DW +: DW]),
        .b_out_idx(index_out_3[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_19 (
        .a_in     (layer_out_2[38*DW +: DW]),
        .a_in_idx (index_out_2[38*IW +: IW]),
        .b_in     (layer_out_2[39*DW +: DW]),
        .b_in_idx (index_out_2[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[38*DW +: DW]),
        .a_out_idx(index_out_3[38*IW +: IW]),
        .b_out    (layer_out_3[39*DW +: DW]),
        .b_out_idx(index_out_3[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_20 (
        .a_in     (layer_out_2[40*DW +: DW]),
        .a_in_idx (index_out_2[40*IW +: IW]),
        .b_in     (layer_out_2[41*DW +: DW]),
        .b_in_idx (index_out_2[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[40*DW +: DW]),
        .a_out_idx(index_out_3[40*IW +: IW]),
        .b_out    (layer_out_3[41*DW +: DW]),
        .b_out_idx(index_out_3[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_21 (
        .a_in     (layer_out_2[42*DW +: DW]),
        .a_in_idx (index_out_2[42*IW +: IW]),
        .b_in     (layer_out_2[43*DW +: DW]),
        .b_in_idx (index_out_2[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[42*DW +: DW]),
        .a_out_idx(index_out_3[42*IW +: IW]),
        .b_out    (layer_out_3[43*DW +: DW]),
        .b_out_idx(index_out_3[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_22 (
        .a_in     (layer_out_2[44*DW +: DW]),
        .a_in_idx (index_out_2[44*IW +: IW]),
        .b_in     (layer_out_2[45*DW +: DW]),
        .b_in_idx (index_out_2[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[44*DW +: DW]),
        .a_out_idx(index_out_3[44*IW +: IW]),
        .b_out    (layer_out_3[45*DW +: DW]),
        .b_out_idx(index_out_3[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_23 (
        .a_in     (layer_out_2[46*DW +: DW]),
        .a_in_idx (index_out_2[46*IW +: IW]),
        .b_in     (layer_out_2[47*DW +: DW]),
        .b_in_idx (index_out_2[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[46*DW +: DW]),
        .a_out_idx(index_out_3[46*IW +: IW]),
        .b_out    (layer_out_3[47*DW +: DW]),
        .b_out_idx(index_out_3[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_24 (
        .a_in     (layer_out_2[48*DW +: DW]),
        .a_in_idx (index_out_2[48*IW +: IW]),
        .b_in     (layer_out_2[49*DW +: DW]),
        .b_in_idx (index_out_2[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[48*DW +: DW]),
        .a_out_idx(index_out_3[48*IW +: IW]),
        .b_out    (layer_out_3[49*DW +: DW]),
        .b_out_idx(index_out_3[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_25 (
        .a_in     (layer_out_2[50*DW +: DW]),
        .a_in_idx (index_out_2[50*IW +: IW]),
        .b_in     (layer_out_2[51*DW +: DW]),
        .b_in_idx (index_out_2[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[50*DW +: DW]),
        .a_out_idx(index_out_3[50*IW +: IW]),
        .b_out    (layer_out_3[51*DW +: DW]),
        .b_out_idx(index_out_3[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_26 (
        .a_in     (layer_out_2[52*DW +: DW]),
        .a_in_idx (index_out_2[52*IW +: IW]),
        .b_in     (layer_out_2[53*DW +: DW]),
        .b_in_idx (index_out_2[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[52*DW +: DW]),
        .a_out_idx(index_out_3[52*IW +: IW]),
        .b_out    (layer_out_3[53*DW +: DW]),
        .b_out_idx(index_out_3[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_27 (
        .a_in     (layer_out_2[54*DW +: DW]),
        .a_in_idx (index_out_2[54*IW +: IW]),
        .b_in     (layer_out_2[55*DW +: DW]),
        .b_in_idx (index_out_2[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[54*DW +: DW]),
        .a_out_idx(index_out_3[54*IW +: IW]),
        .b_out    (layer_out_3[55*DW +: DW]),
        .b_out_idx(index_out_3[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_28 (
        .a_in     (layer_out_2[56*DW +: DW]),
        .a_in_idx (index_out_2[56*IW +: IW]),
        .b_in     (layer_out_2[57*DW +: DW]),
        .b_in_idx (index_out_2[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[56*DW +: DW]),
        .a_out_idx(index_out_3[56*IW +: IW]),
        .b_out    (layer_out_3[57*DW +: DW]),
        .b_out_idx(index_out_3[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_29 (
        .a_in     (layer_out_2[58*DW +: DW]),
        .a_in_idx (index_out_2[58*IW +: IW]),
        .b_in     (layer_out_2[59*DW +: DW]),
        .b_in_idx (index_out_2[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_3[58*DW +: DW]),
        .a_out_idx(index_out_3[58*IW +: IW]),
        .b_out    (layer_out_3[59*DW +: DW]),
        .b_out_idx(index_out_3[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_30 (
        .a_in     (layer_out_2[60*DW +: DW]),
        .a_in_idx (index_out_2[60*IW +: IW]),
        .b_in     (layer_out_2[61*DW +: DW]),
        .b_in_idx (index_out_2[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[60*DW +: DW]),
        .a_out_idx(index_out_3[60*IW +: IW]),
        .b_out    (layer_out_3[61*DW +: DW]),
        .b_out_idx(index_out_3[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_3_31 (
        .a_in     (layer_out_2[62*DW +: DW]),
        .a_in_idx (index_out_2[62*IW +: IW]),
        .b_in     (layer_out_2[63*DW +: DW]),
        .b_in_idx (index_out_2[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_3[62*DW +: DW]),
        .a_out_idx(index_out_3[62*IW +: IW]),
        .b_out    (layer_out_3[63*DW +: DW]),
        .b_out_idx(index_out_3[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 4
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_0 (
        .a_in     (layer_out_3[0*DW +: DW]),
        .a_in_idx (index_out_3[0*IW +: IW]),
        .b_in     (layer_out_3[4*DW +: DW]),
        .b_in_idx (index_out_3[4*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[0*DW +: DW]),
        .a_out_idx(index_out_4[0*IW +: IW]),
        .b_out    (layer_out_4[4*DW +: DW]),
        .b_out_idx(index_out_4[4*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_1 (
        .a_in     (layer_out_3[1*DW +: DW]),
        .a_in_idx (index_out_3[1*IW +: IW]),
        .b_in     (layer_out_3[5*DW +: DW]),
        .b_in_idx (index_out_3[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[1*DW +: DW]),
        .a_out_idx(index_out_4[1*IW +: IW]),
        .b_out    (layer_out_4[5*DW +: DW]),
        .b_out_idx(index_out_4[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_2 (
        .a_in     (layer_out_3[2*DW +: DW]),
        .a_in_idx (index_out_3[2*IW +: IW]),
        .b_in     (layer_out_3[6*DW +: DW]),
        .b_in_idx (index_out_3[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[2*DW +: DW]),
        .a_out_idx(index_out_4[2*IW +: IW]),
        .b_out    (layer_out_4[6*DW +: DW]),
        .b_out_idx(index_out_4[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_3 (
        .a_in     (layer_out_3[3*DW +: DW]),
        .a_in_idx (index_out_3[3*IW +: IW]),
        .b_in     (layer_out_3[7*DW +: DW]),
        .b_in_idx (index_out_3[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[3*DW +: DW]),
        .a_out_idx(index_out_4[3*IW +: IW]),
        .b_out    (layer_out_4[7*DW +: DW]),
        .b_out_idx(index_out_4[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_4 (
        .a_in     (layer_out_3[8*DW +: DW]),
        .a_in_idx (index_out_3[8*IW +: IW]),
        .b_in     (layer_out_3[12*DW +: DW]),
        .b_in_idx (index_out_3[12*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[8*DW +: DW]),
        .a_out_idx(index_out_4[8*IW +: IW]),
        .b_out    (layer_out_4[12*DW +: DW]),
        .b_out_idx(index_out_4[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_5 (
        .a_in     (layer_out_3[9*DW +: DW]),
        .a_in_idx (index_out_3[9*IW +: IW]),
        .b_in     (layer_out_3[13*DW +: DW]),
        .b_in_idx (index_out_3[13*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[9*DW +: DW]),
        .a_out_idx(index_out_4[9*IW +: IW]),
        .b_out    (layer_out_4[13*DW +: DW]),
        .b_out_idx(index_out_4[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_6 (
        .a_in     (layer_out_3[10*DW +: DW]),
        .a_in_idx (index_out_3[10*IW +: IW]),
        .b_in     (layer_out_3[14*DW +: DW]),
        .b_in_idx (index_out_3[14*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[10*DW +: DW]),
        .a_out_idx(index_out_4[10*IW +: IW]),
        .b_out    (layer_out_4[14*DW +: DW]),
        .b_out_idx(index_out_4[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_7 (
        .a_in     (layer_out_3[11*DW +: DW]),
        .a_in_idx (index_out_3[11*IW +: IW]),
        .b_in     (layer_out_3[15*DW +: DW]),
        .b_in_idx (index_out_3[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[11*DW +: DW]),
        .a_out_idx(index_out_4[11*IW +: IW]),
        .b_out    (layer_out_4[15*DW +: DW]),
        .b_out_idx(index_out_4[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_8 (
        .a_in     (layer_out_3[16*DW +: DW]),
        .a_in_idx (index_out_3[16*IW +: IW]),
        .b_in     (layer_out_3[20*DW +: DW]),
        .b_in_idx (index_out_3[20*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[16*DW +: DW]),
        .a_out_idx(index_out_4[16*IW +: IW]),
        .b_out    (layer_out_4[20*DW +: DW]),
        .b_out_idx(index_out_4[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_9 (
        .a_in     (layer_out_3[17*DW +: DW]),
        .a_in_idx (index_out_3[17*IW +: IW]),
        .b_in     (layer_out_3[21*DW +: DW]),
        .b_in_idx (index_out_3[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[17*DW +: DW]),
        .a_out_idx(index_out_4[17*IW +: IW]),
        .b_out    (layer_out_4[21*DW +: DW]),
        .b_out_idx(index_out_4[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_10 (
        .a_in     (layer_out_3[18*DW +: DW]),
        .a_in_idx (index_out_3[18*IW +: IW]),
        .b_in     (layer_out_3[22*DW +: DW]),
        .b_in_idx (index_out_3[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[18*DW +: DW]),
        .a_out_idx(index_out_4[18*IW +: IW]),
        .b_out    (layer_out_4[22*DW +: DW]),
        .b_out_idx(index_out_4[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_11 (
        .a_in     (layer_out_3[19*DW +: DW]),
        .a_in_idx (index_out_3[19*IW +: IW]),
        .b_in     (layer_out_3[23*DW +: DW]),
        .b_in_idx (index_out_3[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[19*DW +: DW]),
        .a_out_idx(index_out_4[19*IW +: IW]),
        .b_out    (layer_out_4[23*DW +: DW]),
        .b_out_idx(index_out_4[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_12 (
        .a_in     (layer_out_3[24*DW +: DW]),
        .a_in_idx (index_out_3[24*IW +: IW]),
        .b_in     (layer_out_3[28*DW +: DW]),
        .b_in_idx (index_out_3[28*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[24*DW +: DW]),
        .a_out_idx(index_out_4[24*IW +: IW]),
        .b_out    (layer_out_4[28*DW +: DW]),
        .b_out_idx(index_out_4[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_13 (
        .a_in     (layer_out_3[25*DW +: DW]),
        .a_in_idx (index_out_3[25*IW +: IW]),
        .b_in     (layer_out_3[29*DW +: DW]),
        .b_in_idx (index_out_3[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[25*DW +: DW]),
        .a_out_idx(index_out_4[25*IW +: IW]),
        .b_out    (layer_out_4[29*DW +: DW]),
        .b_out_idx(index_out_4[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_14 (
        .a_in     (layer_out_3[26*DW +: DW]),
        .a_in_idx (index_out_3[26*IW +: IW]),
        .b_in     (layer_out_3[30*DW +: DW]),
        .b_in_idx (index_out_3[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[26*DW +: DW]),
        .a_out_idx(index_out_4[26*IW +: IW]),
        .b_out    (layer_out_4[30*DW +: DW]),
        .b_out_idx(index_out_4[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_15 (
        .a_in     (layer_out_3[27*DW +: DW]),
        .a_in_idx (index_out_3[27*IW +: IW]),
        .b_in     (layer_out_3[31*DW +: DW]),
        .b_in_idx (index_out_3[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[27*DW +: DW]),
        .a_out_idx(index_out_4[27*IW +: IW]),
        .b_out    (layer_out_4[31*DW +: DW]),
        .b_out_idx(index_out_4[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_16 (
        .a_in     (layer_out_3[32*DW +: DW]),
        .a_in_idx (index_out_3[32*IW +: IW]),
        .b_in     (layer_out_3[36*DW +: DW]),
        .b_in_idx (index_out_3[36*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[32*DW +: DW]),
        .a_out_idx(index_out_4[32*IW +: IW]),
        .b_out    (layer_out_4[36*DW +: DW]),
        .b_out_idx(index_out_4[36*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_17 (
        .a_in     (layer_out_3[33*DW +: DW]),
        .a_in_idx (index_out_3[33*IW +: IW]),
        .b_in     (layer_out_3[37*DW +: DW]),
        .b_in_idx (index_out_3[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[33*DW +: DW]),
        .a_out_idx(index_out_4[33*IW +: IW]),
        .b_out    (layer_out_4[37*DW +: DW]),
        .b_out_idx(index_out_4[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_18 (
        .a_in     (layer_out_3[34*DW +: DW]),
        .a_in_idx (index_out_3[34*IW +: IW]),
        .b_in     (layer_out_3[38*DW +: DW]),
        .b_in_idx (index_out_3[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[34*DW +: DW]),
        .a_out_idx(index_out_4[34*IW +: IW]),
        .b_out    (layer_out_4[38*DW +: DW]),
        .b_out_idx(index_out_4[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_19 (
        .a_in     (layer_out_3[35*DW +: DW]),
        .a_in_idx (index_out_3[35*IW +: IW]),
        .b_in     (layer_out_3[39*DW +: DW]),
        .b_in_idx (index_out_3[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[35*DW +: DW]),
        .a_out_idx(index_out_4[35*IW +: IW]),
        .b_out    (layer_out_4[39*DW +: DW]),
        .b_out_idx(index_out_4[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_20 (
        .a_in     (layer_out_3[40*DW +: DW]),
        .a_in_idx (index_out_3[40*IW +: IW]),
        .b_in     (layer_out_3[44*DW +: DW]),
        .b_in_idx (index_out_3[44*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[40*DW +: DW]),
        .a_out_idx(index_out_4[40*IW +: IW]),
        .b_out    (layer_out_4[44*DW +: DW]),
        .b_out_idx(index_out_4[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_21 (
        .a_in     (layer_out_3[41*DW +: DW]),
        .a_in_idx (index_out_3[41*IW +: IW]),
        .b_in     (layer_out_3[45*DW +: DW]),
        .b_in_idx (index_out_3[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[41*DW +: DW]),
        .a_out_idx(index_out_4[41*IW +: IW]),
        .b_out    (layer_out_4[45*DW +: DW]),
        .b_out_idx(index_out_4[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_22 (
        .a_in     (layer_out_3[42*DW +: DW]),
        .a_in_idx (index_out_3[42*IW +: IW]),
        .b_in     (layer_out_3[46*DW +: DW]),
        .b_in_idx (index_out_3[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[42*DW +: DW]),
        .a_out_idx(index_out_4[42*IW +: IW]),
        .b_out    (layer_out_4[46*DW +: DW]),
        .b_out_idx(index_out_4[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_23 (
        .a_in     (layer_out_3[43*DW +: DW]),
        .a_in_idx (index_out_3[43*IW +: IW]),
        .b_in     (layer_out_3[47*DW +: DW]),
        .b_in_idx (index_out_3[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[43*DW +: DW]),
        .a_out_idx(index_out_4[43*IW +: IW]),
        .b_out    (layer_out_4[47*DW +: DW]),
        .b_out_idx(index_out_4[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_24 (
        .a_in     (layer_out_3[48*DW +: DW]),
        .a_in_idx (index_out_3[48*IW +: IW]),
        .b_in     (layer_out_3[52*DW +: DW]),
        .b_in_idx (index_out_3[52*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[48*DW +: DW]),
        .a_out_idx(index_out_4[48*IW +: IW]),
        .b_out    (layer_out_4[52*DW +: DW]),
        .b_out_idx(index_out_4[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_25 (
        .a_in     (layer_out_3[49*DW +: DW]),
        .a_in_idx (index_out_3[49*IW +: IW]),
        .b_in     (layer_out_3[53*DW +: DW]),
        .b_in_idx (index_out_3[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[49*DW +: DW]),
        .a_out_idx(index_out_4[49*IW +: IW]),
        .b_out    (layer_out_4[53*DW +: DW]),
        .b_out_idx(index_out_4[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_26 (
        .a_in     (layer_out_3[50*DW +: DW]),
        .a_in_idx (index_out_3[50*IW +: IW]),
        .b_in     (layer_out_3[54*DW +: DW]),
        .b_in_idx (index_out_3[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[50*DW +: DW]),
        .a_out_idx(index_out_4[50*IW +: IW]),
        .b_out    (layer_out_4[54*DW +: DW]),
        .b_out_idx(index_out_4[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_27 (
        .a_in     (layer_out_3[51*DW +: DW]),
        .a_in_idx (index_out_3[51*IW +: IW]),
        .b_in     (layer_out_3[55*DW +: DW]),
        .b_in_idx (index_out_3[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_4[51*DW +: DW]),
        .a_out_idx(index_out_4[51*IW +: IW]),
        .b_out    (layer_out_4[55*DW +: DW]),
        .b_out_idx(index_out_4[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_28 (
        .a_in     (layer_out_3[56*DW +: DW]),
        .a_in_idx (index_out_3[56*IW +: IW]),
        .b_in     (layer_out_3[60*DW +: DW]),
        .b_in_idx (index_out_3[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[56*DW +: DW]),
        .a_out_idx(index_out_4[56*IW +: IW]),
        .b_out    (layer_out_4[60*DW +: DW]),
        .b_out_idx(index_out_4[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_29 (
        .a_in     (layer_out_3[57*DW +: DW]),
        .a_in_idx (index_out_3[57*IW +: IW]),
        .b_in     (layer_out_3[61*DW +: DW]),
        .b_in_idx (index_out_3[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[57*DW +: DW]),
        .a_out_idx(index_out_4[57*IW +: IW]),
        .b_out    (layer_out_4[61*DW +: DW]),
        .b_out_idx(index_out_4[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_30 (
        .a_in     (layer_out_3[58*DW +: DW]),
        .a_in_idx (index_out_3[58*IW +: IW]),
        .b_in     (layer_out_3[62*DW +: DW]),
        .b_in_idx (index_out_3[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[58*DW +: DW]),
        .a_out_idx(index_out_4[58*IW +: IW]),
        .b_out    (layer_out_4[62*DW +: DW]),
        .b_out_idx(index_out_4[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_4_31 (
        .a_in     (layer_out_3[59*DW +: DW]),
        .a_in_idx (index_out_3[59*IW +: IW]),
        .b_in     (layer_out_3[63*DW +: DW]),
        .b_in_idx (index_out_3[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_4[59*DW +: DW]),
        .a_out_idx(index_out_4[59*IW +: IW]),
        .b_out    (layer_out_4[63*DW +: DW]),
        .b_out_idx(index_out_4[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 5
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_0 (
        .a_in     (layer_out_4[0*DW +: DW]),
        .a_in_idx (index_out_4[0*IW +: IW]),
        .b_in     (layer_out_4[2*DW +: DW]),
        .b_in_idx (index_out_4[2*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[0*DW +: DW]),
        .a_out_idx(index_out_5[0*IW +: IW]),
        .b_out    (layer_out_5[2*DW +: DW]),
        .b_out_idx(index_out_5[2*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_1 (
        .a_in     (layer_out_4[1*DW +: DW]),
        .a_in_idx (index_out_4[1*IW +: IW]),
        .b_in     (layer_out_4[3*DW +: DW]),
        .b_in_idx (index_out_4[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[1*DW +: DW]),
        .a_out_idx(index_out_5[1*IW +: IW]),
        .b_out    (layer_out_5[3*DW +: DW]),
        .b_out_idx(index_out_5[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_2 (
        .a_in     (layer_out_4[4*DW +: DW]),
        .a_in_idx (index_out_4[4*IW +: IW]),
        .b_in     (layer_out_4[6*DW +: DW]),
        .b_in_idx (index_out_4[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[4*DW +: DW]),
        .a_out_idx(index_out_5[4*IW +: IW]),
        .b_out    (layer_out_5[6*DW +: DW]),
        .b_out_idx(index_out_5[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_3 (
        .a_in     (layer_out_4[5*DW +: DW]),
        .a_in_idx (index_out_4[5*IW +: IW]),
        .b_in     (layer_out_4[7*DW +: DW]),
        .b_in_idx (index_out_4[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[5*DW +: DW]),
        .a_out_idx(index_out_5[5*IW +: IW]),
        .b_out    (layer_out_5[7*DW +: DW]),
        .b_out_idx(index_out_5[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_4 (
        .a_in     (layer_out_4[8*DW +: DW]),
        .a_in_idx (index_out_4[8*IW +: IW]),
        .b_in     (layer_out_4[10*DW +: DW]),
        .b_in_idx (index_out_4[10*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[8*DW +: DW]),
        .a_out_idx(index_out_5[8*IW +: IW]),
        .b_out    (layer_out_5[10*DW +: DW]),
        .b_out_idx(index_out_5[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_5 (
        .a_in     (layer_out_4[9*DW +: DW]),
        .a_in_idx (index_out_4[9*IW +: IW]),
        .b_in     (layer_out_4[11*DW +: DW]),
        .b_in_idx (index_out_4[11*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[9*DW +: DW]),
        .a_out_idx(index_out_5[9*IW +: IW]),
        .b_out    (layer_out_5[11*DW +: DW]),
        .b_out_idx(index_out_5[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_6 (
        .a_in     (layer_out_4[12*DW +: DW]),
        .a_in_idx (index_out_4[12*IW +: IW]),
        .b_in     (layer_out_4[14*DW +: DW]),
        .b_in_idx (index_out_4[14*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[12*DW +: DW]),
        .a_out_idx(index_out_5[12*IW +: IW]),
        .b_out    (layer_out_5[14*DW +: DW]),
        .b_out_idx(index_out_5[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_7 (
        .a_in     (layer_out_4[13*DW +: DW]),
        .a_in_idx (index_out_4[13*IW +: IW]),
        .b_in     (layer_out_4[15*DW +: DW]),
        .b_in_idx (index_out_4[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[13*DW +: DW]),
        .a_out_idx(index_out_5[13*IW +: IW]),
        .b_out    (layer_out_5[15*DW +: DW]),
        .b_out_idx(index_out_5[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_8 (
        .a_in     (layer_out_4[16*DW +: DW]),
        .a_in_idx (index_out_4[16*IW +: IW]),
        .b_in     (layer_out_4[18*DW +: DW]),
        .b_in_idx (index_out_4[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[16*DW +: DW]),
        .a_out_idx(index_out_5[16*IW +: IW]),
        .b_out    (layer_out_5[18*DW +: DW]),
        .b_out_idx(index_out_5[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_9 (
        .a_in     (layer_out_4[17*DW +: DW]),
        .a_in_idx (index_out_4[17*IW +: IW]),
        .b_in     (layer_out_4[19*DW +: DW]),
        .b_in_idx (index_out_4[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[17*DW +: DW]),
        .a_out_idx(index_out_5[17*IW +: IW]),
        .b_out    (layer_out_5[19*DW +: DW]),
        .b_out_idx(index_out_5[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_10 (
        .a_in     (layer_out_4[20*DW +: DW]),
        .a_in_idx (index_out_4[20*IW +: IW]),
        .b_in     (layer_out_4[22*DW +: DW]),
        .b_in_idx (index_out_4[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[20*DW +: DW]),
        .a_out_idx(index_out_5[20*IW +: IW]),
        .b_out    (layer_out_5[22*DW +: DW]),
        .b_out_idx(index_out_5[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_11 (
        .a_in     (layer_out_4[21*DW +: DW]),
        .a_in_idx (index_out_4[21*IW +: IW]),
        .b_in     (layer_out_4[23*DW +: DW]),
        .b_in_idx (index_out_4[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[21*DW +: DW]),
        .a_out_idx(index_out_5[21*IW +: IW]),
        .b_out    (layer_out_5[23*DW +: DW]),
        .b_out_idx(index_out_5[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_12 (
        .a_in     (layer_out_4[24*DW +: DW]),
        .a_in_idx (index_out_4[24*IW +: IW]),
        .b_in     (layer_out_4[26*DW +: DW]),
        .b_in_idx (index_out_4[26*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[24*DW +: DW]),
        .a_out_idx(index_out_5[24*IW +: IW]),
        .b_out    (layer_out_5[26*DW +: DW]),
        .b_out_idx(index_out_5[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_13 (
        .a_in     (layer_out_4[25*DW +: DW]),
        .a_in_idx (index_out_4[25*IW +: IW]),
        .b_in     (layer_out_4[27*DW +: DW]),
        .b_in_idx (index_out_4[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[25*DW +: DW]),
        .a_out_idx(index_out_5[25*IW +: IW]),
        .b_out    (layer_out_5[27*DW +: DW]),
        .b_out_idx(index_out_5[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_14 (
        .a_in     (layer_out_4[28*DW +: DW]),
        .a_in_idx (index_out_4[28*IW +: IW]),
        .b_in     (layer_out_4[30*DW +: DW]),
        .b_in_idx (index_out_4[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[28*DW +: DW]),
        .a_out_idx(index_out_5[28*IW +: IW]),
        .b_out    (layer_out_5[30*DW +: DW]),
        .b_out_idx(index_out_5[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_15 (
        .a_in     (layer_out_4[29*DW +: DW]),
        .a_in_idx (index_out_4[29*IW +: IW]),
        .b_in     (layer_out_4[31*DW +: DW]),
        .b_in_idx (index_out_4[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[29*DW +: DW]),
        .a_out_idx(index_out_5[29*IW +: IW]),
        .b_out    (layer_out_5[31*DW +: DW]),
        .b_out_idx(index_out_5[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_16 (
        .a_in     (layer_out_4[32*DW +: DW]),
        .a_in_idx (index_out_4[32*IW +: IW]),
        .b_in     (layer_out_4[34*DW +: DW]),
        .b_in_idx (index_out_4[34*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[32*DW +: DW]),
        .a_out_idx(index_out_5[32*IW +: IW]),
        .b_out    (layer_out_5[34*DW +: DW]),
        .b_out_idx(index_out_5[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_17 (
        .a_in     (layer_out_4[33*DW +: DW]),
        .a_in_idx (index_out_4[33*IW +: IW]),
        .b_in     (layer_out_4[35*DW +: DW]),
        .b_in_idx (index_out_4[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[33*DW +: DW]),
        .a_out_idx(index_out_5[33*IW +: IW]),
        .b_out    (layer_out_5[35*DW +: DW]),
        .b_out_idx(index_out_5[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_18 (
        .a_in     (layer_out_4[36*DW +: DW]),
        .a_in_idx (index_out_4[36*IW +: IW]),
        .b_in     (layer_out_4[38*DW +: DW]),
        .b_in_idx (index_out_4[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[36*DW +: DW]),
        .a_out_idx(index_out_5[36*IW +: IW]),
        .b_out    (layer_out_5[38*DW +: DW]),
        .b_out_idx(index_out_5[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_19 (
        .a_in     (layer_out_4[37*DW +: DW]),
        .a_in_idx (index_out_4[37*IW +: IW]),
        .b_in     (layer_out_4[39*DW +: DW]),
        .b_in_idx (index_out_4[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[37*DW +: DW]),
        .a_out_idx(index_out_5[37*IW +: IW]),
        .b_out    (layer_out_5[39*DW +: DW]),
        .b_out_idx(index_out_5[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_20 (
        .a_in     (layer_out_4[40*DW +: DW]),
        .a_in_idx (index_out_4[40*IW +: IW]),
        .b_in     (layer_out_4[42*DW +: DW]),
        .b_in_idx (index_out_4[42*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[40*DW +: DW]),
        .a_out_idx(index_out_5[40*IW +: IW]),
        .b_out    (layer_out_5[42*DW +: DW]),
        .b_out_idx(index_out_5[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_21 (
        .a_in     (layer_out_4[41*DW +: DW]),
        .a_in_idx (index_out_4[41*IW +: IW]),
        .b_in     (layer_out_4[43*DW +: DW]),
        .b_in_idx (index_out_4[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[41*DW +: DW]),
        .a_out_idx(index_out_5[41*IW +: IW]),
        .b_out    (layer_out_5[43*DW +: DW]),
        .b_out_idx(index_out_5[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_22 (
        .a_in     (layer_out_4[44*DW +: DW]),
        .a_in_idx (index_out_4[44*IW +: IW]),
        .b_in     (layer_out_4[46*DW +: DW]),
        .b_in_idx (index_out_4[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[44*DW +: DW]),
        .a_out_idx(index_out_5[44*IW +: IW]),
        .b_out    (layer_out_5[46*DW +: DW]),
        .b_out_idx(index_out_5[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_23 (
        .a_in     (layer_out_4[45*DW +: DW]),
        .a_in_idx (index_out_4[45*IW +: IW]),
        .b_in     (layer_out_4[47*DW +: DW]),
        .b_in_idx (index_out_4[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[45*DW +: DW]),
        .a_out_idx(index_out_5[45*IW +: IW]),
        .b_out    (layer_out_5[47*DW +: DW]),
        .b_out_idx(index_out_5[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_24 (
        .a_in     (layer_out_4[48*DW +: DW]),
        .a_in_idx (index_out_4[48*IW +: IW]),
        .b_in     (layer_out_4[50*DW +: DW]),
        .b_in_idx (index_out_4[50*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[48*DW +: DW]),
        .a_out_idx(index_out_5[48*IW +: IW]),
        .b_out    (layer_out_5[50*DW +: DW]),
        .b_out_idx(index_out_5[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_25 (
        .a_in     (layer_out_4[49*DW +: DW]),
        .a_in_idx (index_out_4[49*IW +: IW]),
        .b_in     (layer_out_4[51*DW +: DW]),
        .b_in_idx (index_out_4[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[49*DW +: DW]),
        .a_out_idx(index_out_5[49*IW +: IW]),
        .b_out    (layer_out_5[51*DW +: DW]),
        .b_out_idx(index_out_5[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_26 (
        .a_in     (layer_out_4[52*DW +: DW]),
        .a_in_idx (index_out_4[52*IW +: IW]),
        .b_in     (layer_out_4[54*DW +: DW]),
        .b_in_idx (index_out_4[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[52*DW +: DW]),
        .a_out_idx(index_out_5[52*IW +: IW]),
        .b_out    (layer_out_5[54*DW +: DW]),
        .b_out_idx(index_out_5[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_27 (
        .a_in     (layer_out_4[53*DW +: DW]),
        .a_in_idx (index_out_4[53*IW +: IW]),
        .b_in     (layer_out_4[55*DW +: DW]),
        .b_in_idx (index_out_4[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_5[53*DW +: DW]),
        .a_out_idx(index_out_5[53*IW +: IW]),
        .b_out    (layer_out_5[55*DW +: DW]),
        .b_out_idx(index_out_5[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_28 (
        .a_in     (layer_out_4[56*DW +: DW]),
        .a_in_idx (index_out_4[56*IW +: IW]),
        .b_in     (layer_out_4[58*DW +: DW]),
        .b_in_idx (index_out_4[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[56*DW +: DW]),
        .a_out_idx(index_out_5[56*IW +: IW]),
        .b_out    (layer_out_5[58*DW +: DW]),
        .b_out_idx(index_out_5[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_29 (
        .a_in     (layer_out_4[57*DW +: DW]),
        .a_in_idx (index_out_4[57*IW +: IW]),
        .b_in     (layer_out_4[59*DW +: DW]),
        .b_in_idx (index_out_4[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[57*DW +: DW]),
        .a_out_idx(index_out_5[57*IW +: IW]),
        .b_out    (layer_out_5[59*DW +: DW]),
        .b_out_idx(index_out_5[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_30 (
        .a_in     (layer_out_4[60*DW +: DW]),
        .a_in_idx (index_out_4[60*IW +: IW]),
        .b_in     (layer_out_4[62*DW +: DW]),
        .b_in_idx (index_out_4[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[60*DW +: DW]),
        .a_out_idx(index_out_5[60*IW +: IW]),
        .b_out    (layer_out_5[62*DW +: DW]),
        .b_out_idx(index_out_5[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_5_31 (
        .a_in     (layer_out_4[61*DW +: DW]),
        .a_in_idx (index_out_4[61*IW +: IW]),
        .b_in     (layer_out_4[63*DW +: DW]),
        .b_in_idx (index_out_4[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_5[61*DW +: DW]),
        .a_out_idx(index_out_5[61*IW +: IW]),
        .b_out    (layer_out_5[63*DW +: DW]),
        .b_out_idx(index_out_5[63*IW +: IW])
    );

    assign data_out  = layer_out_5;
    assign index_out = index_out_5;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_1_pipe_5
// =============================================================================
module Bitonic_Sortor_Part_1_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [64*DW-1:0] data_in,
    input  wire [64*IW-1:0] index_in,
    output wire [64*DW-1:0] data_out,
    output wire [64*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_6;
    wire [64*DW-1:0] layer_out_7;
    wire [64*DW-1:0] layer_out_8;
    wire [64*DW-1:0] layer_out_9;

    wire [64*IW-1:0] index_out_6;
    wire [64*IW-1:0] index_out_7;
    wire [64*IW-1:0] index_out_8;
    wire [64*IW-1:0] index_out_9;

    // -------------------------------------------------------------------------
    // Comparator instances
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Layer 6
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_0 (
        .a_in     (data_in[0*DW +: DW]),
        .a_in_idx (index_in[0*IW +: IW]),
        .b_in     (data_in[1*DW +: DW]),
        .b_in_idx (index_in[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[0*DW +: DW]),
        .a_out_idx(index_out_6[0*IW +: IW]),
        .b_out    (layer_out_6[1*DW +: DW]),
        .b_out_idx(index_out_6[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_1 (
        .a_in     (data_in[2*DW +: DW]),
        .a_in_idx (index_in[2*IW +: IW]),
        .b_in     (data_in[3*DW +: DW]),
        .b_in_idx (index_in[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[2*DW +: DW]),
        .a_out_idx(index_out_6[2*IW +: IW]),
        .b_out    (layer_out_6[3*DW +: DW]),
        .b_out_idx(index_out_6[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_2 (
        .a_in     (data_in[4*DW +: DW]),
        .a_in_idx (index_in[4*IW +: IW]),
        .b_in     (data_in[5*DW +: DW]),
        .b_in_idx (index_in[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[4*DW +: DW]),
        .a_out_idx(index_out_6[4*IW +: IW]),
        .b_out    (layer_out_6[5*DW +: DW]),
        .b_out_idx(index_out_6[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_3 (
        .a_in     (data_in[6*DW +: DW]),
        .a_in_idx (index_in[6*IW +: IW]),
        .b_in     (data_in[7*DW +: DW]),
        .b_in_idx (index_in[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[6*DW +: DW]),
        .a_out_idx(index_out_6[6*IW +: IW]),
        .b_out    (layer_out_6[7*DW +: DW]),
        .b_out_idx(index_out_6[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_4 (
        .a_in     (data_in[8*DW +: DW]),
        .a_in_idx (index_in[8*IW +: IW]),
        .b_in     (data_in[9*DW +: DW]),
        .b_in_idx (index_in[9*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[8*DW +: DW]),
        .a_out_idx(index_out_6[8*IW +: IW]),
        .b_out    (layer_out_6[9*DW +: DW]),
        .b_out_idx(index_out_6[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_5 (
        .a_in     (data_in[10*DW +: DW]),
        .a_in_idx (index_in[10*IW +: IW]),
        .b_in     (data_in[11*DW +: DW]),
        .b_in_idx (index_in[11*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[10*DW +: DW]),
        .a_out_idx(index_out_6[10*IW +: IW]),
        .b_out    (layer_out_6[11*DW +: DW]),
        .b_out_idx(index_out_6[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_6 (
        .a_in     (data_in[12*DW +: DW]),
        .a_in_idx (index_in[12*IW +: IW]),
        .b_in     (data_in[13*DW +: DW]),
        .b_in_idx (index_in[13*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[12*DW +: DW]),
        .a_out_idx(index_out_6[12*IW +: IW]),
        .b_out    (layer_out_6[13*DW +: DW]),
        .b_out_idx(index_out_6[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_7 (
        .a_in     (data_in[14*DW +: DW]),
        .a_in_idx (index_in[14*IW +: IW]),
        .b_in     (data_in[15*DW +: DW]),
        .b_in_idx (index_in[15*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[14*DW +: DW]),
        .a_out_idx(index_out_6[14*IW +: IW]),
        .b_out    (layer_out_6[15*DW +: DW]),
        .b_out_idx(index_out_6[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_8 (
        .a_in     (data_in[16*DW +: DW]),
        .a_in_idx (index_in[16*IW +: IW]),
        .b_in     (data_in[17*DW +: DW]),
        .b_in_idx (index_in[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[16*DW +: DW]),
        .a_out_idx(index_out_6[16*IW +: IW]),
        .b_out    (layer_out_6[17*DW +: DW]),
        .b_out_idx(index_out_6[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_9 (
        .a_in     (data_in[18*DW +: DW]),
        .a_in_idx (index_in[18*IW +: IW]),
        .b_in     (data_in[19*DW +: DW]),
        .b_in_idx (index_in[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[18*DW +: DW]),
        .a_out_idx(index_out_6[18*IW +: IW]),
        .b_out    (layer_out_6[19*DW +: DW]),
        .b_out_idx(index_out_6[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_10 (
        .a_in     (data_in[20*DW +: DW]),
        .a_in_idx (index_in[20*IW +: IW]),
        .b_in     (data_in[21*DW +: DW]),
        .b_in_idx (index_in[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[20*DW +: DW]),
        .a_out_idx(index_out_6[20*IW +: IW]),
        .b_out    (layer_out_6[21*DW +: DW]),
        .b_out_idx(index_out_6[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_11 (
        .a_in     (data_in[22*DW +: DW]),
        .a_in_idx (index_in[22*IW +: IW]),
        .b_in     (data_in[23*DW +: DW]),
        .b_in_idx (index_in[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[22*DW +: DW]),
        .a_out_idx(index_out_6[22*IW +: IW]),
        .b_out    (layer_out_6[23*DW +: DW]),
        .b_out_idx(index_out_6[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_12 (
        .a_in     (data_in[24*DW +: DW]),
        .a_in_idx (index_in[24*IW +: IW]),
        .b_in     (data_in[25*DW +: DW]),
        .b_in_idx (index_in[25*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[24*DW +: DW]),
        .a_out_idx(index_out_6[24*IW +: IW]),
        .b_out    (layer_out_6[25*DW +: DW]),
        .b_out_idx(index_out_6[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_13 (
        .a_in     (data_in[26*DW +: DW]),
        .a_in_idx (index_in[26*IW +: IW]),
        .b_in     (data_in[27*DW +: DW]),
        .b_in_idx (index_in[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[26*DW +: DW]),
        .a_out_idx(index_out_6[26*IW +: IW]),
        .b_out    (layer_out_6[27*DW +: DW]),
        .b_out_idx(index_out_6[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_14 (
        .a_in     (data_in[28*DW +: DW]),
        .a_in_idx (index_in[28*IW +: IW]),
        .b_in     (data_in[29*DW +: DW]),
        .b_in_idx (index_in[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[28*DW +: DW]),
        .a_out_idx(index_out_6[28*IW +: IW]),
        .b_out    (layer_out_6[29*DW +: DW]),
        .b_out_idx(index_out_6[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_15 (
        .a_in     (data_in[30*DW +: DW]),
        .a_in_idx (index_in[30*IW +: IW]),
        .b_in     (data_in[31*DW +: DW]),
        .b_in_idx (index_in[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[30*DW +: DW]),
        .a_out_idx(index_out_6[30*IW +: IW]),
        .b_out    (layer_out_6[31*DW +: DW]),
        .b_out_idx(index_out_6[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_16 (
        .a_in     (data_in[32*DW +: DW]),
        .a_in_idx (index_in[32*IW +: IW]),
        .b_in     (data_in[33*DW +: DW]),
        .b_in_idx (index_in[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[32*DW +: DW]),
        .a_out_idx(index_out_6[32*IW +: IW]),
        .b_out    (layer_out_6[33*DW +: DW]),
        .b_out_idx(index_out_6[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_17 (
        .a_in     (data_in[34*DW +: DW]),
        .a_in_idx (index_in[34*IW +: IW]),
        .b_in     (data_in[35*DW +: DW]),
        .b_in_idx (index_in[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[34*DW +: DW]),
        .a_out_idx(index_out_6[34*IW +: IW]),
        .b_out    (layer_out_6[35*DW +: DW]),
        .b_out_idx(index_out_6[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_18 (
        .a_in     (data_in[36*DW +: DW]),
        .a_in_idx (index_in[36*IW +: IW]),
        .b_in     (data_in[37*DW +: DW]),
        .b_in_idx (index_in[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[36*DW +: DW]),
        .a_out_idx(index_out_6[36*IW +: IW]),
        .b_out    (layer_out_6[37*DW +: DW]),
        .b_out_idx(index_out_6[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_19 (
        .a_in     (data_in[38*DW +: DW]),
        .a_in_idx (index_in[38*IW +: IW]),
        .b_in     (data_in[39*DW +: DW]),
        .b_in_idx (index_in[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[38*DW +: DW]),
        .a_out_idx(index_out_6[38*IW +: IW]),
        .b_out    (layer_out_6[39*DW +: DW]),
        .b_out_idx(index_out_6[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_20 (
        .a_in     (data_in[40*DW +: DW]),
        .a_in_idx (index_in[40*IW +: IW]),
        .b_in     (data_in[41*DW +: DW]),
        .b_in_idx (index_in[41*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[40*DW +: DW]),
        .a_out_idx(index_out_6[40*IW +: IW]),
        .b_out    (layer_out_6[41*DW +: DW]),
        .b_out_idx(index_out_6[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_21 (
        .a_in     (data_in[42*DW +: DW]),
        .a_in_idx (index_in[42*IW +: IW]),
        .b_in     (data_in[43*DW +: DW]),
        .b_in_idx (index_in[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[42*DW +: DW]),
        .a_out_idx(index_out_6[42*IW +: IW]),
        .b_out    (layer_out_6[43*DW +: DW]),
        .b_out_idx(index_out_6[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_22 (
        .a_in     (data_in[44*DW +: DW]),
        .a_in_idx (index_in[44*IW +: IW]),
        .b_in     (data_in[45*DW +: DW]),
        .b_in_idx (index_in[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[44*DW +: DW]),
        .a_out_idx(index_out_6[44*IW +: IW]),
        .b_out    (layer_out_6[45*DW +: DW]),
        .b_out_idx(index_out_6[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_23 (
        .a_in     (data_in[46*DW +: DW]),
        .a_in_idx (index_in[46*IW +: IW]),
        .b_in     (data_in[47*DW +: DW]),
        .b_in_idx (index_in[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[46*DW +: DW]),
        .a_out_idx(index_out_6[46*IW +: IW]),
        .b_out    (layer_out_6[47*DW +: DW]),
        .b_out_idx(index_out_6[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_24 (
        .a_in     (data_in[48*DW +: DW]),
        .a_in_idx (index_in[48*IW +: IW]),
        .b_in     (data_in[49*DW +: DW]),
        .b_in_idx (index_in[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[48*DW +: DW]),
        .a_out_idx(index_out_6[48*IW +: IW]),
        .b_out    (layer_out_6[49*DW +: DW]),
        .b_out_idx(index_out_6[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_25 (
        .a_in     (data_in[50*DW +: DW]),
        .a_in_idx (index_in[50*IW +: IW]),
        .b_in     (data_in[51*DW +: DW]),
        .b_in_idx (index_in[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[50*DW +: DW]),
        .a_out_idx(index_out_6[50*IW +: IW]),
        .b_out    (layer_out_6[51*DW +: DW]),
        .b_out_idx(index_out_6[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_26 (
        .a_in     (data_in[52*DW +: DW]),
        .a_in_idx (index_in[52*IW +: IW]),
        .b_in     (data_in[53*DW +: DW]),
        .b_in_idx (index_in[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[52*DW +: DW]),
        .a_out_idx(index_out_6[52*IW +: IW]),
        .b_out    (layer_out_6[53*DW +: DW]),
        .b_out_idx(index_out_6[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_27 (
        .a_in     (data_in[54*DW +: DW]),
        .a_in_idx (index_in[54*IW +: IW]),
        .b_in     (data_in[55*DW +: DW]),
        .b_in_idx (index_in[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_6[54*DW +: DW]),
        .a_out_idx(index_out_6[54*IW +: IW]),
        .b_out    (layer_out_6[55*DW +: DW]),
        .b_out_idx(index_out_6[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_28 (
        .a_in     (data_in[56*DW +: DW]),
        .a_in_idx (index_in[56*IW +: IW]),
        .b_in     (data_in[57*DW +: DW]),
        .b_in_idx (index_in[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[56*DW +: DW]),
        .a_out_idx(index_out_6[56*IW +: IW]),
        .b_out    (layer_out_6[57*DW +: DW]),
        .b_out_idx(index_out_6[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_29 (
        .a_in     (data_in[58*DW +: DW]),
        .a_in_idx (index_in[58*IW +: IW]),
        .b_in     (data_in[59*DW +: DW]),
        .b_in_idx (index_in[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[58*DW +: DW]),
        .a_out_idx(index_out_6[58*IW +: IW]),
        .b_out    (layer_out_6[59*DW +: DW]),
        .b_out_idx(index_out_6[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_30 (
        .a_in     (data_in[60*DW +: DW]),
        .a_in_idx (index_in[60*IW +: IW]),
        .b_in     (data_in[61*DW +: DW]),
        .b_in_idx (index_in[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[60*DW +: DW]),
        .a_out_idx(index_out_6[60*IW +: IW]),
        .b_out    (layer_out_6[61*DW +: DW]),
        .b_out_idx(index_out_6[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_6_31 (
        .a_in     (data_in[62*DW +: DW]),
        .a_in_idx (index_in[62*IW +: IW]),
        .b_in     (data_in[63*DW +: DW]),
        .b_in_idx (index_in[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_6[62*DW +: DW]),
        .a_out_idx(index_out_6[62*IW +: IW]),
        .b_out    (layer_out_6[63*DW +: DW]),
        .b_out_idx(index_out_6[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 7
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_0 (
        .a_in     (layer_out_6[0*DW +: DW]),
        .a_in_idx (index_out_6[0*IW +: IW]),
        .b_in     (layer_out_6[8*DW +: DW]),
        .b_in_idx (index_out_6[8*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[0*DW +: DW]),
        .a_out_idx(index_out_7[0*IW +: IW]),
        .b_out    (layer_out_7[8*DW +: DW]),
        .b_out_idx(index_out_7[8*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_1 (
        .a_in     (layer_out_6[1*DW +: DW]),
        .a_in_idx (index_out_6[1*IW +: IW]),
        .b_in     (layer_out_6[9*DW +: DW]),
        .b_in_idx (index_out_6[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[1*DW +: DW]),
        .a_out_idx(index_out_7[1*IW +: IW]),
        .b_out    (layer_out_7[9*DW +: DW]),
        .b_out_idx(index_out_7[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_2 (
        .a_in     (layer_out_6[2*DW +: DW]),
        .a_in_idx (index_out_6[2*IW +: IW]),
        .b_in     (layer_out_6[10*DW +: DW]),
        .b_in_idx (index_out_6[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[2*DW +: DW]),
        .a_out_idx(index_out_7[2*IW +: IW]),
        .b_out    (layer_out_7[10*DW +: DW]),
        .b_out_idx(index_out_7[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_3 (
        .a_in     (layer_out_6[3*DW +: DW]),
        .a_in_idx (index_out_6[3*IW +: IW]),
        .b_in     (layer_out_6[11*DW +: DW]),
        .b_in_idx (index_out_6[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[3*DW +: DW]),
        .a_out_idx(index_out_7[3*IW +: IW]),
        .b_out    (layer_out_7[11*DW +: DW]),
        .b_out_idx(index_out_7[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_4 (
        .a_in     (layer_out_6[4*DW +: DW]),
        .a_in_idx (index_out_6[4*IW +: IW]),
        .b_in     (layer_out_6[12*DW +: DW]),
        .b_in_idx (index_out_6[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[4*DW +: DW]),
        .a_out_idx(index_out_7[4*IW +: IW]),
        .b_out    (layer_out_7[12*DW +: DW]),
        .b_out_idx(index_out_7[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_5 (
        .a_in     (layer_out_6[5*DW +: DW]),
        .a_in_idx (index_out_6[5*IW +: IW]),
        .b_in     (layer_out_6[13*DW +: DW]),
        .b_in_idx (index_out_6[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[5*DW +: DW]),
        .a_out_idx(index_out_7[5*IW +: IW]),
        .b_out    (layer_out_7[13*DW +: DW]),
        .b_out_idx(index_out_7[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_6 (
        .a_in     (layer_out_6[6*DW +: DW]),
        .a_in_idx (index_out_6[6*IW +: IW]),
        .b_in     (layer_out_6[14*DW +: DW]),
        .b_in_idx (index_out_6[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[6*DW +: DW]),
        .a_out_idx(index_out_7[6*IW +: IW]),
        .b_out    (layer_out_7[14*DW +: DW]),
        .b_out_idx(index_out_7[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_7 (
        .a_in     (layer_out_6[7*DW +: DW]),
        .a_in_idx (index_out_6[7*IW +: IW]),
        .b_in     (layer_out_6[15*DW +: DW]),
        .b_in_idx (index_out_6[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[7*DW +: DW]),
        .a_out_idx(index_out_7[7*IW +: IW]),
        .b_out    (layer_out_7[15*DW +: DW]),
        .b_out_idx(index_out_7[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_8 (
        .a_in     (layer_out_6[16*DW +: DW]),
        .a_in_idx (index_out_6[16*IW +: IW]),
        .b_in     (layer_out_6[24*DW +: DW]),
        .b_in_idx (index_out_6[24*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[16*DW +: DW]),
        .a_out_idx(index_out_7[16*IW +: IW]),
        .b_out    (layer_out_7[24*DW +: DW]),
        .b_out_idx(index_out_7[24*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_9 (
        .a_in     (layer_out_6[17*DW +: DW]),
        .a_in_idx (index_out_6[17*IW +: IW]),
        .b_in     (layer_out_6[25*DW +: DW]),
        .b_in_idx (index_out_6[25*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[17*DW +: DW]),
        .a_out_idx(index_out_7[17*IW +: IW]),
        .b_out    (layer_out_7[25*DW +: DW]),
        .b_out_idx(index_out_7[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_10 (
        .a_in     (layer_out_6[18*DW +: DW]),
        .a_in_idx (index_out_6[18*IW +: IW]),
        .b_in     (layer_out_6[26*DW +: DW]),
        .b_in_idx (index_out_6[26*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[18*DW +: DW]),
        .a_out_idx(index_out_7[18*IW +: IW]),
        .b_out    (layer_out_7[26*DW +: DW]),
        .b_out_idx(index_out_7[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_11 (
        .a_in     (layer_out_6[19*DW +: DW]),
        .a_in_idx (index_out_6[19*IW +: IW]),
        .b_in     (layer_out_6[27*DW +: DW]),
        .b_in_idx (index_out_6[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[19*DW +: DW]),
        .a_out_idx(index_out_7[19*IW +: IW]),
        .b_out    (layer_out_7[27*DW +: DW]),
        .b_out_idx(index_out_7[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_12 (
        .a_in     (layer_out_6[20*DW +: DW]),
        .a_in_idx (index_out_6[20*IW +: IW]),
        .b_in     (layer_out_6[28*DW +: DW]),
        .b_in_idx (index_out_6[28*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[20*DW +: DW]),
        .a_out_idx(index_out_7[20*IW +: IW]),
        .b_out    (layer_out_7[28*DW +: DW]),
        .b_out_idx(index_out_7[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_13 (
        .a_in     (layer_out_6[21*DW +: DW]),
        .a_in_idx (index_out_6[21*IW +: IW]),
        .b_in     (layer_out_6[29*DW +: DW]),
        .b_in_idx (index_out_6[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[21*DW +: DW]),
        .a_out_idx(index_out_7[21*IW +: IW]),
        .b_out    (layer_out_7[29*DW +: DW]),
        .b_out_idx(index_out_7[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_14 (
        .a_in     (layer_out_6[22*DW +: DW]),
        .a_in_idx (index_out_6[22*IW +: IW]),
        .b_in     (layer_out_6[30*DW +: DW]),
        .b_in_idx (index_out_6[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[22*DW +: DW]),
        .a_out_idx(index_out_7[22*IW +: IW]),
        .b_out    (layer_out_7[30*DW +: DW]),
        .b_out_idx(index_out_7[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_15 (
        .a_in     (layer_out_6[23*DW +: DW]),
        .a_in_idx (index_out_6[23*IW +: IW]),
        .b_in     (layer_out_6[31*DW +: DW]),
        .b_in_idx (index_out_6[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[23*DW +: DW]),
        .a_out_idx(index_out_7[23*IW +: IW]),
        .b_out    (layer_out_7[31*DW +: DW]),
        .b_out_idx(index_out_7[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_16 (
        .a_in     (layer_out_6[32*DW +: DW]),
        .a_in_idx (index_out_6[32*IW +: IW]),
        .b_in     (layer_out_6[40*DW +: DW]),
        .b_in_idx (index_out_6[40*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[32*DW +: DW]),
        .a_out_idx(index_out_7[32*IW +: IW]),
        .b_out    (layer_out_7[40*DW +: DW]),
        .b_out_idx(index_out_7[40*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_17 (
        .a_in     (layer_out_6[33*DW +: DW]),
        .a_in_idx (index_out_6[33*IW +: IW]),
        .b_in     (layer_out_6[41*DW +: DW]),
        .b_in_idx (index_out_6[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[33*DW +: DW]),
        .a_out_idx(index_out_7[33*IW +: IW]),
        .b_out    (layer_out_7[41*DW +: DW]),
        .b_out_idx(index_out_7[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_18 (
        .a_in     (layer_out_6[34*DW +: DW]),
        .a_in_idx (index_out_6[34*IW +: IW]),
        .b_in     (layer_out_6[42*DW +: DW]),
        .b_in_idx (index_out_6[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[34*DW +: DW]),
        .a_out_idx(index_out_7[34*IW +: IW]),
        .b_out    (layer_out_7[42*DW +: DW]),
        .b_out_idx(index_out_7[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_19 (
        .a_in     (layer_out_6[35*DW +: DW]),
        .a_in_idx (index_out_6[35*IW +: IW]),
        .b_in     (layer_out_6[43*DW +: DW]),
        .b_in_idx (index_out_6[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[35*DW +: DW]),
        .a_out_idx(index_out_7[35*IW +: IW]),
        .b_out    (layer_out_7[43*DW +: DW]),
        .b_out_idx(index_out_7[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_20 (
        .a_in     (layer_out_6[36*DW +: DW]),
        .a_in_idx (index_out_6[36*IW +: IW]),
        .b_in     (layer_out_6[44*DW +: DW]),
        .b_in_idx (index_out_6[44*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[36*DW +: DW]),
        .a_out_idx(index_out_7[36*IW +: IW]),
        .b_out    (layer_out_7[44*DW +: DW]),
        .b_out_idx(index_out_7[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_21 (
        .a_in     (layer_out_6[37*DW +: DW]),
        .a_in_idx (index_out_6[37*IW +: IW]),
        .b_in     (layer_out_6[45*DW +: DW]),
        .b_in_idx (index_out_6[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[37*DW +: DW]),
        .a_out_idx(index_out_7[37*IW +: IW]),
        .b_out    (layer_out_7[45*DW +: DW]),
        .b_out_idx(index_out_7[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_22 (
        .a_in     (layer_out_6[38*DW +: DW]),
        .a_in_idx (index_out_6[38*IW +: IW]),
        .b_in     (layer_out_6[46*DW +: DW]),
        .b_in_idx (index_out_6[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[38*DW +: DW]),
        .a_out_idx(index_out_7[38*IW +: IW]),
        .b_out    (layer_out_7[46*DW +: DW]),
        .b_out_idx(index_out_7[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_23 (
        .a_in     (layer_out_6[39*DW +: DW]),
        .a_in_idx (index_out_6[39*IW +: IW]),
        .b_in     (layer_out_6[47*DW +: DW]),
        .b_in_idx (index_out_6[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_7[39*DW +: DW]),
        .a_out_idx(index_out_7[39*IW +: IW]),
        .b_out    (layer_out_7[47*DW +: DW]),
        .b_out_idx(index_out_7[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_24 (
        .a_in     (layer_out_6[48*DW +: DW]),
        .a_in_idx (index_out_6[48*IW +: IW]),
        .b_in     (layer_out_6[56*DW +: DW]),
        .b_in_idx (index_out_6[56*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[48*DW +: DW]),
        .a_out_idx(index_out_7[48*IW +: IW]),
        .b_out    (layer_out_7[56*DW +: DW]),
        .b_out_idx(index_out_7[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_25 (
        .a_in     (layer_out_6[49*DW +: DW]),
        .a_in_idx (index_out_6[49*IW +: IW]),
        .b_in     (layer_out_6[57*DW +: DW]),
        .b_in_idx (index_out_6[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[49*DW +: DW]),
        .a_out_idx(index_out_7[49*IW +: IW]),
        .b_out    (layer_out_7[57*DW +: DW]),
        .b_out_idx(index_out_7[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_26 (
        .a_in     (layer_out_6[50*DW +: DW]),
        .a_in_idx (index_out_6[50*IW +: IW]),
        .b_in     (layer_out_6[58*DW +: DW]),
        .b_in_idx (index_out_6[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[50*DW +: DW]),
        .a_out_idx(index_out_7[50*IW +: IW]),
        .b_out    (layer_out_7[58*DW +: DW]),
        .b_out_idx(index_out_7[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_27 (
        .a_in     (layer_out_6[51*DW +: DW]),
        .a_in_idx (index_out_6[51*IW +: IW]),
        .b_in     (layer_out_6[59*DW +: DW]),
        .b_in_idx (index_out_6[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[51*DW +: DW]),
        .a_out_idx(index_out_7[51*IW +: IW]),
        .b_out    (layer_out_7[59*DW +: DW]),
        .b_out_idx(index_out_7[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_28 (
        .a_in     (layer_out_6[52*DW +: DW]),
        .a_in_idx (index_out_6[52*IW +: IW]),
        .b_in     (layer_out_6[60*DW +: DW]),
        .b_in_idx (index_out_6[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[52*DW +: DW]),
        .a_out_idx(index_out_7[52*IW +: IW]),
        .b_out    (layer_out_7[60*DW +: DW]),
        .b_out_idx(index_out_7[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_29 (
        .a_in     (layer_out_6[53*DW +: DW]),
        .a_in_idx (index_out_6[53*IW +: IW]),
        .b_in     (layer_out_6[61*DW +: DW]),
        .b_in_idx (index_out_6[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[53*DW +: DW]),
        .a_out_idx(index_out_7[53*IW +: IW]),
        .b_out    (layer_out_7[61*DW +: DW]),
        .b_out_idx(index_out_7[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_30 (
        .a_in     (layer_out_6[54*DW +: DW]),
        .a_in_idx (index_out_6[54*IW +: IW]),
        .b_in     (layer_out_6[62*DW +: DW]),
        .b_in_idx (index_out_6[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[54*DW +: DW]),
        .a_out_idx(index_out_7[54*IW +: IW]),
        .b_out    (layer_out_7[62*DW +: DW]),
        .b_out_idx(index_out_7[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_7_31 (
        .a_in     (layer_out_6[55*DW +: DW]),
        .a_in_idx (index_out_6[55*IW +: IW]),
        .b_in     (layer_out_6[63*DW +: DW]),
        .b_in_idx (index_out_6[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_7[55*DW +: DW]),
        .a_out_idx(index_out_7[55*IW +: IW]),
        .b_out    (layer_out_7[63*DW +: DW]),
        .b_out_idx(index_out_7[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 8
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_0 (
        .a_in     (layer_out_7[0*DW +: DW]),
        .a_in_idx (index_out_7[0*IW +: IW]),
        .b_in     (layer_out_7[4*DW +: DW]),
        .b_in_idx (index_out_7[4*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[0*DW +: DW]),
        .a_out_idx(index_out_8[0*IW +: IW]),
        .b_out    (layer_out_8[4*DW +: DW]),
        .b_out_idx(index_out_8[4*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_1 (
        .a_in     (layer_out_7[1*DW +: DW]),
        .a_in_idx (index_out_7[1*IW +: IW]),
        .b_in     (layer_out_7[5*DW +: DW]),
        .b_in_idx (index_out_7[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[1*DW +: DW]),
        .a_out_idx(index_out_8[1*IW +: IW]),
        .b_out    (layer_out_8[5*DW +: DW]),
        .b_out_idx(index_out_8[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_2 (
        .a_in     (layer_out_7[2*DW +: DW]),
        .a_in_idx (index_out_7[2*IW +: IW]),
        .b_in     (layer_out_7[6*DW +: DW]),
        .b_in_idx (index_out_7[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[2*DW +: DW]),
        .a_out_idx(index_out_8[2*IW +: IW]),
        .b_out    (layer_out_8[6*DW +: DW]),
        .b_out_idx(index_out_8[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_3 (
        .a_in     (layer_out_7[3*DW +: DW]),
        .a_in_idx (index_out_7[3*IW +: IW]),
        .b_in     (layer_out_7[7*DW +: DW]),
        .b_in_idx (index_out_7[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[3*DW +: DW]),
        .a_out_idx(index_out_8[3*IW +: IW]),
        .b_out    (layer_out_8[7*DW +: DW]),
        .b_out_idx(index_out_8[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_4 (
        .a_in     (layer_out_7[8*DW +: DW]),
        .a_in_idx (index_out_7[8*IW +: IW]),
        .b_in     (layer_out_7[12*DW +: DW]),
        .b_in_idx (index_out_7[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[8*DW +: DW]),
        .a_out_idx(index_out_8[8*IW +: IW]),
        .b_out    (layer_out_8[12*DW +: DW]),
        .b_out_idx(index_out_8[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_5 (
        .a_in     (layer_out_7[9*DW +: DW]),
        .a_in_idx (index_out_7[9*IW +: IW]),
        .b_in     (layer_out_7[13*DW +: DW]),
        .b_in_idx (index_out_7[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[9*DW +: DW]),
        .a_out_idx(index_out_8[9*IW +: IW]),
        .b_out    (layer_out_8[13*DW +: DW]),
        .b_out_idx(index_out_8[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_6 (
        .a_in     (layer_out_7[10*DW +: DW]),
        .a_in_idx (index_out_7[10*IW +: IW]),
        .b_in     (layer_out_7[14*DW +: DW]),
        .b_in_idx (index_out_7[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[10*DW +: DW]),
        .a_out_idx(index_out_8[10*IW +: IW]),
        .b_out    (layer_out_8[14*DW +: DW]),
        .b_out_idx(index_out_8[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_7 (
        .a_in     (layer_out_7[11*DW +: DW]),
        .a_in_idx (index_out_7[11*IW +: IW]),
        .b_in     (layer_out_7[15*DW +: DW]),
        .b_in_idx (index_out_7[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[11*DW +: DW]),
        .a_out_idx(index_out_8[11*IW +: IW]),
        .b_out    (layer_out_8[15*DW +: DW]),
        .b_out_idx(index_out_8[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_8 (
        .a_in     (layer_out_7[16*DW +: DW]),
        .a_in_idx (index_out_7[16*IW +: IW]),
        .b_in     (layer_out_7[20*DW +: DW]),
        .b_in_idx (index_out_7[20*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[16*DW +: DW]),
        .a_out_idx(index_out_8[16*IW +: IW]),
        .b_out    (layer_out_8[20*DW +: DW]),
        .b_out_idx(index_out_8[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_9 (
        .a_in     (layer_out_7[17*DW +: DW]),
        .a_in_idx (index_out_7[17*IW +: IW]),
        .b_in     (layer_out_7[21*DW +: DW]),
        .b_in_idx (index_out_7[21*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[17*DW +: DW]),
        .a_out_idx(index_out_8[17*IW +: IW]),
        .b_out    (layer_out_8[21*DW +: DW]),
        .b_out_idx(index_out_8[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_10 (
        .a_in     (layer_out_7[18*DW +: DW]),
        .a_in_idx (index_out_7[18*IW +: IW]),
        .b_in     (layer_out_7[22*DW +: DW]),
        .b_in_idx (index_out_7[22*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[18*DW +: DW]),
        .a_out_idx(index_out_8[18*IW +: IW]),
        .b_out    (layer_out_8[22*DW +: DW]),
        .b_out_idx(index_out_8[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_11 (
        .a_in     (layer_out_7[19*DW +: DW]),
        .a_in_idx (index_out_7[19*IW +: IW]),
        .b_in     (layer_out_7[23*DW +: DW]),
        .b_in_idx (index_out_7[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[19*DW +: DW]),
        .a_out_idx(index_out_8[19*IW +: IW]),
        .b_out    (layer_out_8[23*DW +: DW]),
        .b_out_idx(index_out_8[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_12 (
        .a_in     (layer_out_7[24*DW +: DW]),
        .a_in_idx (index_out_7[24*IW +: IW]),
        .b_in     (layer_out_7[28*DW +: DW]),
        .b_in_idx (index_out_7[28*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[24*DW +: DW]),
        .a_out_idx(index_out_8[24*IW +: IW]),
        .b_out    (layer_out_8[28*DW +: DW]),
        .b_out_idx(index_out_8[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_13 (
        .a_in     (layer_out_7[25*DW +: DW]),
        .a_in_idx (index_out_7[25*IW +: IW]),
        .b_in     (layer_out_7[29*DW +: DW]),
        .b_in_idx (index_out_7[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[25*DW +: DW]),
        .a_out_idx(index_out_8[25*IW +: IW]),
        .b_out    (layer_out_8[29*DW +: DW]),
        .b_out_idx(index_out_8[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_14 (
        .a_in     (layer_out_7[26*DW +: DW]),
        .a_in_idx (index_out_7[26*IW +: IW]),
        .b_in     (layer_out_7[30*DW +: DW]),
        .b_in_idx (index_out_7[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[26*DW +: DW]),
        .a_out_idx(index_out_8[26*IW +: IW]),
        .b_out    (layer_out_8[30*DW +: DW]),
        .b_out_idx(index_out_8[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_15 (
        .a_in     (layer_out_7[27*DW +: DW]),
        .a_in_idx (index_out_7[27*IW +: IW]),
        .b_in     (layer_out_7[31*DW +: DW]),
        .b_in_idx (index_out_7[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[27*DW +: DW]),
        .a_out_idx(index_out_8[27*IW +: IW]),
        .b_out    (layer_out_8[31*DW +: DW]),
        .b_out_idx(index_out_8[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_16 (
        .a_in     (layer_out_7[32*DW +: DW]),
        .a_in_idx (index_out_7[32*IW +: IW]),
        .b_in     (layer_out_7[36*DW +: DW]),
        .b_in_idx (index_out_7[36*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[32*DW +: DW]),
        .a_out_idx(index_out_8[32*IW +: IW]),
        .b_out    (layer_out_8[36*DW +: DW]),
        .b_out_idx(index_out_8[36*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_17 (
        .a_in     (layer_out_7[33*DW +: DW]),
        .a_in_idx (index_out_7[33*IW +: IW]),
        .b_in     (layer_out_7[37*DW +: DW]),
        .b_in_idx (index_out_7[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[33*DW +: DW]),
        .a_out_idx(index_out_8[33*IW +: IW]),
        .b_out    (layer_out_8[37*DW +: DW]),
        .b_out_idx(index_out_8[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_18 (
        .a_in     (layer_out_7[34*DW +: DW]),
        .a_in_idx (index_out_7[34*IW +: IW]),
        .b_in     (layer_out_7[38*DW +: DW]),
        .b_in_idx (index_out_7[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[34*DW +: DW]),
        .a_out_idx(index_out_8[34*IW +: IW]),
        .b_out    (layer_out_8[38*DW +: DW]),
        .b_out_idx(index_out_8[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_19 (
        .a_in     (layer_out_7[35*DW +: DW]),
        .a_in_idx (index_out_7[35*IW +: IW]),
        .b_in     (layer_out_7[39*DW +: DW]),
        .b_in_idx (index_out_7[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[35*DW +: DW]),
        .a_out_idx(index_out_8[35*IW +: IW]),
        .b_out    (layer_out_8[39*DW +: DW]),
        .b_out_idx(index_out_8[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_20 (
        .a_in     (layer_out_7[40*DW +: DW]),
        .a_in_idx (index_out_7[40*IW +: IW]),
        .b_in     (layer_out_7[44*DW +: DW]),
        .b_in_idx (index_out_7[44*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[40*DW +: DW]),
        .a_out_idx(index_out_8[40*IW +: IW]),
        .b_out    (layer_out_8[44*DW +: DW]),
        .b_out_idx(index_out_8[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_21 (
        .a_in     (layer_out_7[41*DW +: DW]),
        .a_in_idx (index_out_7[41*IW +: IW]),
        .b_in     (layer_out_7[45*DW +: DW]),
        .b_in_idx (index_out_7[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[41*DW +: DW]),
        .a_out_idx(index_out_8[41*IW +: IW]),
        .b_out    (layer_out_8[45*DW +: DW]),
        .b_out_idx(index_out_8[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_22 (
        .a_in     (layer_out_7[42*DW +: DW]),
        .a_in_idx (index_out_7[42*IW +: IW]),
        .b_in     (layer_out_7[46*DW +: DW]),
        .b_in_idx (index_out_7[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[42*DW +: DW]),
        .a_out_idx(index_out_8[42*IW +: IW]),
        .b_out    (layer_out_8[46*DW +: DW]),
        .b_out_idx(index_out_8[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_23 (
        .a_in     (layer_out_7[43*DW +: DW]),
        .a_in_idx (index_out_7[43*IW +: IW]),
        .b_in     (layer_out_7[47*DW +: DW]),
        .b_in_idx (index_out_7[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_8[43*DW +: DW]),
        .a_out_idx(index_out_8[43*IW +: IW]),
        .b_out    (layer_out_8[47*DW +: DW]),
        .b_out_idx(index_out_8[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_24 (
        .a_in     (layer_out_7[48*DW +: DW]),
        .a_in_idx (index_out_7[48*IW +: IW]),
        .b_in     (layer_out_7[52*DW +: DW]),
        .b_in_idx (index_out_7[52*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[48*DW +: DW]),
        .a_out_idx(index_out_8[48*IW +: IW]),
        .b_out    (layer_out_8[52*DW +: DW]),
        .b_out_idx(index_out_8[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_25 (
        .a_in     (layer_out_7[49*DW +: DW]),
        .a_in_idx (index_out_7[49*IW +: IW]),
        .b_in     (layer_out_7[53*DW +: DW]),
        .b_in_idx (index_out_7[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[49*DW +: DW]),
        .a_out_idx(index_out_8[49*IW +: IW]),
        .b_out    (layer_out_8[53*DW +: DW]),
        .b_out_idx(index_out_8[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_26 (
        .a_in     (layer_out_7[50*DW +: DW]),
        .a_in_idx (index_out_7[50*IW +: IW]),
        .b_in     (layer_out_7[54*DW +: DW]),
        .b_in_idx (index_out_7[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[50*DW +: DW]),
        .a_out_idx(index_out_8[50*IW +: IW]),
        .b_out    (layer_out_8[54*DW +: DW]),
        .b_out_idx(index_out_8[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_27 (
        .a_in     (layer_out_7[51*DW +: DW]),
        .a_in_idx (index_out_7[51*IW +: IW]),
        .b_in     (layer_out_7[55*DW +: DW]),
        .b_in_idx (index_out_7[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[51*DW +: DW]),
        .a_out_idx(index_out_8[51*IW +: IW]),
        .b_out    (layer_out_8[55*DW +: DW]),
        .b_out_idx(index_out_8[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_28 (
        .a_in     (layer_out_7[56*DW +: DW]),
        .a_in_idx (index_out_7[56*IW +: IW]),
        .b_in     (layer_out_7[60*DW +: DW]),
        .b_in_idx (index_out_7[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[56*DW +: DW]),
        .a_out_idx(index_out_8[56*IW +: IW]),
        .b_out    (layer_out_8[60*DW +: DW]),
        .b_out_idx(index_out_8[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_29 (
        .a_in     (layer_out_7[57*DW +: DW]),
        .a_in_idx (index_out_7[57*IW +: IW]),
        .b_in     (layer_out_7[61*DW +: DW]),
        .b_in_idx (index_out_7[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[57*DW +: DW]),
        .a_out_idx(index_out_8[57*IW +: IW]),
        .b_out    (layer_out_8[61*DW +: DW]),
        .b_out_idx(index_out_8[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_30 (
        .a_in     (layer_out_7[58*DW +: DW]),
        .a_in_idx (index_out_7[58*IW +: IW]),
        .b_in     (layer_out_7[62*DW +: DW]),
        .b_in_idx (index_out_7[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[58*DW +: DW]),
        .a_out_idx(index_out_8[58*IW +: IW]),
        .b_out    (layer_out_8[62*DW +: DW]),
        .b_out_idx(index_out_8[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_8_31 (
        .a_in     (layer_out_7[59*DW +: DW]),
        .a_in_idx (index_out_7[59*IW +: IW]),
        .b_in     (layer_out_7[63*DW +: DW]),
        .b_in_idx (index_out_7[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_8[59*DW +: DW]),
        .a_out_idx(index_out_8[59*IW +: IW]),
        .b_out    (layer_out_8[63*DW +: DW]),
        .b_out_idx(index_out_8[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 9
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_0 (
        .a_in     (layer_out_8[0*DW +: DW]),
        .a_in_idx (index_out_8[0*IW +: IW]),
        .b_in     (layer_out_8[2*DW +: DW]),
        .b_in_idx (index_out_8[2*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[0*DW +: DW]),
        .a_out_idx(index_out_9[0*IW +: IW]),
        .b_out    (layer_out_9[2*DW +: DW]),
        .b_out_idx(index_out_9[2*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_1 (
        .a_in     (layer_out_8[1*DW +: DW]),
        .a_in_idx (index_out_8[1*IW +: IW]),
        .b_in     (layer_out_8[3*DW +: DW]),
        .b_in_idx (index_out_8[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[1*DW +: DW]),
        .a_out_idx(index_out_9[1*IW +: IW]),
        .b_out    (layer_out_9[3*DW +: DW]),
        .b_out_idx(index_out_9[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_2 (
        .a_in     (layer_out_8[4*DW +: DW]),
        .a_in_idx (index_out_8[4*IW +: IW]),
        .b_in     (layer_out_8[6*DW +: DW]),
        .b_in_idx (index_out_8[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[4*DW +: DW]),
        .a_out_idx(index_out_9[4*IW +: IW]),
        .b_out    (layer_out_9[6*DW +: DW]),
        .b_out_idx(index_out_9[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_3 (
        .a_in     (layer_out_8[5*DW +: DW]),
        .a_in_idx (index_out_8[5*IW +: IW]),
        .b_in     (layer_out_8[7*DW +: DW]),
        .b_in_idx (index_out_8[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[5*DW +: DW]),
        .a_out_idx(index_out_9[5*IW +: IW]),
        .b_out    (layer_out_9[7*DW +: DW]),
        .b_out_idx(index_out_9[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_4 (
        .a_in     (layer_out_8[8*DW +: DW]),
        .a_in_idx (index_out_8[8*IW +: IW]),
        .b_in     (layer_out_8[10*DW +: DW]),
        .b_in_idx (index_out_8[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[8*DW +: DW]),
        .a_out_idx(index_out_9[8*IW +: IW]),
        .b_out    (layer_out_9[10*DW +: DW]),
        .b_out_idx(index_out_9[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_5 (
        .a_in     (layer_out_8[9*DW +: DW]),
        .a_in_idx (index_out_8[9*IW +: IW]),
        .b_in     (layer_out_8[11*DW +: DW]),
        .b_in_idx (index_out_8[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[9*DW +: DW]),
        .a_out_idx(index_out_9[9*IW +: IW]),
        .b_out    (layer_out_9[11*DW +: DW]),
        .b_out_idx(index_out_9[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_6 (
        .a_in     (layer_out_8[12*DW +: DW]),
        .a_in_idx (index_out_8[12*IW +: IW]),
        .b_in     (layer_out_8[14*DW +: DW]),
        .b_in_idx (index_out_8[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[12*DW +: DW]),
        .a_out_idx(index_out_9[12*IW +: IW]),
        .b_out    (layer_out_9[14*DW +: DW]),
        .b_out_idx(index_out_9[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_7 (
        .a_in     (layer_out_8[13*DW +: DW]),
        .a_in_idx (index_out_8[13*IW +: IW]),
        .b_in     (layer_out_8[15*DW +: DW]),
        .b_in_idx (index_out_8[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[13*DW +: DW]),
        .a_out_idx(index_out_9[13*IW +: IW]),
        .b_out    (layer_out_9[15*DW +: DW]),
        .b_out_idx(index_out_9[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_8 (
        .a_in     (layer_out_8[16*DW +: DW]),
        .a_in_idx (index_out_8[16*IW +: IW]),
        .b_in     (layer_out_8[18*DW +: DW]),
        .b_in_idx (index_out_8[18*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[16*DW +: DW]),
        .a_out_idx(index_out_9[16*IW +: IW]),
        .b_out    (layer_out_9[18*DW +: DW]),
        .b_out_idx(index_out_9[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_9 (
        .a_in     (layer_out_8[17*DW +: DW]),
        .a_in_idx (index_out_8[17*IW +: IW]),
        .b_in     (layer_out_8[19*DW +: DW]),
        .b_in_idx (index_out_8[19*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[17*DW +: DW]),
        .a_out_idx(index_out_9[17*IW +: IW]),
        .b_out    (layer_out_9[19*DW +: DW]),
        .b_out_idx(index_out_9[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_10 (
        .a_in     (layer_out_8[20*DW +: DW]),
        .a_in_idx (index_out_8[20*IW +: IW]),
        .b_in     (layer_out_8[22*DW +: DW]),
        .b_in_idx (index_out_8[22*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[20*DW +: DW]),
        .a_out_idx(index_out_9[20*IW +: IW]),
        .b_out    (layer_out_9[22*DW +: DW]),
        .b_out_idx(index_out_9[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_11 (
        .a_in     (layer_out_8[21*DW +: DW]),
        .a_in_idx (index_out_8[21*IW +: IW]),
        .b_in     (layer_out_8[23*DW +: DW]),
        .b_in_idx (index_out_8[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[21*DW +: DW]),
        .a_out_idx(index_out_9[21*IW +: IW]),
        .b_out    (layer_out_9[23*DW +: DW]),
        .b_out_idx(index_out_9[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_12 (
        .a_in     (layer_out_8[24*DW +: DW]),
        .a_in_idx (index_out_8[24*IW +: IW]),
        .b_in     (layer_out_8[26*DW +: DW]),
        .b_in_idx (index_out_8[26*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[24*DW +: DW]),
        .a_out_idx(index_out_9[24*IW +: IW]),
        .b_out    (layer_out_9[26*DW +: DW]),
        .b_out_idx(index_out_9[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_13 (
        .a_in     (layer_out_8[25*DW +: DW]),
        .a_in_idx (index_out_8[25*IW +: IW]),
        .b_in     (layer_out_8[27*DW +: DW]),
        .b_in_idx (index_out_8[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[25*DW +: DW]),
        .a_out_idx(index_out_9[25*IW +: IW]),
        .b_out    (layer_out_9[27*DW +: DW]),
        .b_out_idx(index_out_9[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_14 (
        .a_in     (layer_out_8[28*DW +: DW]),
        .a_in_idx (index_out_8[28*IW +: IW]),
        .b_in     (layer_out_8[30*DW +: DW]),
        .b_in_idx (index_out_8[30*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[28*DW +: DW]),
        .a_out_idx(index_out_9[28*IW +: IW]),
        .b_out    (layer_out_9[30*DW +: DW]),
        .b_out_idx(index_out_9[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_15 (
        .a_in     (layer_out_8[29*DW +: DW]),
        .a_in_idx (index_out_8[29*IW +: IW]),
        .b_in     (layer_out_8[31*DW +: DW]),
        .b_in_idx (index_out_8[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[29*DW +: DW]),
        .a_out_idx(index_out_9[29*IW +: IW]),
        .b_out    (layer_out_9[31*DW +: DW]),
        .b_out_idx(index_out_9[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_16 (
        .a_in     (layer_out_8[32*DW +: DW]),
        .a_in_idx (index_out_8[32*IW +: IW]),
        .b_in     (layer_out_8[34*DW +: DW]),
        .b_in_idx (index_out_8[34*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[32*DW +: DW]),
        .a_out_idx(index_out_9[32*IW +: IW]),
        .b_out    (layer_out_9[34*DW +: DW]),
        .b_out_idx(index_out_9[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_17 (
        .a_in     (layer_out_8[33*DW +: DW]),
        .a_in_idx (index_out_8[33*IW +: IW]),
        .b_in     (layer_out_8[35*DW +: DW]),
        .b_in_idx (index_out_8[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[33*DW +: DW]),
        .a_out_idx(index_out_9[33*IW +: IW]),
        .b_out    (layer_out_9[35*DW +: DW]),
        .b_out_idx(index_out_9[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_18 (
        .a_in     (layer_out_8[36*DW +: DW]),
        .a_in_idx (index_out_8[36*IW +: IW]),
        .b_in     (layer_out_8[38*DW +: DW]),
        .b_in_idx (index_out_8[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[36*DW +: DW]),
        .a_out_idx(index_out_9[36*IW +: IW]),
        .b_out    (layer_out_9[38*DW +: DW]),
        .b_out_idx(index_out_9[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_19 (
        .a_in     (layer_out_8[37*DW +: DW]),
        .a_in_idx (index_out_8[37*IW +: IW]),
        .b_in     (layer_out_8[39*DW +: DW]),
        .b_in_idx (index_out_8[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[37*DW +: DW]),
        .a_out_idx(index_out_9[37*IW +: IW]),
        .b_out    (layer_out_9[39*DW +: DW]),
        .b_out_idx(index_out_9[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_20 (
        .a_in     (layer_out_8[40*DW +: DW]),
        .a_in_idx (index_out_8[40*IW +: IW]),
        .b_in     (layer_out_8[42*DW +: DW]),
        .b_in_idx (index_out_8[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[40*DW +: DW]),
        .a_out_idx(index_out_9[40*IW +: IW]),
        .b_out    (layer_out_9[42*DW +: DW]),
        .b_out_idx(index_out_9[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_21 (
        .a_in     (layer_out_8[41*DW +: DW]),
        .a_in_idx (index_out_8[41*IW +: IW]),
        .b_in     (layer_out_8[43*DW +: DW]),
        .b_in_idx (index_out_8[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[41*DW +: DW]),
        .a_out_idx(index_out_9[41*IW +: IW]),
        .b_out    (layer_out_9[43*DW +: DW]),
        .b_out_idx(index_out_9[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_22 (
        .a_in     (layer_out_8[44*DW +: DW]),
        .a_in_idx (index_out_8[44*IW +: IW]),
        .b_in     (layer_out_8[46*DW +: DW]),
        .b_in_idx (index_out_8[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[44*DW +: DW]),
        .a_out_idx(index_out_9[44*IW +: IW]),
        .b_out    (layer_out_9[46*DW +: DW]),
        .b_out_idx(index_out_9[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_23 (
        .a_in     (layer_out_8[45*DW +: DW]),
        .a_in_idx (index_out_8[45*IW +: IW]),
        .b_in     (layer_out_8[47*DW +: DW]),
        .b_in_idx (index_out_8[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_9[45*DW +: DW]),
        .a_out_idx(index_out_9[45*IW +: IW]),
        .b_out    (layer_out_9[47*DW +: DW]),
        .b_out_idx(index_out_9[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_24 (
        .a_in     (layer_out_8[48*DW +: DW]),
        .a_in_idx (index_out_8[48*IW +: IW]),
        .b_in     (layer_out_8[50*DW +: DW]),
        .b_in_idx (index_out_8[50*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[48*DW +: DW]),
        .a_out_idx(index_out_9[48*IW +: IW]),
        .b_out    (layer_out_9[50*DW +: DW]),
        .b_out_idx(index_out_9[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_25 (
        .a_in     (layer_out_8[49*DW +: DW]),
        .a_in_idx (index_out_8[49*IW +: IW]),
        .b_in     (layer_out_8[51*DW +: DW]),
        .b_in_idx (index_out_8[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[49*DW +: DW]),
        .a_out_idx(index_out_9[49*IW +: IW]),
        .b_out    (layer_out_9[51*DW +: DW]),
        .b_out_idx(index_out_9[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_26 (
        .a_in     (layer_out_8[52*DW +: DW]),
        .a_in_idx (index_out_8[52*IW +: IW]),
        .b_in     (layer_out_8[54*DW +: DW]),
        .b_in_idx (index_out_8[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[52*DW +: DW]),
        .a_out_idx(index_out_9[52*IW +: IW]),
        .b_out    (layer_out_9[54*DW +: DW]),
        .b_out_idx(index_out_9[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_27 (
        .a_in     (layer_out_8[53*DW +: DW]),
        .a_in_idx (index_out_8[53*IW +: IW]),
        .b_in     (layer_out_8[55*DW +: DW]),
        .b_in_idx (index_out_8[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[53*DW +: DW]),
        .a_out_idx(index_out_9[53*IW +: IW]),
        .b_out    (layer_out_9[55*DW +: DW]),
        .b_out_idx(index_out_9[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_28 (
        .a_in     (layer_out_8[56*DW +: DW]),
        .a_in_idx (index_out_8[56*IW +: IW]),
        .b_in     (layer_out_8[58*DW +: DW]),
        .b_in_idx (index_out_8[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[56*DW +: DW]),
        .a_out_idx(index_out_9[56*IW +: IW]),
        .b_out    (layer_out_9[58*DW +: DW]),
        .b_out_idx(index_out_9[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_29 (
        .a_in     (layer_out_8[57*DW +: DW]),
        .a_in_idx (index_out_8[57*IW +: IW]),
        .b_in     (layer_out_8[59*DW +: DW]),
        .b_in_idx (index_out_8[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[57*DW +: DW]),
        .a_out_idx(index_out_9[57*IW +: IW]),
        .b_out    (layer_out_9[59*DW +: DW]),
        .b_out_idx(index_out_9[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_30 (
        .a_in     (layer_out_8[60*DW +: DW]),
        .a_in_idx (index_out_8[60*IW +: IW]),
        .b_in     (layer_out_8[62*DW +: DW]),
        .b_in_idx (index_out_8[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[60*DW +: DW]),
        .a_out_idx(index_out_9[60*IW +: IW]),
        .b_out    (layer_out_9[62*DW +: DW]),
        .b_out_idx(index_out_9[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_9_31 (
        .a_in     (layer_out_8[61*DW +: DW]),
        .a_in_idx (index_out_8[61*IW +: IW]),
        .b_in     (layer_out_8[63*DW +: DW]),
        .b_in_idx (index_out_8[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_9[61*DW +: DW]),
        .a_out_idx(index_out_9[61*IW +: IW]),
        .b_out    (layer_out_9[63*DW +: DW]),
        .b_out_idx(index_out_9[63*IW +: IW])
    );

    assign data_out  = layer_out_9;
    assign index_out = index_out_9;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_2_pipe_5
// =============================================================================
module Bitonic_Sortor_Part_2_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [64*DW-1:0] data_in,
    input  wire [64*IW-1:0] index_in,
    output wire [64*DW-1:0] data_out,
    output wire [64*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_10;
    wire [64*DW-1:0] layer_out_11;
    wire [64*DW-1:0] layer_out_12;
    wire [64*DW-1:0] layer_out_13;

    wire [64*IW-1:0] index_out_10;
    wire [64*IW-1:0] index_out_11;
    wire [64*IW-1:0] index_out_12;
    wire [64*IW-1:0] index_out_13;

    // -------------------------------------------------------------------------
    // Comparator instances
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Layer 10
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_0 (
        .a_in     (data_in[0*DW +: DW]),
        .a_in_idx (index_in[0*IW +: IW]),
        .b_in     (data_in[1*DW +: DW]),
        .b_in_idx (index_in[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[0*DW +: DW]),
        .a_out_idx(index_out_10[0*IW +: IW]),
        .b_out    (layer_out_10[1*DW +: DW]),
        .b_out_idx(index_out_10[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_1 (
        .a_in     (data_in[2*DW +: DW]),
        .a_in_idx (index_in[2*IW +: IW]),
        .b_in     (data_in[3*DW +: DW]),
        .b_in_idx (index_in[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[2*DW +: DW]),
        .a_out_idx(index_out_10[2*IW +: IW]),
        .b_out    (layer_out_10[3*DW +: DW]),
        .b_out_idx(index_out_10[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_2 (
        .a_in     (data_in[4*DW +: DW]),
        .a_in_idx (index_in[4*IW +: IW]),
        .b_in     (data_in[5*DW +: DW]),
        .b_in_idx (index_in[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[4*DW +: DW]),
        .a_out_idx(index_out_10[4*IW +: IW]),
        .b_out    (layer_out_10[5*DW +: DW]),
        .b_out_idx(index_out_10[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_3 (
        .a_in     (data_in[6*DW +: DW]),
        .a_in_idx (index_in[6*IW +: IW]),
        .b_in     (data_in[7*DW +: DW]),
        .b_in_idx (index_in[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[6*DW +: DW]),
        .a_out_idx(index_out_10[6*IW +: IW]),
        .b_out    (layer_out_10[7*DW +: DW]),
        .b_out_idx(index_out_10[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_4 (
        .a_in     (data_in[8*DW +: DW]),
        .a_in_idx (index_in[8*IW +: IW]),
        .b_in     (data_in[9*DW +: DW]),
        .b_in_idx (index_in[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[8*DW +: DW]),
        .a_out_idx(index_out_10[8*IW +: IW]),
        .b_out    (layer_out_10[9*DW +: DW]),
        .b_out_idx(index_out_10[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_5 (
        .a_in     (data_in[10*DW +: DW]),
        .a_in_idx (index_in[10*IW +: IW]),
        .b_in     (data_in[11*DW +: DW]),
        .b_in_idx (index_in[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[10*DW +: DW]),
        .a_out_idx(index_out_10[10*IW +: IW]),
        .b_out    (layer_out_10[11*DW +: DW]),
        .b_out_idx(index_out_10[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_6 (
        .a_in     (data_in[12*DW +: DW]),
        .a_in_idx (index_in[12*IW +: IW]),
        .b_in     (data_in[13*DW +: DW]),
        .b_in_idx (index_in[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[12*DW +: DW]),
        .a_out_idx(index_out_10[12*IW +: IW]),
        .b_out    (layer_out_10[13*DW +: DW]),
        .b_out_idx(index_out_10[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_7 (
        .a_in     (data_in[14*DW +: DW]),
        .a_in_idx (index_in[14*IW +: IW]),
        .b_in     (data_in[15*DW +: DW]),
        .b_in_idx (index_in[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[14*DW +: DW]),
        .a_out_idx(index_out_10[14*IW +: IW]),
        .b_out    (layer_out_10[15*DW +: DW]),
        .b_out_idx(index_out_10[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_8 (
        .a_in     (data_in[16*DW +: DW]),
        .a_in_idx (index_in[16*IW +: IW]),
        .b_in     (data_in[17*DW +: DW]),
        .b_in_idx (index_in[17*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[16*DW +: DW]),
        .a_out_idx(index_out_10[16*IW +: IW]),
        .b_out    (layer_out_10[17*DW +: DW]),
        .b_out_idx(index_out_10[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_9 (
        .a_in     (data_in[18*DW +: DW]),
        .a_in_idx (index_in[18*IW +: IW]),
        .b_in     (data_in[19*DW +: DW]),
        .b_in_idx (index_in[19*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[18*DW +: DW]),
        .a_out_idx(index_out_10[18*IW +: IW]),
        .b_out    (layer_out_10[19*DW +: DW]),
        .b_out_idx(index_out_10[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_10 (
        .a_in     (data_in[20*DW +: DW]),
        .a_in_idx (index_in[20*IW +: IW]),
        .b_in     (data_in[21*DW +: DW]),
        .b_in_idx (index_in[21*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[20*DW +: DW]),
        .a_out_idx(index_out_10[20*IW +: IW]),
        .b_out    (layer_out_10[21*DW +: DW]),
        .b_out_idx(index_out_10[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_11 (
        .a_in     (data_in[22*DW +: DW]),
        .a_in_idx (index_in[22*IW +: IW]),
        .b_in     (data_in[23*DW +: DW]),
        .b_in_idx (index_in[23*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[22*DW +: DW]),
        .a_out_idx(index_out_10[22*IW +: IW]),
        .b_out    (layer_out_10[23*DW +: DW]),
        .b_out_idx(index_out_10[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_12 (
        .a_in     (data_in[24*DW +: DW]),
        .a_in_idx (index_in[24*IW +: IW]),
        .b_in     (data_in[25*DW +: DW]),
        .b_in_idx (index_in[25*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[24*DW +: DW]),
        .a_out_idx(index_out_10[24*IW +: IW]),
        .b_out    (layer_out_10[25*DW +: DW]),
        .b_out_idx(index_out_10[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_13 (
        .a_in     (data_in[26*DW +: DW]),
        .a_in_idx (index_in[26*IW +: IW]),
        .b_in     (data_in[27*DW +: DW]),
        .b_in_idx (index_in[27*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[26*DW +: DW]),
        .a_out_idx(index_out_10[26*IW +: IW]),
        .b_out    (layer_out_10[27*DW +: DW]),
        .b_out_idx(index_out_10[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_14 (
        .a_in     (data_in[28*DW +: DW]),
        .a_in_idx (index_in[28*IW +: IW]),
        .b_in     (data_in[29*DW +: DW]),
        .b_in_idx (index_in[29*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[28*DW +: DW]),
        .a_out_idx(index_out_10[28*IW +: IW]),
        .b_out    (layer_out_10[29*DW +: DW]),
        .b_out_idx(index_out_10[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_15 (
        .a_in     (data_in[30*DW +: DW]),
        .a_in_idx (index_in[30*IW +: IW]),
        .b_in     (data_in[31*DW +: DW]),
        .b_in_idx (index_in[31*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[30*DW +: DW]),
        .a_out_idx(index_out_10[30*IW +: IW]),
        .b_out    (layer_out_10[31*DW +: DW]),
        .b_out_idx(index_out_10[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_16 (
        .a_in     (data_in[32*DW +: DW]),
        .a_in_idx (index_in[32*IW +: IW]),
        .b_in     (data_in[33*DW +: DW]),
        .b_in_idx (index_in[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[32*DW +: DW]),
        .a_out_idx(index_out_10[32*IW +: IW]),
        .b_out    (layer_out_10[33*DW +: DW]),
        .b_out_idx(index_out_10[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_17 (
        .a_in     (data_in[34*DW +: DW]),
        .a_in_idx (index_in[34*IW +: IW]),
        .b_in     (data_in[35*DW +: DW]),
        .b_in_idx (index_in[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[34*DW +: DW]),
        .a_out_idx(index_out_10[34*IW +: IW]),
        .b_out    (layer_out_10[35*DW +: DW]),
        .b_out_idx(index_out_10[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_18 (
        .a_in     (data_in[36*DW +: DW]),
        .a_in_idx (index_in[36*IW +: IW]),
        .b_in     (data_in[37*DW +: DW]),
        .b_in_idx (index_in[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[36*DW +: DW]),
        .a_out_idx(index_out_10[36*IW +: IW]),
        .b_out    (layer_out_10[37*DW +: DW]),
        .b_out_idx(index_out_10[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_19 (
        .a_in     (data_in[38*DW +: DW]),
        .a_in_idx (index_in[38*IW +: IW]),
        .b_in     (data_in[39*DW +: DW]),
        .b_in_idx (index_in[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[38*DW +: DW]),
        .a_out_idx(index_out_10[38*IW +: IW]),
        .b_out    (layer_out_10[39*DW +: DW]),
        .b_out_idx(index_out_10[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_20 (
        .a_in     (data_in[40*DW +: DW]),
        .a_in_idx (index_in[40*IW +: IW]),
        .b_in     (data_in[41*DW +: DW]),
        .b_in_idx (index_in[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[40*DW +: DW]),
        .a_out_idx(index_out_10[40*IW +: IW]),
        .b_out    (layer_out_10[41*DW +: DW]),
        .b_out_idx(index_out_10[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_21 (
        .a_in     (data_in[42*DW +: DW]),
        .a_in_idx (index_in[42*IW +: IW]),
        .b_in     (data_in[43*DW +: DW]),
        .b_in_idx (index_in[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[42*DW +: DW]),
        .a_out_idx(index_out_10[42*IW +: IW]),
        .b_out    (layer_out_10[43*DW +: DW]),
        .b_out_idx(index_out_10[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_22 (
        .a_in     (data_in[44*DW +: DW]),
        .a_in_idx (index_in[44*IW +: IW]),
        .b_in     (data_in[45*DW +: DW]),
        .b_in_idx (index_in[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[44*DW +: DW]),
        .a_out_idx(index_out_10[44*IW +: IW]),
        .b_out    (layer_out_10[45*DW +: DW]),
        .b_out_idx(index_out_10[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_23 (
        .a_in     (data_in[46*DW +: DW]),
        .a_in_idx (index_in[46*IW +: IW]),
        .b_in     (data_in[47*DW +: DW]),
        .b_in_idx (index_in[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[46*DW +: DW]),
        .a_out_idx(index_out_10[46*IW +: IW]),
        .b_out    (layer_out_10[47*DW +: DW]),
        .b_out_idx(index_out_10[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_24 (
        .a_in     (data_in[48*DW +: DW]),
        .a_in_idx (index_in[48*IW +: IW]),
        .b_in     (data_in[49*DW +: DW]),
        .b_in_idx (index_in[49*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[48*DW +: DW]),
        .a_out_idx(index_out_10[48*IW +: IW]),
        .b_out    (layer_out_10[49*DW +: DW]),
        .b_out_idx(index_out_10[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_25 (
        .a_in     (data_in[50*DW +: DW]),
        .a_in_idx (index_in[50*IW +: IW]),
        .b_in     (data_in[51*DW +: DW]),
        .b_in_idx (index_in[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[50*DW +: DW]),
        .a_out_idx(index_out_10[50*IW +: IW]),
        .b_out    (layer_out_10[51*DW +: DW]),
        .b_out_idx(index_out_10[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_26 (
        .a_in     (data_in[52*DW +: DW]),
        .a_in_idx (index_in[52*IW +: IW]),
        .b_in     (data_in[53*DW +: DW]),
        .b_in_idx (index_in[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[52*DW +: DW]),
        .a_out_idx(index_out_10[52*IW +: IW]),
        .b_out    (layer_out_10[53*DW +: DW]),
        .b_out_idx(index_out_10[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_27 (
        .a_in     (data_in[54*DW +: DW]),
        .a_in_idx (index_in[54*IW +: IW]),
        .b_in     (data_in[55*DW +: DW]),
        .b_in_idx (index_in[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[54*DW +: DW]),
        .a_out_idx(index_out_10[54*IW +: IW]),
        .b_out    (layer_out_10[55*DW +: DW]),
        .b_out_idx(index_out_10[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_28 (
        .a_in     (data_in[56*DW +: DW]),
        .a_in_idx (index_in[56*IW +: IW]),
        .b_in     (data_in[57*DW +: DW]),
        .b_in_idx (index_in[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[56*DW +: DW]),
        .a_out_idx(index_out_10[56*IW +: IW]),
        .b_out    (layer_out_10[57*DW +: DW]),
        .b_out_idx(index_out_10[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_29 (
        .a_in     (data_in[58*DW +: DW]),
        .a_in_idx (index_in[58*IW +: IW]),
        .b_in     (data_in[59*DW +: DW]),
        .b_in_idx (index_in[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[58*DW +: DW]),
        .a_out_idx(index_out_10[58*IW +: IW]),
        .b_out    (layer_out_10[59*DW +: DW]),
        .b_out_idx(index_out_10[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_30 (
        .a_in     (data_in[60*DW +: DW]),
        .a_in_idx (index_in[60*IW +: IW]),
        .b_in     (data_in[61*DW +: DW]),
        .b_in_idx (index_in[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[60*DW +: DW]),
        .a_out_idx(index_out_10[60*IW +: IW]),
        .b_out    (layer_out_10[61*DW +: DW]),
        .b_out_idx(index_out_10[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_31 (
        .a_in     (data_in[62*DW +: DW]),
        .a_in_idx (index_in[62*IW +: IW]),
        .b_in     (data_in[63*DW +: DW]),
        .b_in_idx (index_in[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_10[62*DW +: DW]),
        .a_out_idx(index_out_10[62*IW +: IW]),
        .b_out    (layer_out_10[63*DW +: DW]),
        .b_out_idx(index_out_10[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 11
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_0 (
        .a_in     (layer_out_10[0*DW +: DW]),
        .a_in_idx (index_out_10[0*IW +: IW]),
        .b_in     (layer_out_10[16*DW +: DW]),
        .b_in_idx (index_out_10[16*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[0*DW +: DW]),
        .a_out_idx(index_out_11[0*IW +: IW]),
        .b_out    (layer_out_11[16*DW +: DW]),
        .b_out_idx(index_out_11[16*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_1 (
        .a_in     (layer_out_10[1*DW +: DW]),
        .a_in_idx (index_out_10[1*IW +: IW]),
        .b_in     (layer_out_10[17*DW +: DW]),
        .b_in_idx (index_out_10[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[1*DW +: DW]),
        .a_out_idx(index_out_11[1*IW +: IW]),
        .b_out    (layer_out_11[17*DW +: DW]),
        .b_out_idx(index_out_11[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_2 (
        .a_in     (layer_out_10[2*DW +: DW]),
        .a_in_idx (index_out_10[2*IW +: IW]),
        .b_in     (layer_out_10[18*DW +: DW]),
        .b_in_idx (index_out_10[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[2*DW +: DW]),
        .a_out_idx(index_out_11[2*IW +: IW]),
        .b_out    (layer_out_11[18*DW +: DW]),
        .b_out_idx(index_out_11[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_3 (
        .a_in     (layer_out_10[3*DW +: DW]),
        .a_in_idx (index_out_10[3*IW +: IW]),
        .b_in     (layer_out_10[19*DW +: DW]),
        .b_in_idx (index_out_10[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[3*DW +: DW]),
        .a_out_idx(index_out_11[3*IW +: IW]),
        .b_out    (layer_out_11[19*DW +: DW]),
        .b_out_idx(index_out_11[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_4 (
        .a_in     (layer_out_10[4*DW +: DW]),
        .a_in_idx (index_out_10[4*IW +: IW]),
        .b_in     (layer_out_10[20*DW +: DW]),
        .b_in_idx (index_out_10[20*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[4*DW +: DW]),
        .a_out_idx(index_out_11[4*IW +: IW]),
        .b_out    (layer_out_11[20*DW +: DW]),
        .b_out_idx(index_out_11[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_5 (
        .a_in     (layer_out_10[5*DW +: DW]),
        .a_in_idx (index_out_10[5*IW +: IW]),
        .b_in     (layer_out_10[21*DW +: DW]),
        .b_in_idx (index_out_10[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[5*DW +: DW]),
        .a_out_idx(index_out_11[5*IW +: IW]),
        .b_out    (layer_out_11[21*DW +: DW]),
        .b_out_idx(index_out_11[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_6 (
        .a_in     (layer_out_10[6*DW +: DW]),
        .a_in_idx (index_out_10[6*IW +: IW]),
        .b_in     (layer_out_10[22*DW +: DW]),
        .b_in_idx (index_out_10[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[6*DW +: DW]),
        .a_out_idx(index_out_11[6*IW +: IW]),
        .b_out    (layer_out_11[22*DW +: DW]),
        .b_out_idx(index_out_11[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_7 (
        .a_in     (layer_out_10[7*DW +: DW]),
        .a_in_idx (index_out_10[7*IW +: IW]),
        .b_in     (layer_out_10[23*DW +: DW]),
        .b_in_idx (index_out_10[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[7*DW +: DW]),
        .a_out_idx(index_out_11[7*IW +: IW]),
        .b_out    (layer_out_11[23*DW +: DW]),
        .b_out_idx(index_out_11[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_8 (
        .a_in     (layer_out_10[8*DW +: DW]),
        .a_in_idx (index_out_10[8*IW +: IW]),
        .b_in     (layer_out_10[24*DW +: DW]),
        .b_in_idx (index_out_10[24*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[8*DW +: DW]),
        .a_out_idx(index_out_11[8*IW +: IW]),
        .b_out    (layer_out_11[24*DW +: DW]),
        .b_out_idx(index_out_11[24*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_9 (
        .a_in     (layer_out_10[9*DW +: DW]),
        .a_in_idx (index_out_10[9*IW +: IW]),
        .b_in     (layer_out_10[25*DW +: DW]),
        .b_in_idx (index_out_10[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[9*DW +: DW]),
        .a_out_idx(index_out_11[9*IW +: IW]),
        .b_out    (layer_out_11[25*DW +: DW]),
        .b_out_idx(index_out_11[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_10 (
        .a_in     (layer_out_10[10*DW +: DW]),
        .a_in_idx (index_out_10[10*IW +: IW]),
        .b_in     (layer_out_10[26*DW +: DW]),
        .b_in_idx (index_out_10[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[10*DW +: DW]),
        .a_out_idx(index_out_11[10*IW +: IW]),
        .b_out    (layer_out_11[26*DW +: DW]),
        .b_out_idx(index_out_11[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_11 (
        .a_in     (layer_out_10[11*DW +: DW]),
        .a_in_idx (index_out_10[11*IW +: IW]),
        .b_in     (layer_out_10[27*DW +: DW]),
        .b_in_idx (index_out_10[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[11*DW +: DW]),
        .a_out_idx(index_out_11[11*IW +: IW]),
        .b_out    (layer_out_11[27*DW +: DW]),
        .b_out_idx(index_out_11[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_12 (
        .a_in     (layer_out_10[12*DW +: DW]),
        .a_in_idx (index_out_10[12*IW +: IW]),
        .b_in     (layer_out_10[28*DW +: DW]),
        .b_in_idx (index_out_10[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[12*DW +: DW]),
        .a_out_idx(index_out_11[12*IW +: IW]),
        .b_out    (layer_out_11[28*DW +: DW]),
        .b_out_idx(index_out_11[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_13 (
        .a_in     (layer_out_10[13*DW +: DW]),
        .a_in_idx (index_out_10[13*IW +: IW]),
        .b_in     (layer_out_10[29*DW +: DW]),
        .b_in_idx (index_out_10[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[13*DW +: DW]),
        .a_out_idx(index_out_11[13*IW +: IW]),
        .b_out    (layer_out_11[29*DW +: DW]),
        .b_out_idx(index_out_11[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_14 (
        .a_in     (layer_out_10[14*DW +: DW]),
        .a_in_idx (index_out_10[14*IW +: IW]),
        .b_in     (layer_out_10[30*DW +: DW]),
        .b_in_idx (index_out_10[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[14*DW +: DW]),
        .a_out_idx(index_out_11[14*IW +: IW]),
        .b_out    (layer_out_11[30*DW +: DW]),
        .b_out_idx(index_out_11[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_15 (
        .a_in     (layer_out_10[15*DW +: DW]),
        .a_in_idx (index_out_10[15*IW +: IW]),
        .b_in     (layer_out_10[31*DW +: DW]),
        .b_in_idx (index_out_10[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_11[15*DW +: DW]),
        .a_out_idx(index_out_11[15*IW +: IW]),
        .b_out    (layer_out_11[31*DW +: DW]),
        .b_out_idx(index_out_11[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_16 (
        .a_in     (layer_out_10[32*DW +: DW]),
        .a_in_idx (index_out_10[32*IW +: IW]),
        .b_in     (layer_out_10[48*DW +: DW]),
        .b_in_idx (index_out_10[48*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[32*DW +: DW]),
        .a_out_idx(index_out_11[32*IW +: IW]),
        .b_out    (layer_out_11[48*DW +: DW]),
        .b_out_idx(index_out_11[48*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_17 (
        .a_in     (layer_out_10[33*DW +: DW]),
        .a_in_idx (index_out_10[33*IW +: IW]),
        .b_in     (layer_out_10[49*DW +: DW]),
        .b_in_idx (index_out_10[49*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[33*DW +: DW]),
        .a_out_idx(index_out_11[33*IW +: IW]),
        .b_out    (layer_out_11[49*DW +: DW]),
        .b_out_idx(index_out_11[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_18 (
        .a_in     (layer_out_10[34*DW +: DW]),
        .a_in_idx (index_out_10[34*IW +: IW]),
        .b_in     (layer_out_10[50*DW +: DW]),
        .b_in_idx (index_out_10[50*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[34*DW +: DW]),
        .a_out_idx(index_out_11[34*IW +: IW]),
        .b_out    (layer_out_11[50*DW +: DW]),
        .b_out_idx(index_out_11[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_19 (
        .a_in     (layer_out_10[35*DW +: DW]),
        .a_in_idx (index_out_10[35*IW +: IW]),
        .b_in     (layer_out_10[51*DW +: DW]),
        .b_in_idx (index_out_10[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[35*DW +: DW]),
        .a_out_idx(index_out_11[35*IW +: IW]),
        .b_out    (layer_out_11[51*DW +: DW]),
        .b_out_idx(index_out_11[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_20 (
        .a_in     (layer_out_10[36*DW +: DW]),
        .a_in_idx (index_out_10[36*IW +: IW]),
        .b_in     (layer_out_10[52*DW +: DW]),
        .b_in_idx (index_out_10[52*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[36*DW +: DW]),
        .a_out_idx(index_out_11[36*IW +: IW]),
        .b_out    (layer_out_11[52*DW +: DW]),
        .b_out_idx(index_out_11[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_21 (
        .a_in     (layer_out_10[37*DW +: DW]),
        .a_in_idx (index_out_10[37*IW +: IW]),
        .b_in     (layer_out_10[53*DW +: DW]),
        .b_in_idx (index_out_10[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[37*DW +: DW]),
        .a_out_idx(index_out_11[37*IW +: IW]),
        .b_out    (layer_out_11[53*DW +: DW]),
        .b_out_idx(index_out_11[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_22 (
        .a_in     (layer_out_10[38*DW +: DW]),
        .a_in_idx (index_out_10[38*IW +: IW]),
        .b_in     (layer_out_10[54*DW +: DW]),
        .b_in_idx (index_out_10[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[38*DW +: DW]),
        .a_out_idx(index_out_11[38*IW +: IW]),
        .b_out    (layer_out_11[54*DW +: DW]),
        .b_out_idx(index_out_11[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_23 (
        .a_in     (layer_out_10[39*DW +: DW]),
        .a_in_idx (index_out_10[39*IW +: IW]),
        .b_in     (layer_out_10[55*DW +: DW]),
        .b_in_idx (index_out_10[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[39*DW +: DW]),
        .a_out_idx(index_out_11[39*IW +: IW]),
        .b_out    (layer_out_11[55*DW +: DW]),
        .b_out_idx(index_out_11[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_24 (
        .a_in     (layer_out_10[40*DW +: DW]),
        .a_in_idx (index_out_10[40*IW +: IW]),
        .b_in     (layer_out_10[56*DW +: DW]),
        .b_in_idx (index_out_10[56*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[40*DW +: DW]),
        .a_out_idx(index_out_11[40*IW +: IW]),
        .b_out    (layer_out_11[56*DW +: DW]),
        .b_out_idx(index_out_11[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_25 (
        .a_in     (layer_out_10[41*DW +: DW]),
        .a_in_idx (index_out_10[41*IW +: IW]),
        .b_in     (layer_out_10[57*DW +: DW]),
        .b_in_idx (index_out_10[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[41*DW +: DW]),
        .a_out_idx(index_out_11[41*IW +: IW]),
        .b_out    (layer_out_11[57*DW +: DW]),
        .b_out_idx(index_out_11[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_26 (
        .a_in     (layer_out_10[42*DW +: DW]),
        .a_in_idx (index_out_10[42*IW +: IW]),
        .b_in     (layer_out_10[58*DW +: DW]),
        .b_in_idx (index_out_10[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[42*DW +: DW]),
        .a_out_idx(index_out_11[42*IW +: IW]),
        .b_out    (layer_out_11[58*DW +: DW]),
        .b_out_idx(index_out_11[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_27 (
        .a_in     (layer_out_10[43*DW +: DW]),
        .a_in_idx (index_out_10[43*IW +: IW]),
        .b_in     (layer_out_10[59*DW +: DW]),
        .b_in_idx (index_out_10[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[43*DW +: DW]),
        .a_out_idx(index_out_11[43*IW +: IW]),
        .b_out    (layer_out_11[59*DW +: DW]),
        .b_out_idx(index_out_11[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_28 (
        .a_in     (layer_out_10[44*DW +: DW]),
        .a_in_idx (index_out_10[44*IW +: IW]),
        .b_in     (layer_out_10[60*DW +: DW]),
        .b_in_idx (index_out_10[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[44*DW +: DW]),
        .a_out_idx(index_out_11[44*IW +: IW]),
        .b_out    (layer_out_11[60*DW +: DW]),
        .b_out_idx(index_out_11[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_29 (
        .a_in     (layer_out_10[45*DW +: DW]),
        .a_in_idx (index_out_10[45*IW +: IW]),
        .b_in     (layer_out_10[61*DW +: DW]),
        .b_in_idx (index_out_10[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[45*DW +: DW]),
        .a_out_idx(index_out_11[45*IW +: IW]),
        .b_out    (layer_out_11[61*DW +: DW]),
        .b_out_idx(index_out_11[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_30 (
        .a_in     (layer_out_10[46*DW +: DW]),
        .a_in_idx (index_out_10[46*IW +: IW]),
        .b_in     (layer_out_10[62*DW +: DW]),
        .b_in_idx (index_out_10[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[46*DW +: DW]),
        .a_out_idx(index_out_11[46*IW +: IW]),
        .b_out    (layer_out_11[62*DW +: DW]),
        .b_out_idx(index_out_11[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_11_31 (
        .a_in     (layer_out_10[47*DW +: DW]),
        .a_in_idx (index_out_10[47*IW +: IW]),
        .b_in     (layer_out_10[63*DW +: DW]),
        .b_in_idx (index_out_10[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_11[47*DW +: DW]),
        .a_out_idx(index_out_11[47*IW +: IW]),
        .b_out    (layer_out_11[63*DW +: DW]),
        .b_out_idx(index_out_11[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 12
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_0 (
        .a_in     (layer_out_11[0*DW +: DW]),
        .a_in_idx (index_out_11[0*IW +: IW]),
        .b_in     (layer_out_11[8*DW +: DW]),
        .b_in_idx (index_out_11[8*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[0*DW +: DW]),
        .a_out_idx(index_out_12[0*IW +: IW]),
        .b_out    (layer_out_12[8*DW +: DW]),
        .b_out_idx(index_out_12[8*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_1 (
        .a_in     (layer_out_11[1*DW +: DW]),
        .a_in_idx (index_out_11[1*IW +: IW]),
        .b_in     (layer_out_11[9*DW +: DW]),
        .b_in_idx (index_out_11[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[1*DW +: DW]),
        .a_out_idx(index_out_12[1*IW +: IW]),
        .b_out    (layer_out_12[9*DW +: DW]),
        .b_out_idx(index_out_12[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_2 (
        .a_in     (layer_out_11[2*DW +: DW]),
        .a_in_idx (index_out_11[2*IW +: IW]),
        .b_in     (layer_out_11[10*DW +: DW]),
        .b_in_idx (index_out_11[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[2*DW +: DW]),
        .a_out_idx(index_out_12[2*IW +: IW]),
        .b_out    (layer_out_12[10*DW +: DW]),
        .b_out_idx(index_out_12[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_3 (
        .a_in     (layer_out_11[3*DW +: DW]),
        .a_in_idx (index_out_11[3*IW +: IW]),
        .b_in     (layer_out_11[11*DW +: DW]),
        .b_in_idx (index_out_11[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[3*DW +: DW]),
        .a_out_idx(index_out_12[3*IW +: IW]),
        .b_out    (layer_out_12[11*DW +: DW]),
        .b_out_idx(index_out_12[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_4 (
        .a_in     (layer_out_11[4*DW +: DW]),
        .a_in_idx (index_out_11[4*IW +: IW]),
        .b_in     (layer_out_11[12*DW +: DW]),
        .b_in_idx (index_out_11[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[4*DW +: DW]),
        .a_out_idx(index_out_12[4*IW +: IW]),
        .b_out    (layer_out_12[12*DW +: DW]),
        .b_out_idx(index_out_12[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_5 (
        .a_in     (layer_out_11[5*DW +: DW]),
        .a_in_idx (index_out_11[5*IW +: IW]),
        .b_in     (layer_out_11[13*DW +: DW]),
        .b_in_idx (index_out_11[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[5*DW +: DW]),
        .a_out_idx(index_out_12[5*IW +: IW]),
        .b_out    (layer_out_12[13*DW +: DW]),
        .b_out_idx(index_out_12[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_6 (
        .a_in     (layer_out_11[6*DW +: DW]),
        .a_in_idx (index_out_11[6*IW +: IW]),
        .b_in     (layer_out_11[14*DW +: DW]),
        .b_in_idx (index_out_11[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[6*DW +: DW]),
        .a_out_idx(index_out_12[6*IW +: IW]),
        .b_out    (layer_out_12[14*DW +: DW]),
        .b_out_idx(index_out_12[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_7 (
        .a_in     (layer_out_11[7*DW +: DW]),
        .a_in_idx (index_out_11[7*IW +: IW]),
        .b_in     (layer_out_11[15*DW +: DW]),
        .b_in_idx (index_out_11[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[7*DW +: DW]),
        .a_out_idx(index_out_12[7*IW +: IW]),
        .b_out    (layer_out_12[15*DW +: DW]),
        .b_out_idx(index_out_12[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_8 (
        .a_in     (layer_out_11[16*DW +: DW]),
        .a_in_idx (index_out_11[16*IW +: IW]),
        .b_in     (layer_out_11[24*DW +: DW]),
        .b_in_idx (index_out_11[24*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[16*DW +: DW]),
        .a_out_idx(index_out_12[16*IW +: IW]),
        .b_out    (layer_out_12[24*DW +: DW]),
        .b_out_idx(index_out_12[24*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_9 (
        .a_in     (layer_out_11[17*DW +: DW]),
        .a_in_idx (index_out_11[17*IW +: IW]),
        .b_in     (layer_out_11[25*DW +: DW]),
        .b_in_idx (index_out_11[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[17*DW +: DW]),
        .a_out_idx(index_out_12[17*IW +: IW]),
        .b_out    (layer_out_12[25*DW +: DW]),
        .b_out_idx(index_out_12[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_10 (
        .a_in     (layer_out_11[18*DW +: DW]),
        .a_in_idx (index_out_11[18*IW +: IW]),
        .b_in     (layer_out_11[26*DW +: DW]),
        .b_in_idx (index_out_11[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[18*DW +: DW]),
        .a_out_idx(index_out_12[18*IW +: IW]),
        .b_out    (layer_out_12[26*DW +: DW]),
        .b_out_idx(index_out_12[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_11 (
        .a_in     (layer_out_11[19*DW +: DW]),
        .a_in_idx (index_out_11[19*IW +: IW]),
        .b_in     (layer_out_11[27*DW +: DW]),
        .b_in_idx (index_out_11[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[19*DW +: DW]),
        .a_out_idx(index_out_12[19*IW +: IW]),
        .b_out    (layer_out_12[27*DW +: DW]),
        .b_out_idx(index_out_12[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_12 (
        .a_in     (layer_out_11[20*DW +: DW]),
        .a_in_idx (index_out_11[20*IW +: IW]),
        .b_in     (layer_out_11[28*DW +: DW]),
        .b_in_idx (index_out_11[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[20*DW +: DW]),
        .a_out_idx(index_out_12[20*IW +: IW]),
        .b_out    (layer_out_12[28*DW +: DW]),
        .b_out_idx(index_out_12[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_13 (
        .a_in     (layer_out_11[21*DW +: DW]),
        .a_in_idx (index_out_11[21*IW +: IW]),
        .b_in     (layer_out_11[29*DW +: DW]),
        .b_in_idx (index_out_11[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[21*DW +: DW]),
        .a_out_idx(index_out_12[21*IW +: IW]),
        .b_out    (layer_out_12[29*DW +: DW]),
        .b_out_idx(index_out_12[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_14 (
        .a_in     (layer_out_11[22*DW +: DW]),
        .a_in_idx (index_out_11[22*IW +: IW]),
        .b_in     (layer_out_11[30*DW +: DW]),
        .b_in_idx (index_out_11[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[22*DW +: DW]),
        .a_out_idx(index_out_12[22*IW +: IW]),
        .b_out    (layer_out_12[30*DW +: DW]),
        .b_out_idx(index_out_12[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_15 (
        .a_in     (layer_out_11[23*DW +: DW]),
        .a_in_idx (index_out_11[23*IW +: IW]),
        .b_in     (layer_out_11[31*DW +: DW]),
        .b_in_idx (index_out_11[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_12[23*DW +: DW]),
        .a_out_idx(index_out_12[23*IW +: IW]),
        .b_out    (layer_out_12[31*DW +: DW]),
        .b_out_idx(index_out_12[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_16 (
        .a_in     (layer_out_11[32*DW +: DW]),
        .a_in_idx (index_out_11[32*IW +: IW]),
        .b_in     (layer_out_11[40*DW +: DW]),
        .b_in_idx (index_out_11[40*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[32*DW +: DW]),
        .a_out_idx(index_out_12[32*IW +: IW]),
        .b_out    (layer_out_12[40*DW +: DW]),
        .b_out_idx(index_out_12[40*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_17 (
        .a_in     (layer_out_11[33*DW +: DW]),
        .a_in_idx (index_out_11[33*IW +: IW]),
        .b_in     (layer_out_11[41*DW +: DW]),
        .b_in_idx (index_out_11[41*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[33*DW +: DW]),
        .a_out_idx(index_out_12[33*IW +: IW]),
        .b_out    (layer_out_12[41*DW +: DW]),
        .b_out_idx(index_out_12[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_18 (
        .a_in     (layer_out_11[34*DW +: DW]),
        .a_in_idx (index_out_11[34*IW +: IW]),
        .b_in     (layer_out_11[42*DW +: DW]),
        .b_in_idx (index_out_11[42*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[34*DW +: DW]),
        .a_out_idx(index_out_12[34*IW +: IW]),
        .b_out    (layer_out_12[42*DW +: DW]),
        .b_out_idx(index_out_12[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_19 (
        .a_in     (layer_out_11[35*DW +: DW]),
        .a_in_idx (index_out_11[35*IW +: IW]),
        .b_in     (layer_out_11[43*DW +: DW]),
        .b_in_idx (index_out_11[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[35*DW +: DW]),
        .a_out_idx(index_out_12[35*IW +: IW]),
        .b_out    (layer_out_12[43*DW +: DW]),
        .b_out_idx(index_out_12[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_20 (
        .a_in     (layer_out_11[36*DW +: DW]),
        .a_in_idx (index_out_11[36*IW +: IW]),
        .b_in     (layer_out_11[44*DW +: DW]),
        .b_in_idx (index_out_11[44*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[36*DW +: DW]),
        .a_out_idx(index_out_12[36*IW +: IW]),
        .b_out    (layer_out_12[44*DW +: DW]),
        .b_out_idx(index_out_12[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_21 (
        .a_in     (layer_out_11[37*DW +: DW]),
        .a_in_idx (index_out_11[37*IW +: IW]),
        .b_in     (layer_out_11[45*DW +: DW]),
        .b_in_idx (index_out_11[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[37*DW +: DW]),
        .a_out_idx(index_out_12[37*IW +: IW]),
        .b_out    (layer_out_12[45*DW +: DW]),
        .b_out_idx(index_out_12[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_22 (
        .a_in     (layer_out_11[38*DW +: DW]),
        .a_in_idx (index_out_11[38*IW +: IW]),
        .b_in     (layer_out_11[46*DW +: DW]),
        .b_in_idx (index_out_11[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[38*DW +: DW]),
        .a_out_idx(index_out_12[38*IW +: IW]),
        .b_out    (layer_out_12[46*DW +: DW]),
        .b_out_idx(index_out_12[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_23 (
        .a_in     (layer_out_11[39*DW +: DW]),
        .a_in_idx (index_out_11[39*IW +: IW]),
        .b_in     (layer_out_11[47*DW +: DW]),
        .b_in_idx (index_out_11[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[39*DW +: DW]),
        .a_out_idx(index_out_12[39*IW +: IW]),
        .b_out    (layer_out_12[47*DW +: DW]),
        .b_out_idx(index_out_12[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_24 (
        .a_in     (layer_out_11[48*DW +: DW]),
        .a_in_idx (index_out_11[48*IW +: IW]),
        .b_in     (layer_out_11[56*DW +: DW]),
        .b_in_idx (index_out_11[56*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[48*DW +: DW]),
        .a_out_idx(index_out_12[48*IW +: IW]),
        .b_out    (layer_out_12[56*DW +: DW]),
        .b_out_idx(index_out_12[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_25 (
        .a_in     (layer_out_11[49*DW +: DW]),
        .a_in_idx (index_out_11[49*IW +: IW]),
        .b_in     (layer_out_11[57*DW +: DW]),
        .b_in_idx (index_out_11[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[49*DW +: DW]),
        .a_out_idx(index_out_12[49*IW +: IW]),
        .b_out    (layer_out_12[57*DW +: DW]),
        .b_out_idx(index_out_12[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_26 (
        .a_in     (layer_out_11[50*DW +: DW]),
        .a_in_idx (index_out_11[50*IW +: IW]),
        .b_in     (layer_out_11[58*DW +: DW]),
        .b_in_idx (index_out_11[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[50*DW +: DW]),
        .a_out_idx(index_out_12[50*IW +: IW]),
        .b_out    (layer_out_12[58*DW +: DW]),
        .b_out_idx(index_out_12[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_27 (
        .a_in     (layer_out_11[51*DW +: DW]),
        .a_in_idx (index_out_11[51*IW +: IW]),
        .b_in     (layer_out_11[59*DW +: DW]),
        .b_in_idx (index_out_11[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[51*DW +: DW]),
        .a_out_idx(index_out_12[51*IW +: IW]),
        .b_out    (layer_out_12[59*DW +: DW]),
        .b_out_idx(index_out_12[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_28 (
        .a_in     (layer_out_11[52*DW +: DW]),
        .a_in_idx (index_out_11[52*IW +: IW]),
        .b_in     (layer_out_11[60*DW +: DW]),
        .b_in_idx (index_out_11[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[52*DW +: DW]),
        .a_out_idx(index_out_12[52*IW +: IW]),
        .b_out    (layer_out_12[60*DW +: DW]),
        .b_out_idx(index_out_12[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_29 (
        .a_in     (layer_out_11[53*DW +: DW]),
        .a_in_idx (index_out_11[53*IW +: IW]),
        .b_in     (layer_out_11[61*DW +: DW]),
        .b_in_idx (index_out_11[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[53*DW +: DW]),
        .a_out_idx(index_out_12[53*IW +: IW]),
        .b_out    (layer_out_12[61*DW +: DW]),
        .b_out_idx(index_out_12[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_30 (
        .a_in     (layer_out_11[54*DW +: DW]),
        .a_in_idx (index_out_11[54*IW +: IW]),
        .b_in     (layer_out_11[62*DW +: DW]),
        .b_in_idx (index_out_11[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[54*DW +: DW]),
        .a_out_idx(index_out_12[54*IW +: IW]),
        .b_out    (layer_out_12[62*DW +: DW]),
        .b_out_idx(index_out_12[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_12_31 (
        .a_in     (layer_out_11[55*DW +: DW]),
        .a_in_idx (index_out_11[55*IW +: IW]),
        .b_in     (layer_out_11[63*DW +: DW]),
        .b_in_idx (index_out_11[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_12[55*DW +: DW]),
        .a_out_idx(index_out_12[55*IW +: IW]),
        .b_out    (layer_out_12[63*DW +: DW]),
        .b_out_idx(index_out_12[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 13
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_0 (
        .a_in     (layer_out_12[0*DW +: DW]),
        .a_in_idx (index_out_12[0*IW +: IW]),
        .b_in     (layer_out_12[4*DW +: DW]),
        .b_in_idx (index_out_12[4*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[0*DW +: DW]),
        .a_out_idx(index_out_13[0*IW +: IW]),
        .b_out    (layer_out_13[4*DW +: DW]),
        .b_out_idx(index_out_13[4*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_1 (
        .a_in     (layer_out_12[1*DW +: DW]),
        .a_in_idx (index_out_12[1*IW +: IW]),
        .b_in     (layer_out_12[5*DW +: DW]),
        .b_in_idx (index_out_12[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[1*DW +: DW]),
        .a_out_idx(index_out_13[1*IW +: IW]),
        .b_out    (layer_out_13[5*DW +: DW]),
        .b_out_idx(index_out_13[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_2 (
        .a_in     (layer_out_12[2*DW +: DW]),
        .a_in_idx (index_out_12[2*IW +: IW]),
        .b_in     (layer_out_12[6*DW +: DW]),
        .b_in_idx (index_out_12[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[2*DW +: DW]),
        .a_out_idx(index_out_13[2*IW +: IW]),
        .b_out    (layer_out_13[6*DW +: DW]),
        .b_out_idx(index_out_13[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_3 (
        .a_in     (layer_out_12[3*DW +: DW]),
        .a_in_idx (index_out_12[3*IW +: IW]),
        .b_in     (layer_out_12[7*DW +: DW]),
        .b_in_idx (index_out_12[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[3*DW +: DW]),
        .a_out_idx(index_out_13[3*IW +: IW]),
        .b_out    (layer_out_13[7*DW +: DW]),
        .b_out_idx(index_out_13[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_4 (
        .a_in     (layer_out_12[8*DW +: DW]),
        .a_in_idx (index_out_12[8*IW +: IW]),
        .b_in     (layer_out_12[12*DW +: DW]),
        .b_in_idx (index_out_12[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[8*DW +: DW]),
        .a_out_idx(index_out_13[8*IW +: IW]),
        .b_out    (layer_out_13[12*DW +: DW]),
        .b_out_idx(index_out_13[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_5 (
        .a_in     (layer_out_12[9*DW +: DW]),
        .a_in_idx (index_out_12[9*IW +: IW]),
        .b_in     (layer_out_12[13*DW +: DW]),
        .b_in_idx (index_out_12[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[9*DW +: DW]),
        .a_out_idx(index_out_13[9*IW +: IW]),
        .b_out    (layer_out_13[13*DW +: DW]),
        .b_out_idx(index_out_13[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_6 (
        .a_in     (layer_out_12[10*DW +: DW]),
        .a_in_idx (index_out_12[10*IW +: IW]),
        .b_in     (layer_out_12[14*DW +: DW]),
        .b_in_idx (index_out_12[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[10*DW +: DW]),
        .a_out_idx(index_out_13[10*IW +: IW]),
        .b_out    (layer_out_13[14*DW +: DW]),
        .b_out_idx(index_out_13[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_7 (
        .a_in     (layer_out_12[11*DW +: DW]),
        .a_in_idx (index_out_12[11*IW +: IW]),
        .b_in     (layer_out_12[15*DW +: DW]),
        .b_in_idx (index_out_12[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[11*DW +: DW]),
        .a_out_idx(index_out_13[11*IW +: IW]),
        .b_out    (layer_out_13[15*DW +: DW]),
        .b_out_idx(index_out_13[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_8 (
        .a_in     (layer_out_12[16*DW +: DW]),
        .a_in_idx (index_out_12[16*IW +: IW]),
        .b_in     (layer_out_12[20*DW +: DW]),
        .b_in_idx (index_out_12[20*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[16*DW +: DW]),
        .a_out_idx(index_out_13[16*IW +: IW]),
        .b_out    (layer_out_13[20*DW +: DW]),
        .b_out_idx(index_out_13[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_9 (
        .a_in     (layer_out_12[17*DW +: DW]),
        .a_in_idx (index_out_12[17*IW +: IW]),
        .b_in     (layer_out_12[21*DW +: DW]),
        .b_in_idx (index_out_12[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[17*DW +: DW]),
        .a_out_idx(index_out_13[17*IW +: IW]),
        .b_out    (layer_out_13[21*DW +: DW]),
        .b_out_idx(index_out_13[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_10 (
        .a_in     (layer_out_12[18*DW +: DW]),
        .a_in_idx (index_out_12[18*IW +: IW]),
        .b_in     (layer_out_12[22*DW +: DW]),
        .b_in_idx (index_out_12[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[18*DW +: DW]),
        .a_out_idx(index_out_13[18*IW +: IW]),
        .b_out    (layer_out_13[22*DW +: DW]),
        .b_out_idx(index_out_13[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_11 (
        .a_in     (layer_out_12[19*DW +: DW]),
        .a_in_idx (index_out_12[19*IW +: IW]),
        .b_in     (layer_out_12[23*DW +: DW]),
        .b_in_idx (index_out_12[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[19*DW +: DW]),
        .a_out_idx(index_out_13[19*IW +: IW]),
        .b_out    (layer_out_13[23*DW +: DW]),
        .b_out_idx(index_out_13[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_12 (
        .a_in     (layer_out_12[24*DW +: DW]),
        .a_in_idx (index_out_12[24*IW +: IW]),
        .b_in     (layer_out_12[28*DW +: DW]),
        .b_in_idx (index_out_12[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[24*DW +: DW]),
        .a_out_idx(index_out_13[24*IW +: IW]),
        .b_out    (layer_out_13[28*DW +: DW]),
        .b_out_idx(index_out_13[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_13 (
        .a_in     (layer_out_12[25*DW +: DW]),
        .a_in_idx (index_out_12[25*IW +: IW]),
        .b_in     (layer_out_12[29*DW +: DW]),
        .b_in_idx (index_out_12[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[25*DW +: DW]),
        .a_out_idx(index_out_13[25*IW +: IW]),
        .b_out    (layer_out_13[29*DW +: DW]),
        .b_out_idx(index_out_13[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_14 (
        .a_in     (layer_out_12[26*DW +: DW]),
        .a_in_idx (index_out_12[26*IW +: IW]),
        .b_in     (layer_out_12[30*DW +: DW]),
        .b_in_idx (index_out_12[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[26*DW +: DW]),
        .a_out_idx(index_out_13[26*IW +: IW]),
        .b_out    (layer_out_13[30*DW +: DW]),
        .b_out_idx(index_out_13[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_15 (
        .a_in     (layer_out_12[27*DW +: DW]),
        .a_in_idx (index_out_12[27*IW +: IW]),
        .b_in     (layer_out_12[31*DW +: DW]),
        .b_in_idx (index_out_12[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_13[27*DW +: DW]),
        .a_out_idx(index_out_13[27*IW +: IW]),
        .b_out    (layer_out_13[31*DW +: DW]),
        .b_out_idx(index_out_13[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_16 (
        .a_in     (layer_out_12[32*DW +: DW]),
        .a_in_idx (index_out_12[32*IW +: IW]),
        .b_in     (layer_out_12[36*DW +: DW]),
        .b_in_idx (index_out_12[36*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[32*DW +: DW]),
        .a_out_idx(index_out_13[32*IW +: IW]),
        .b_out    (layer_out_13[36*DW +: DW]),
        .b_out_idx(index_out_13[36*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_17 (
        .a_in     (layer_out_12[33*DW +: DW]),
        .a_in_idx (index_out_12[33*IW +: IW]),
        .b_in     (layer_out_12[37*DW +: DW]),
        .b_in_idx (index_out_12[37*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[33*DW +: DW]),
        .a_out_idx(index_out_13[33*IW +: IW]),
        .b_out    (layer_out_13[37*DW +: DW]),
        .b_out_idx(index_out_13[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_18 (
        .a_in     (layer_out_12[34*DW +: DW]),
        .a_in_idx (index_out_12[34*IW +: IW]),
        .b_in     (layer_out_12[38*DW +: DW]),
        .b_in_idx (index_out_12[38*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[34*DW +: DW]),
        .a_out_idx(index_out_13[34*IW +: IW]),
        .b_out    (layer_out_13[38*DW +: DW]),
        .b_out_idx(index_out_13[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_19 (
        .a_in     (layer_out_12[35*DW +: DW]),
        .a_in_idx (index_out_12[35*IW +: IW]),
        .b_in     (layer_out_12[39*DW +: DW]),
        .b_in_idx (index_out_12[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[35*DW +: DW]),
        .a_out_idx(index_out_13[35*IW +: IW]),
        .b_out    (layer_out_13[39*DW +: DW]),
        .b_out_idx(index_out_13[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_20 (
        .a_in     (layer_out_12[40*DW +: DW]),
        .a_in_idx (index_out_12[40*IW +: IW]),
        .b_in     (layer_out_12[44*DW +: DW]),
        .b_in_idx (index_out_12[44*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[40*DW +: DW]),
        .a_out_idx(index_out_13[40*IW +: IW]),
        .b_out    (layer_out_13[44*DW +: DW]),
        .b_out_idx(index_out_13[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_21 (
        .a_in     (layer_out_12[41*DW +: DW]),
        .a_in_idx (index_out_12[41*IW +: IW]),
        .b_in     (layer_out_12[45*DW +: DW]),
        .b_in_idx (index_out_12[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[41*DW +: DW]),
        .a_out_idx(index_out_13[41*IW +: IW]),
        .b_out    (layer_out_13[45*DW +: DW]),
        .b_out_idx(index_out_13[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_22 (
        .a_in     (layer_out_12[42*DW +: DW]),
        .a_in_idx (index_out_12[42*IW +: IW]),
        .b_in     (layer_out_12[46*DW +: DW]),
        .b_in_idx (index_out_12[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[42*DW +: DW]),
        .a_out_idx(index_out_13[42*IW +: IW]),
        .b_out    (layer_out_13[46*DW +: DW]),
        .b_out_idx(index_out_13[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_23 (
        .a_in     (layer_out_12[43*DW +: DW]),
        .a_in_idx (index_out_12[43*IW +: IW]),
        .b_in     (layer_out_12[47*DW +: DW]),
        .b_in_idx (index_out_12[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[43*DW +: DW]),
        .a_out_idx(index_out_13[43*IW +: IW]),
        .b_out    (layer_out_13[47*DW +: DW]),
        .b_out_idx(index_out_13[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_24 (
        .a_in     (layer_out_12[48*DW +: DW]),
        .a_in_idx (index_out_12[48*IW +: IW]),
        .b_in     (layer_out_12[52*DW +: DW]),
        .b_in_idx (index_out_12[52*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[48*DW +: DW]),
        .a_out_idx(index_out_13[48*IW +: IW]),
        .b_out    (layer_out_13[52*DW +: DW]),
        .b_out_idx(index_out_13[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_25 (
        .a_in     (layer_out_12[49*DW +: DW]),
        .a_in_idx (index_out_12[49*IW +: IW]),
        .b_in     (layer_out_12[53*DW +: DW]),
        .b_in_idx (index_out_12[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[49*DW +: DW]),
        .a_out_idx(index_out_13[49*IW +: IW]),
        .b_out    (layer_out_13[53*DW +: DW]),
        .b_out_idx(index_out_13[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_26 (
        .a_in     (layer_out_12[50*DW +: DW]),
        .a_in_idx (index_out_12[50*IW +: IW]),
        .b_in     (layer_out_12[54*DW +: DW]),
        .b_in_idx (index_out_12[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[50*DW +: DW]),
        .a_out_idx(index_out_13[50*IW +: IW]),
        .b_out    (layer_out_13[54*DW +: DW]),
        .b_out_idx(index_out_13[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_27 (
        .a_in     (layer_out_12[51*DW +: DW]),
        .a_in_idx (index_out_12[51*IW +: IW]),
        .b_in     (layer_out_12[55*DW +: DW]),
        .b_in_idx (index_out_12[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[51*DW +: DW]),
        .a_out_idx(index_out_13[51*IW +: IW]),
        .b_out    (layer_out_13[55*DW +: DW]),
        .b_out_idx(index_out_13[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_28 (
        .a_in     (layer_out_12[56*DW +: DW]),
        .a_in_idx (index_out_12[56*IW +: IW]),
        .b_in     (layer_out_12[60*DW +: DW]),
        .b_in_idx (index_out_12[60*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[56*DW +: DW]),
        .a_out_idx(index_out_13[56*IW +: IW]),
        .b_out    (layer_out_13[60*DW +: DW]),
        .b_out_idx(index_out_13[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_29 (
        .a_in     (layer_out_12[57*DW +: DW]),
        .a_in_idx (index_out_12[57*IW +: IW]),
        .b_in     (layer_out_12[61*DW +: DW]),
        .b_in_idx (index_out_12[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[57*DW +: DW]),
        .a_out_idx(index_out_13[57*IW +: IW]),
        .b_out    (layer_out_13[61*DW +: DW]),
        .b_out_idx(index_out_13[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_30 (
        .a_in     (layer_out_12[58*DW +: DW]),
        .a_in_idx (index_out_12[58*IW +: IW]),
        .b_in     (layer_out_12[62*DW +: DW]),
        .b_in_idx (index_out_12[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[58*DW +: DW]),
        .a_out_idx(index_out_13[58*IW +: IW]),
        .b_out    (layer_out_13[62*DW +: DW]),
        .b_out_idx(index_out_13[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_13_31 (
        .a_in     (layer_out_12[59*DW +: DW]),
        .a_in_idx (index_out_12[59*IW +: IW]),
        .b_in     (layer_out_12[63*DW +: DW]),
        .b_in_idx (index_out_12[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_13[59*DW +: DW]),
        .a_out_idx(index_out_13[59*IW +: IW]),
        .b_out    (layer_out_13[63*DW +: DW]),
        .b_out_idx(index_out_13[63*IW +: IW])
    );

    assign data_out  = layer_out_13;
    assign index_out = index_out_13;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_3_pipe_5
// =============================================================================
module Bitonic_Sortor_Part_3_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [64*DW-1:0] data_in,
    input  wire [64*IW-1:0] index_in,
    output wire [64*DW-1:0] data_out,
    output wire [64*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_14;
    wire [64*DW-1:0] layer_out_15;
    wire [64*DW-1:0] layer_out_16;
    wire [64*DW-1:0] layer_out_17;

    wire [64*IW-1:0] index_out_14;
    wire [64*IW-1:0] index_out_15;
    wire [64*IW-1:0] index_out_16;
    wire [64*IW-1:0] index_out_17;

    // -------------------------------------------------------------------------
    // Comparator instances
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Layer 14
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_0 (
        .a_in     (data_in[0*DW +: DW]),
        .a_in_idx (index_in[0*IW +: IW]),
        .b_in     (data_in[2*DW +: DW]),
        .b_in_idx (index_in[2*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[0*DW +: DW]),
        .a_out_idx(index_out_14[0*IW +: IW]),
        .b_out    (layer_out_14[2*DW +: DW]),
        .b_out_idx(index_out_14[2*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_1 (
        .a_in     (data_in[1*DW +: DW]),
        .a_in_idx (index_in[1*IW +: IW]),
        .b_in     (data_in[3*DW +: DW]),
        .b_in_idx (index_in[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[1*DW +: DW]),
        .a_out_idx(index_out_14[1*IW +: IW]),
        .b_out    (layer_out_14[3*DW +: DW]),
        .b_out_idx(index_out_14[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_2 (
        .a_in     (data_in[4*DW +: DW]),
        .a_in_idx (index_in[4*IW +: IW]),
        .b_in     (data_in[6*DW +: DW]),
        .b_in_idx (index_in[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[4*DW +: DW]),
        .a_out_idx(index_out_14[4*IW +: IW]),
        .b_out    (layer_out_14[6*DW +: DW]),
        .b_out_idx(index_out_14[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_3 (
        .a_in     (data_in[5*DW +: DW]),
        .a_in_idx (index_in[5*IW +: IW]),
        .b_in     (data_in[7*DW +: DW]),
        .b_in_idx (index_in[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[5*DW +: DW]),
        .a_out_idx(index_out_14[5*IW +: IW]),
        .b_out    (layer_out_14[7*DW +: DW]),
        .b_out_idx(index_out_14[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_4 (
        .a_in     (data_in[8*DW +: DW]),
        .a_in_idx (index_in[8*IW +: IW]),
        .b_in     (data_in[10*DW +: DW]),
        .b_in_idx (index_in[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[8*DW +: DW]),
        .a_out_idx(index_out_14[8*IW +: IW]),
        .b_out    (layer_out_14[10*DW +: DW]),
        .b_out_idx(index_out_14[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_5 (
        .a_in     (data_in[9*DW +: DW]),
        .a_in_idx (index_in[9*IW +: IW]),
        .b_in     (data_in[11*DW +: DW]),
        .b_in_idx (index_in[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[9*DW +: DW]),
        .a_out_idx(index_out_14[9*IW +: IW]),
        .b_out    (layer_out_14[11*DW +: DW]),
        .b_out_idx(index_out_14[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_6 (
        .a_in     (data_in[12*DW +: DW]),
        .a_in_idx (index_in[12*IW +: IW]),
        .b_in     (data_in[14*DW +: DW]),
        .b_in_idx (index_in[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[12*DW +: DW]),
        .a_out_idx(index_out_14[12*IW +: IW]),
        .b_out    (layer_out_14[14*DW +: DW]),
        .b_out_idx(index_out_14[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_7 (
        .a_in     (data_in[13*DW +: DW]),
        .a_in_idx (index_in[13*IW +: IW]),
        .b_in     (data_in[15*DW +: DW]),
        .b_in_idx (index_in[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[13*DW +: DW]),
        .a_out_idx(index_out_14[13*IW +: IW]),
        .b_out    (layer_out_14[15*DW +: DW]),
        .b_out_idx(index_out_14[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_8 (
        .a_in     (data_in[16*DW +: DW]),
        .a_in_idx (index_in[16*IW +: IW]),
        .b_in     (data_in[18*DW +: DW]),
        .b_in_idx (index_in[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[16*DW +: DW]),
        .a_out_idx(index_out_14[16*IW +: IW]),
        .b_out    (layer_out_14[18*DW +: DW]),
        .b_out_idx(index_out_14[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_9 (
        .a_in     (data_in[17*DW +: DW]),
        .a_in_idx (index_in[17*IW +: IW]),
        .b_in     (data_in[19*DW +: DW]),
        .b_in_idx (index_in[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[17*DW +: DW]),
        .a_out_idx(index_out_14[17*IW +: IW]),
        .b_out    (layer_out_14[19*DW +: DW]),
        .b_out_idx(index_out_14[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_10 (
        .a_in     (data_in[20*DW +: DW]),
        .a_in_idx (index_in[20*IW +: IW]),
        .b_in     (data_in[22*DW +: DW]),
        .b_in_idx (index_in[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[20*DW +: DW]),
        .a_out_idx(index_out_14[20*IW +: IW]),
        .b_out    (layer_out_14[22*DW +: DW]),
        .b_out_idx(index_out_14[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_11 (
        .a_in     (data_in[21*DW +: DW]),
        .a_in_idx (index_in[21*IW +: IW]),
        .b_in     (data_in[23*DW +: DW]),
        .b_in_idx (index_in[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[21*DW +: DW]),
        .a_out_idx(index_out_14[21*IW +: IW]),
        .b_out    (layer_out_14[23*DW +: DW]),
        .b_out_idx(index_out_14[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_12 (
        .a_in     (data_in[24*DW +: DW]),
        .a_in_idx (index_in[24*IW +: IW]),
        .b_in     (data_in[26*DW +: DW]),
        .b_in_idx (index_in[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[24*DW +: DW]),
        .a_out_idx(index_out_14[24*IW +: IW]),
        .b_out    (layer_out_14[26*DW +: DW]),
        .b_out_idx(index_out_14[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_13 (
        .a_in     (data_in[25*DW +: DW]),
        .a_in_idx (index_in[25*IW +: IW]),
        .b_in     (data_in[27*DW +: DW]),
        .b_in_idx (index_in[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[25*DW +: DW]),
        .a_out_idx(index_out_14[25*IW +: IW]),
        .b_out    (layer_out_14[27*DW +: DW]),
        .b_out_idx(index_out_14[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_14 (
        .a_in     (data_in[28*DW +: DW]),
        .a_in_idx (index_in[28*IW +: IW]),
        .b_in     (data_in[30*DW +: DW]),
        .b_in_idx (index_in[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[28*DW +: DW]),
        .a_out_idx(index_out_14[28*IW +: IW]),
        .b_out    (layer_out_14[30*DW +: DW]),
        .b_out_idx(index_out_14[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_15 (
        .a_in     (data_in[29*DW +: DW]),
        .a_in_idx (index_in[29*IW +: IW]),
        .b_in     (data_in[31*DW +: DW]),
        .b_in_idx (index_in[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_14[29*DW +: DW]),
        .a_out_idx(index_out_14[29*IW +: IW]),
        .b_out    (layer_out_14[31*DW +: DW]),
        .b_out_idx(index_out_14[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_16 (
        .a_in     (data_in[32*DW +: DW]),
        .a_in_idx (index_in[32*IW +: IW]),
        .b_in     (data_in[34*DW +: DW]),
        .b_in_idx (index_in[34*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[32*DW +: DW]),
        .a_out_idx(index_out_14[32*IW +: IW]),
        .b_out    (layer_out_14[34*DW +: DW]),
        .b_out_idx(index_out_14[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_17 (
        .a_in     (data_in[33*DW +: DW]),
        .a_in_idx (index_in[33*IW +: IW]),
        .b_in     (data_in[35*DW +: DW]),
        .b_in_idx (index_in[35*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[33*DW +: DW]),
        .a_out_idx(index_out_14[33*IW +: IW]),
        .b_out    (layer_out_14[35*DW +: DW]),
        .b_out_idx(index_out_14[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_18 (
        .a_in     (data_in[36*DW +: DW]),
        .a_in_idx (index_in[36*IW +: IW]),
        .b_in     (data_in[38*DW +: DW]),
        .b_in_idx (index_in[38*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[36*DW +: DW]),
        .a_out_idx(index_out_14[36*IW +: IW]),
        .b_out    (layer_out_14[38*DW +: DW]),
        .b_out_idx(index_out_14[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_19 (
        .a_in     (data_in[37*DW +: DW]),
        .a_in_idx (index_in[37*IW +: IW]),
        .b_in     (data_in[39*DW +: DW]),
        .b_in_idx (index_in[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[37*DW +: DW]),
        .a_out_idx(index_out_14[37*IW +: IW]),
        .b_out    (layer_out_14[39*DW +: DW]),
        .b_out_idx(index_out_14[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_20 (
        .a_in     (data_in[40*DW +: DW]),
        .a_in_idx (index_in[40*IW +: IW]),
        .b_in     (data_in[42*DW +: DW]),
        .b_in_idx (index_in[42*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[40*DW +: DW]),
        .a_out_idx(index_out_14[40*IW +: IW]),
        .b_out    (layer_out_14[42*DW +: DW]),
        .b_out_idx(index_out_14[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_21 (
        .a_in     (data_in[41*DW +: DW]),
        .a_in_idx (index_in[41*IW +: IW]),
        .b_in     (data_in[43*DW +: DW]),
        .b_in_idx (index_in[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[41*DW +: DW]),
        .a_out_idx(index_out_14[41*IW +: IW]),
        .b_out    (layer_out_14[43*DW +: DW]),
        .b_out_idx(index_out_14[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_22 (
        .a_in     (data_in[44*DW +: DW]),
        .a_in_idx (index_in[44*IW +: IW]),
        .b_in     (data_in[46*DW +: DW]),
        .b_in_idx (index_in[46*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[44*DW +: DW]),
        .a_out_idx(index_out_14[44*IW +: IW]),
        .b_out    (layer_out_14[46*DW +: DW]),
        .b_out_idx(index_out_14[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_23 (
        .a_in     (data_in[45*DW +: DW]),
        .a_in_idx (index_in[45*IW +: IW]),
        .b_in     (data_in[47*DW +: DW]),
        .b_in_idx (index_in[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[45*DW +: DW]),
        .a_out_idx(index_out_14[45*IW +: IW]),
        .b_out    (layer_out_14[47*DW +: DW]),
        .b_out_idx(index_out_14[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_24 (
        .a_in     (data_in[48*DW +: DW]),
        .a_in_idx (index_in[48*IW +: IW]),
        .b_in     (data_in[50*DW +: DW]),
        .b_in_idx (index_in[50*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[48*DW +: DW]),
        .a_out_idx(index_out_14[48*IW +: IW]),
        .b_out    (layer_out_14[50*DW +: DW]),
        .b_out_idx(index_out_14[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_25 (
        .a_in     (data_in[49*DW +: DW]),
        .a_in_idx (index_in[49*IW +: IW]),
        .b_in     (data_in[51*DW +: DW]),
        .b_in_idx (index_in[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[49*DW +: DW]),
        .a_out_idx(index_out_14[49*IW +: IW]),
        .b_out    (layer_out_14[51*DW +: DW]),
        .b_out_idx(index_out_14[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_26 (
        .a_in     (data_in[52*DW +: DW]),
        .a_in_idx (index_in[52*IW +: IW]),
        .b_in     (data_in[54*DW +: DW]),
        .b_in_idx (index_in[54*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[52*DW +: DW]),
        .a_out_idx(index_out_14[52*IW +: IW]),
        .b_out    (layer_out_14[54*DW +: DW]),
        .b_out_idx(index_out_14[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_27 (
        .a_in     (data_in[53*DW +: DW]),
        .a_in_idx (index_in[53*IW +: IW]),
        .b_in     (data_in[55*DW +: DW]),
        .b_in_idx (index_in[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[53*DW +: DW]),
        .a_out_idx(index_out_14[53*IW +: IW]),
        .b_out    (layer_out_14[55*DW +: DW]),
        .b_out_idx(index_out_14[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_28 (
        .a_in     (data_in[56*DW +: DW]),
        .a_in_idx (index_in[56*IW +: IW]),
        .b_in     (data_in[58*DW +: DW]),
        .b_in_idx (index_in[58*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[56*DW +: DW]),
        .a_out_idx(index_out_14[56*IW +: IW]),
        .b_out    (layer_out_14[58*DW +: DW]),
        .b_out_idx(index_out_14[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_29 (
        .a_in     (data_in[57*DW +: DW]),
        .a_in_idx (index_in[57*IW +: IW]),
        .b_in     (data_in[59*DW +: DW]),
        .b_in_idx (index_in[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[57*DW +: DW]),
        .a_out_idx(index_out_14[57*IW +: IW]),
        .b_out    (layer_out_14[59*DW +: DW]),
        .b_out_idx(index_out_14[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_30 (
        .a_in     (data_in[60*DW +: DW]),
        .a_in_idx (index_in[60*IW +: IW]),
        .b_in     (data_in[62*DW +: DW]),
        .b_in_idx (index_in[62*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[60*DW +: DW]),
        .a_out_idx(index_out_14[60*IW +: IW]),
        .b_out    (layer_out_14[62*DW +: DW]),
        .b_out_idx(index_out_14[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_14_31 (
        .a_in     (data_in[61*DW +: DW]),
        .a_in_idx (index_in[61*IW +: IW]),
        .b_in     (data_in[63*DW +: DW]),
        .b_in_idx (index_in[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_14[61*DW +: DW]),
        .a_out_idx(index_out_14[61*IW +: IW]),
        .b_out    (layer_out_14[63*DW +: DW]),
        .b_out_idx(index_out_14[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 15
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_0 (
        .a_in     (layer_out_14[0*DW +: DW]),
        .a_in_idx (index_out_14[0*IW +: IW]),
        .b_in     (layer_out_14[1*DW +: DW]),
        .b_in_idx (index_out_14[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[0*DW +: DW]),
        .a_out_idx(index_out_15[0*IW +: IW]),
        .b_out    (layer_out_15[1*DW +: DW]),
        .b_out_idx(index_out_15[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_1 (
        .a_in     (layer_out_14[2*DW +: DW]),
        .a_in_idx (index_out_14[2*IW +: IW]),
        .b_in     (layer_out_14[3*DW +: DW]),
        .b_in_idx (index_out_14[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[2*DW +: DW]),
        .a_out_idx(index_out_15[2*IW +: IW]),
        .b_out    (layer_out_15[3*DW +: DW]),
        .b_out_idx(index_out_15[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_2 (
        .a_in     (layer_out_14[4*DW +: DW]),
        .a_in_idx (index_out_14[4*IW +: IW]),
        .b_in     (layer_out_14[5*DW +: DW]),
        .b_in_idx (index_out_14[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[4*DW +: DW]),
        .a_out_idx(index_out_15[4*IW +: IW]),
        .b_out    (layer_out_15[5*DW +: DW]),
        .b_out_idx(index_out_15[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_3 (
        .a_in     (layer_out_14[6*DW +: DW]),
        .a_in_idx (index_out_14[6*IW +: IW]),
        .b_in     (layer_out_14[7*DW +: DW]),
        .b_in_idx (index_out_14[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[6*DW +: DW]),
        .a_out_idx(index_out_15[6*IW +: IW]),
        .b_out    (layer_out_15[7*DW +: DW]),
        .b_out_idx(index_out_15[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_4 (
        .a_in     (layer_out_14[8*DW +: DW]),
        .a_in_idx (index_out_14[8*IW +: IW]),
        .b_in     (layer_out_14[9*DW +: DW]),
        .b_in_idx (index_out_14[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[8*DW +: DW]),
        .a_out_idx(index_out_15[8*IW +: IW]),
        .b_out    (layer_out_15[9*DW +: DW]),
        .b_out_idx(index_out_15[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_5 (
        .a_in     (layer_out_14[10*DW +: DW]),
        .a_in_idx (index_out_14[10*IW +: IW]),
        .b_in     (layer_out_14[11*DW +: DW]),
        .b_in_idx (index_out_14[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[10*DW +: DW]),
        .a_out_idx(index_out_15[10*IW +: IW]),
        .b_out    (layer_out_15[11*DW +: DW]),
        .b_out_idx(index_out_15[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_6 (
        .a_in     (layer_out_14[12*DW +: DW]),
        .a_in_idx (index_out_14[12*IW +: IW]),
        .b_in     (layer_out_14[13*DW +: DW]),
        .b_in_idx (index_out_14[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[12*DW +: DW]),
        .a_out_idx(index_out_15[12*IW +: IW]),
        .b_out    (layer_out_15[13*DW +: DW]),
        .b_out_idx(index_out_15[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_7 (
        .a_in     (layer_out_14[14*DW +: DW]),
        .a_in_idx (index_out_14[14*IW +: IW]),
        .b_in     (layer_out_14[15*DW +: DW]),
        .b_in_idx (index_out_14[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[14*DW +: DW]),
        .a_out_idx(index_out_15[14*IW +: IW]),
        .b_out    (layer_out_15[15*DW +: DW]),
        .b_out_idx(index_out_15[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_8 (
        .a_in     (layer_out_14[16*DW +: DW]),
        .a_in_idx (index_out_14[16*IW +: IW]),
        .b_in     (layer_out_14[17*DW +: DW]),
        .b_in_idx (index_out_14[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[16*DW +: DW]),
        .a_out_idx(index_out_15[16*IW +: IW]),
        .b_out    (layer_out_15[17*DW +: DW]),
        .b_out_idx(index_out_15[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_9 (
        .a_in     (layer_out_14[18*DW +: DW]),
        .a_in_idx (index_out_14[18*IW +: IW]),
        .b_in     (layer_out_14[19*DW +: DW]),
        .b_in_idx (index_out_14[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[18*DW +: DW]),
        .a_out_idx(index_out_15[18*IW +: IW]),
        .b_out    (layer_out_15[19*DW +: DW]),
        .b_out_idx(index_out_15[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_10 (
        .a_in     (layer_out_14[20*DW +: DW]),
        .a_in_idx (index_out_14[20*IW +: IW]),
        .b_in     (layer_out_14[21*DW +: DW]),
        .b_in_idx (index_out_14[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[20*DW +: DW]),
        .a_out_idx(index_out_15[20*IW +: IW]),
        .b_out    (layer_out_15[21*DW +: DW]),
        .b_out_idx(index_out_15[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_11 (
        .a_in     (layer_out_14[22*DW +: DW]),
        .a_in_idx (index_out_14[22*IW +: IW]),
        .b_in     (layer_out_14[23*DW +: DW]),
        .b_in_idx (index_out_14[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[22*DW +: DW]),
        .a_out_idx(index_out_15[22*IW +: IW]),
        .b_out    (layer_out_15[23*DW +: DW]),
        .b_out_idx(index_out_15[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_12 (
        .a_in     (layer_out_14[24*DW +: DW]),
        .a_in_idx (index_out_14[24*IW +: IW]),
        .b_in     (layer_out_14[25*DW +: DW]),
        .b_in_idx (index_out_14[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[24*DW +: DW]),
        .a_out_idx(index_out_15[24*IW +: IW]),
        .b_out    (layer_out_15[25*DW +: DW]),
        .b_out_idx(index_out_15[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_13 (
        .a_in     (layer_out_14[26*DW +: DW]),
        .a_in_idx (index_out_14[26*IW +: IW]),
        .b_in     (layer_out_14[27*DW +: DW]),
        .b_in_idx (index_out_14[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[26*DW +: DW]),
        .a_out_idx(index_out_15[26*IW +: IW]),
        .b_out    (layer_out_15[27*DW +: DW]),
        .b_out_idx(index_out_15[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_14 (
        .a_in     (layer_out_14[28*DW +: DW]),
        .a_in_idx (index_out_14[28*IW +: IW]),
        .b_in     (layer_out_14[29*DW +: DW]),
        .b_in_idx (index_out_14[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[28*DW +: DW]),
        .a_out_idx(index_out_15[28*IW +: IW]),
        .b_out    (layer_out_15[29*DW +: DW]),
        .b_out_idx(index_out_15[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_15 (
        .a_in     (layer_out_14[30*DW +: DW]),
        .a_in_idx (index_out_14[30*IW +: IW]),
        .b_in     (layer_out_14[31*DW +: DW]),
        .b_in_idx (index_out_14[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_15[30*DW +: DW]),
        .a_out_idx(index_out_15[30*IW +: IW]),
        .b_out    (layer_out_15[31*DW +: DW]),
        .b_out_idx(index_out_15[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_16 (
        .a_in     (layer_out_14[32*DW +: DW]),
        .a_in_idx (index_out_14[32*IW +: IW]),
        .b_in     (layer_out_14[33*DW +: DW]),
        .b_in_idx (index_out_14[33*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[32*DW +: DW]),
        .a_out_idx(index_out_15[32*IW +: IW]),
        .b_out    (layer_out_15[33*DW +: DW]),
        .b_out_idx(index_out_15[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_17 (
        .a_in     (layer_out_14[34*DW +: DW]),
        .a_in_idx (index_out_14[34*IW +: IW]),
        .b_in     (layer_out_14[35*DW +: DW]),
        .b_in_idx (index_out_14[35*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[34*DW +: DW]),
        .a_out_idx(index_out_15[34*IW +: IW]),
        .b_out    (layer_out_15[35*DW +: DW]),
        .b_out_idx(index_out_15[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_18 (
        .a_in     (layer_out_14[36*DW +: DW]),
        .a_in_idx (index_out_14[36*IW +: IW]),
        .b_in     (layer_out_14[37*DW +: DW]),
        .b_in_idx (index_out_14[37*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[36*DW +: DW]),
        .a_out_idx(index_out_15[36*IW +: IW]),
        .b_out    (layer_out_15[37*DW +: DW]),
        .b_out_idx(index_out_15[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_19 (
        .a_in     (layer_out_14[38*DW +: DW]),
        .a_in_idx (index_out_14[38*IW +: IW]),
        .b_in     (layer_out_14[39*DW +: DW]),
        .b_in_idx (index_out_14[39*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[38*DW +: DW]),
        .a_out_idx(index_out_15[38*IW +: IW]),
        .b_out    (layer_out_15[39*DW +: DW]),
        .b_out_idx(index_out_15[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_20 (
        .a_in     (layer_out_14[40*DW +: DW]),
        .a_in_idx (index_out_14[40*IW +: IW]),
        .b_in     (layer_out_14[41*DW +: DW]),
        .b_in_idx (index_out_14[41*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[40*DW +: DW]),
        .a_out_idx(index_out_15[40*IW +: IW]),
        .b_out    (layer_out_15[41*DW +: DW]),
        .b_out_idx(index_out_15[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_21 (
        .a_in     (layer_out_14[42*DW +: DW]),
        .a_in_idx (index_out_14[42*IW +: IW]),
        .b_in     (layer_out_14[43*DW +: DW]),
        .b_in_idx (index_out_14[43*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[42*DW +: DW]),
        .a_out_idx(index_out_15[42*IW +: IW]),
        .b_out    (layer_out_15[43*DW +: DW]),
        .b_out_idx(index_out_15[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_22 (
        .a_in     (layer_out_14[44*DW +: DW]),
        .a_in_idx (index_out_14[44*IW +: IW]),
        .b_in     (layer_out_14[45*DW +: DW]),
        .b_in_idx (index_out_14[45*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[44*DW +: DW]),
        .a_out_idx(index_out_15[44*IW +: IW]),
        .b_out    (layer_out_15[45*DW +: DW]),
        .b_out_idx(index_out_15[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_23 (
        .a_in     (layer_out_14[46*DW +: DW]),
        .a_in_idx (index_out_14[46*IW +: IW]),
        .b_in     (layer_out_14[47*DW +: DW]),
        .b_in_idx (index_out_14[47*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[46*DW +: DW]),
        .a_out_idx(index_out_15[46*IW +: IW]),
        .b_out    (layer_out_15[47*DW +: DW]),
        .b_out_idx(index_out_15[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_24 (
        .a_in     (layer_out_14[48*DW +: DW]),
        .a_in_idx (index_out_14[48*IW +: IW]),
        .b_in     (layer_out_14[49*DW +: DW]),
        .b_in_idx (index_out_14[49*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[48*DW +: DW]),
        .a_out_idx(index_out_15[48*IW +: IW]),
        .b_out    (layer_out_15[49*DW +: DW]),
        .b_out_idx(index_out_15[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_25 (
        .a_in     (layer_out_14[50*DW +: DW]),
        .a_in_idx (index_out_14[50*IW +: IW]),
        .b_in     (layer_out_14[51*DW +: DW]),
        .b_in_idx (index_out_14[51*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[50*DW +: DW]),
        .a_out_idx(index_out_15[50*IW +: IW]),
        .b_out    (layer_out_15[51*DW +: DW]),
        .b_out_idx(index_out_15[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_26 (
        .a_in     (layer_out_14[52*DW +: DW]),
        .a_in_idx (index_out_14[52*IW +: IW]),
        .b_in     (layer_out_14[53*DW +: DW]),
        .b_in_idx (index_out_14[53*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[52*DW +: DW]),
        .a_out_idx(index_out_15[52*IW +: IW]),
        .b_out    (layer_out_15[53*DW +: DW]),
        .b_out_idx(index_out_15[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_27 (
        .a_in     (layer_out_14[54*DW +: DW]),
        .a_in_idx (index_out_14[54*IW +: IW]),
        .b_in     (layer_out_14[55*DW +: DW]),
        .b_in_idx (index_out_14[55*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[54*DW +: DW]),
        .a_out_idx(index_out_15[54*IW +: IW]),
        .b_out    (layer_out_15[55*DW +: DW]),
        .b_out_idx(index_out_15[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_28 (
        .a_in     (layer_out_14[56*DW +: DW]),
        .a_in_idx (index_out_14[56*IW +: IW]),
        .b_in     (layer_out_14[57*DW +: DW]),
        .b_in_idx (index_out_14[57*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[56*DW +: DW]),
        .a_out_idx(index_out_15[56*IW +: IW]),
        .b_out    (layer_out_15[57*DW +: DW]),
        .b_out_idx(index_out_15[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_29 (
        .a_in     (layer_out_14[58*DW +: DW]),
        .a_in_idx (index_out_14[58*IW +: IW]),
        .b_in     (layer_out_14[59*DW +: DW]),
        .b_in_idx (index_out_14[59*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[58*DW +: DW]),
        .a_out_idx(index_out_15[58*IW +: IW]),
        .b_out    (layer_out_15[59*DW +: DW]),
        .b_out_idx(index_out_15[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_30 (
        .a_in     (layer_out_14[60*DW +: DW]),
        .a_in_idx (index_out_14[60*IW +: IW]),
        .b_in     (layer_out_14[61*DW +: DW]),
        .b_in_idx (index_out_14[61*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[60*DW +: DW]),
        .a_out_idx(index_out_15[60*IW +: IW]),
        .b_out    (layer_out_15[61*DW +: DW]),
        .b_out_idx(index_out_15[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_15_31 (
        .a_in     (layer_out_14[62*DW +: DW]),
        .a_in_idx (index_out_14[62*IW +: IW]),
        .b_in     (layer_out_14[63*DW +: DW]),
        .b_in_idx (index_out_14[63*IW +: IW]),
        .orange   (1'b0),
        .a_out    (layer_out_15[62*DW +: DW]),
        .a_out_idx(index_out_15[62*IW +: IW]),
        .b_out    (layer_out_15[63*DW +: DW]),
        .b_out_idx(index_out_15[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 16
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_0 (
        .a_in     (layer_out_15[0*DW +: DW]),
        .a_in_idx (index_out_15[0*IW +: IW]),
        .b_in     (layer_out_15[32*DW +: DW]),
        .b_in_idx (index_out_15[32*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[0*DW +: DW]),
        .a_out_idx(index_out_16[0*IW +: IW]),
        .b_out    (layer_out_16[32*DW +: DW]),
        .b_out_idx(index_out_16[32*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_1 (
        .a_in     (layer_out_15[1*DW +: DW]),
        .a_in_idx (index_out_15[1*IW +: IW]),
        .b_in     (layer_out_15[33*DW +: DW]),
        .b_in_idx (index_out_15[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[1*DW +: DW]),
        .a_out_idx(index_out_16[1*IW +: IW]),
        .b_out    (layer_out_16[33*DW +: DW]),
        .b_out_idx(index_out_16[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_2 (
        .a_in     (layer_out_15[2*DW +: DW]),
        .a_in_idx (index_out_15[2*IW +: IW]),
        .b_in     (layer_out_15[34*DW +: DW]),
        .b_in_idx (index_out_15[34*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[2*DW +: DW]),
        .a_out_idx(index_out_16[2*IW +: IW]),
        .b_out    (layer_out_16[34*DW +: DW]),
        .b_out_idx(index_out_16[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_3 (
        .a_in     (layer_out_15[3*DW +: DW]),
        .a_in_idx (index_out_15[3*IW +: IW]),
        .b_in     (layer_out_15[35*DW +: DW]),
        .b_in_idx (index_out_15[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[3*DW +: DW]),
        .a_out_idx(index_out_16[3*IW +: IW]),
        .b_out    (layer_out_16[35*DW +: DW]),
        .b_out_idx(index_out_16[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_4 (
        .a_in     (layer_out_15[4*DW +: DW]),
        .a_in_idx (index_out_15[4*IW +: IW]),
        .b_in     (layer_out_15[36*DW +: DW]),
        .b_in_idx (index_out_15[36*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[4*DW +: DW]),
        .a_out_idx(index_out_16[4*IW +: IW]),
        .b_out    (layer_out_16[36*DW +: DW]),
        .b_out_idx(index_out_16[36*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_5 (
        .a_in     (layer_out_15[5*DW +: DW]),
        .a_in_idx (index_out_15[5*IW +: IW]),
        .b_in     (layer_out_15[37*DW +: DW]),
        .b_in_idx (index_out_15[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[5*DW +: DW]),
        .a_out_idx(index_out_16[5*IW +: IW]),
        .b_out    (layer_out_16[37*DW +: DW]),
        .b_out_idx(index_out_16[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_6 (
        .a_in     (layer_out_15[6*DW +: DW]),
        .a_in_idx (index_out_15[6*IW +: IW]),
        .b_in     (layer_out_15[38*DW +: DW]),
        .b_in_idx (index_out_15[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[6*DW +: DW]),
        .a_out_idx(index_out_16[6*IW +: IW]),
        .b_out    (layer_out_16[38*DW +: DW]),
        .b_out_idx(index_out_16[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_7 (
        .a_in     (layer_out_15[7*DW +: DW]),
        .a_in_idx (index_out_15[7*IW +: IW]),
        .b_in     (layer_out_15[39*DW +: DW]),
        .b_in_idx (index_out_15[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[7*DW +: DW]),
        .a_out_idx(index_out_16[7*IW +: IW]),
        .b_out    (layer_out_16[39*DW +: DW]),
        .b_out_idx(index_out_16[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_8 (
        .a_in     (layer_out_15[8*DW +: DW]),
        .a_in_idx (index_out_15[8*IW +: IW]),
        .b_in     (layer_out_15[40*DW +: DW]),
        .b_in_idx (index_out_15[40*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[8*DW +: DW]),
        .a_out_idx(index_out_16[8*IW +: IW]),
        .b_out    (layer_out_16[40*DW +: DW]),
        .b_out_idx(index_out_16[40*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_9 (
        .a_in     (layer_out_15[9*DW +: DW]),
        .a_in_idx (index_out_15[9*IW +: IW]),
        .b_in     (layer_out_15[41*DW +: DW]),
        .b_in_idx (index_out_15[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[9*DW +: DW]),
        .a_out_idx(index_out_16[9*IW +: IW]),
        .b_out    (layer_out_16[41*DW +: DW]),
        .b_out_idx(index_out_16[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_10 (
        .a_in     (layer_out_15[10*DW +: DW]),
        .a_in_idx (index_out_15[10*IW +: IW]),
        .b_in     (layer_out_15[42*DW +: DW]),
        .b_in_idx (index_out_15[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[10*DW +: DW]),
        .a_out_idx(index_out_16[10*IW +: IW]),
        .b_out    (layer_out_16[42*DW +: DW]),
        .b_out_idx(index_out_16[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_11 (
        .a_in     (layer_out_15[11*DW +: DW]),
        .a_in_idx (index_out_15[11*IW +: IW]),
        .b_in     (layer_out_15[43*DW +: DW]),
        .b_in_idx (index_out_15[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[11*DW +: DW]),
        .a_out_idx(index_out_16[11*IW +: IW]),
        .b_out    (layer_out_16[43*DW +: DW]),
        .b_out_idx(index_out_16[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_12 (
        .a_in     (layer_out_15[12*DW +: DW]),
        .a_in_idx (index_out_15[12*IW +: IW]),
        .b_in     (layer_out_15[44*DW +: DW]),
        .b_in_idx (index_out_15[44*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[12*DW +: DW]),
        .a_out_idx(index_out_16[12*IW +: IW]),
        .b_out    (layer_out_16[44*DW +: DW]),
        .b_out_idx(index_out_16[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_13 (
        .a_in     (layer_out_15[13*DW +: DW]),
        .a_in_idx (index_out_15[13*IW +: IW]),
        .b_in     (layer_out_15[45*DW +: DW]),
        .b_in_idx (index_out_15[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[13*DW +: DW]),
        .a_out_idx(index_out_16[13*IW +: IW]),
        .b_out    (layer_out_16[45*DW +: DW]),
        .b_out_idx(index_out_16[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_14 (
        .a_in     (layer_out_15[14*DW +: DW]),
        .a_in_idx (index_out_15[14*IW +: IW]),
        .b_in     (layer_out_15[46*DW +: DW]),
        .b_in_idx (index_out_15[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[14*DW +: DW]),
        .a_out_idx(index_out_16[14*IW +: IW]),
        .b_out    (layer_out_16[46*DW +: DW]),
        .b_out_idx(index_out_16[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_15 (
        .a_in     (layer_out_15[15*DW +: DW]),
        .a_in_idx (index_out_15[15*IW +: IW]),
        .b_in     (layer_out_15[47*DW +: DW]),
        .b_in_idx (index_out_15[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[15*DW +: DW]),
        .a_out_idx(index_out_16[15*IW +: IW]),
        .b_out    (layer_out_16[47*DW +: DW]),
        .b_out_idx(index_out_16[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_16 (
        .a_in     (layer_out_15[16*DW +: DW]),
        .a_in_idx (index_out_15[16*IW +: IW]),
        .b_in     (layer_out_15[48*DW +: DW]),
        .b_in_idx (index_out_15[48*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[16*DW +: DW]),
        .a_out_idx(index_out_16[16*IW +: IW]),
        .b_out    (layer_out_16[48*DW +: DW]),
        .b_out_idx(index_out_16[48*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_17 (
        .a_in     (layer_out_15[17*DW +: DW]),
        .a_in_idx (index_out_15[17*IW +: IW]),
        .b_in     (layer_out_15[49*DW +: DW]),
        .b_in_idx (index_out_15[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[17*DW +: DW]),
        .a_out_idx(index_out_16[17*IW +: IW]),
        .b_out    (layer_out_16[49*DW +: DW]),
        .b_out_idx(index_out_16[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_18 (
        .a_in     (layer_out_15[18*DW +: DW]),
        .a_in_idx (index_out_15[18*IW +: IW]),
        .b_in     (layer_out_15[50*DW +: DW]),
        .b_in_idx (index_out_15[50*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[18*DW +: DW]),
        .a_out_idx(index_out_16[18*IW +: IW]),
        .b_out    (layer_out_16[50*DW +: DW]),
        .b_out_idx(index_out_16[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_19 (
        .a_in     (layer_out_15[19*DW +: DW]),
        .a_in_idx (index_out_15[19*IW +: IW]),
        .b_in     (layer_out_15[51*DW +: DW]),
        .b_in_idx (index_out_15[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[19*DW +: DW]),
        .a_out_idx(index_out_16[19*IW +: IW]),
        .b_out    (layer_out_16[51*DW +: DW]),
        .b_out_idx(index_out_16[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_20 (
        .a_in     (layer_out_15[20*DW +: DW]),
        .a_in_idx (index_out_15[20*IW +: IW]),
        .b_in     (layer_out_15[52*DW +: DW]),
        .b_in_idx (index_out_15[52*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[20*DW +: DW]),
        .a_out_idx(index_out_16[20*IW +: IW]),
        .b_out    (layer_out_16[52*DW +: DW]),
        .b_out_idx(index_out_16[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_21 (
        .a_in     (layer_out_15[21*DW +: DW]),
        .a_in_idx (index_out_15[21*IW +: IW]),
        .b_in     (layer_out_15[53*DW +: DW]),
        .b_in_idx (index_out_15[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[21*DW +: DW]),
        .a_out_idx(index_out_16[21*IW +: IW]),
        .b_out    (layer_out_16[53*DW +: DW]),
        .b_out_idx(index_out_16[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_22 (
        .a_in     (layer_out_15[22*DW +: DW]),
        .a_in_idx (index_out_15[22*IW +: IW]),
        .b_in     (layer_out_15[54*DW +: DW]),
        .b_in_idx (index_out_15[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[22*DW +: DW]),
        .a_out_idx(index_out_16[22*IW +: IW]),
        .b_out    (layer_out_16[54*DW +: DW]),
        .b_out_idx(index_out_16[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_23 (
        .a_in     (layer_out_15[23*DW +: DW]),
        .a_in_idx (index_out_15[23*IW +: IW]),
        .b_in     (layer_out_15[55*DW +: DW]),
        .b_in_idx (index_out_15[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[23*DW +: DW]),
        .a_out_idx(index_out_16[23*IW +: IW]),
        .b_out    (layer_out_16[55*DW +: DW]),
        .b_out_idx(index_out_16[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_24 (
        .a_in     (layer_out_15[24*DW +: DW]),
        .a_in_idx (index_out_15[24*IW +: IW]),
        .b_in     (layer_out_15[56*DW +: DW]),
        .b_in_idx (index_out_15[56*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[24*DW +: DW]),
        .a_out_idx(index_out_16[24*IW +: IW]),
        .b_out    (layer_out_16[56*DW +: DW]),
        .b_out_idx(index_out_16[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_25 (
        .a_in     (layer_out_15[25*DW +: DW]),
        .a_in_idx (index_out_15[25*IW +: IW]),
        .b_in     (layer_out_15[57*DW +: DW]),
        .b_in_idx (index_out_15[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[25*DW +: DW]),
        .a_out_idx(index_out_16[25*IW +: IW]),
        .b_out    (layer_out_16[57*DW +: DW]),
        .b_out_idx(index_out_16[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_26 (
        .a_in     (layer_out_15[26*DW +: DW]),
        .a_in_idx (index_out_15[26*IW +: IW]),
        .b_in     (layer_out_15[58*DW +: DW]),
        .b_in_idx (index_out_15[58*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[26*DW +: DW]),
        .a_out_idx(index_out_16[26*IW +: IW]),
        .b_out    (layer_out_16[58*DW +: DW]),
        .b_out_idx(index_out_16[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_27 (
        .a_in     (layer_out_15[27*DW +: DW]),
        .a_in_idx (index_out_15[27*IW +: IW]),
        .b_in     (layer_out_15[59*DW +: DW]),
        .b_in_idx (index_out_15[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[27*DW +: DW]),
        .a_out_idx(index_out_16[27*IW +: IW]),
        .b_out    (layer_out_16[59*DW +: DW]),
        .b_out_idx(index_out_16[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_28 (
        .a_in     (layer_out_15[28*DW +: DW]),
        .a_in_idx (index_out_15[28*IW +: IW]),
        .b_in     (layer_out_15[60*DW +: DW]),
        .b_in_idx (index_out_15[60*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[28*DW +: DW]),
        .a_out_idx(index_out_16[28*IW +: IW]),
        .b_out    (layer_out_16[60*DW +: DW]),
        .b_out_idx(index_out_16[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_29 (
        .a_in     (layer_out_15[29*DW +: DW]),
        .a_in_idx (index_out_15[29*IW +: IW]),
        .b_in     (layer_out_15[61*DW +: DW]),
        .b_in_idx (index_out_15[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[29*DW +: DW]),
        .a_out_idx(index_out_16[29*IW +: IW]),
        .b_out    (layer_out_16[61*DW +: DW]),
        .b_out_idx(index_out_16[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_30 (
        .a_in     (layer_out_15[30*DW +: DW]),
        .a_in_idx (index_out_15[30*IW +: IW]),
        .b_in     (layer_out_15[62*DW +: DW]),
        .b_in_idx (index_out_15[62*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[30*DW +: DW]),
        .a_out_idx(index_out_16[30*IW +: IW]),
        .b_out    (layer_out_16[62*DW +: DW]),
        .b_out_idx(index_out_16[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_16_31 (
        .a_in     (layer_out_15[31*DW +: DW]),
        .a_in_idx (index_out_15[31*IW +: IW]),
        .b_in     (layer_out_15[63*DW +: DW]),
        .b_in_idx (index_out_15[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_16[31*DW +: DW]),
        .a_out_idx(index_out_16[31*IW +: IW]),
        .b_out    (layer_out_16[63*DW +: DW]),
        .b_out_idx(index_out_16[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 17
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_0 (
        .a_in     (layer_out_16[0*DW +: DW]),
        .a_in_idx (index_out_16[0*IW +: IW]),
        .b_in     (layer_out_16[16*DW +: DW]),
        .b_in_idx (index_out_16[16*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[0*DW +: DW]),
        .a_out_idx(index_out_17[0*IW +: IW]),
        .b_out    (layer_out_17[16*DW +: DW]),
        .b_out_idx(index_out_17[16*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_1 (
        .a_in     (layer_out_16[1*DW +: DW]),
        .a_in_idx (index_out_16[1*IW +: IW]),
        .b_in     (layer_out_16[17*DW +: DW]),
        .b_in_idx (index_out_16[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[1*DW +: DW]),
        .a_out_idx(index_out_17[1*IW +: IW]),
        .b_out    (layer_out_17[17*DW +: DW]),
        .b_out_idx(index_out_17[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_2 (
        .a_in     (layer_out_16[2*DW +: DW]),
        .a_in_idx (index_out_16[2*IW +: IW]),
        .b_in     (layer_out_16[18*DW +: DW]),
        .b_in_idx (index_out_16[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[2*DW +: DW]),
        .a_out_idx(index_out_17[2*IW +: IW]),
        .b_out    (layer_out_17[18*DW +: DW]),
        .b_out_idx(index_out_17[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_3 (
        .a_in     (layer_out_16[3*DW +: DW]),
        .a_in_idx (index_out_16[3*IW +: IW]),
        .b_in     (layer_out_16[19*DW +: DW]),
        .b_in_idx (index_out_16[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[3*DW +: DW]),
        .a_out_idx(index_out_17[3*IW +: IW]),
        .b_out    (layer_out_17[19*DW +: DW]),
        .b_out_idx(index_out_17[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_4 (
        .a_in     (layer_out_16[4*DW +: DW]),
        .a_in_idx (index_out_16[4*IW +: IW]),
        .b_in     (layer_out_16[20*DW +: DW]),
        .b_in_idx (index_out_16[20*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[4*DW +: DW]),
        .a_out_idx(index_out_17[4*IW +: IW]),
        .b_out    (layer_out_17[20*DW +: DW]),
        .b_out_idx(index_out_17[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_5 (
        .a_in     (layer_out_16[5*DW +: DW]),
        .a_in_idx (index_out_16[5*IW +: IW]),
        .b_in     (layer_out_16[21*DW +: DW]),
        .b_in_idx (index_out_16[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[5*DW +: DW]),
        .a_out_idx(index_out_17[5*IW +: IW]),
        .b_out    (layer_out_17[21*DW +: DW]),
        .b_out_idx(index_out_17[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_6 (
        .a_in     (layer_out_16[6*DW +: DW]),
        .a_in_idx (index_out_16[6*IW +: IW]),
        .b_in     (layer_out_16[22*DW +: DW]),
        .b_in_idx (index_out_16[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[6*DW +: DW]),
        .a_out_idx(index_out_17[6*IW +: IW]),
        .b_out    (layer_out_17[22*DW +: DW]),
        .b_out_idx(index_out_17[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_7 (
        .a_in     (layer_out_16[7*DW +: DW]),
        .a_in_idx (index_out_16[7*IW +: IW]),
        .b_in     (layer_out_16[23*DW +: DW]),
        .b_in_idx (index_out_16[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[7*DW +: DW]),
        .a_out_idx(index_out_17[7*IW +: IW]),
        .b_out    (layer_out_17[23*DW +: DW]),
        .b_out_idx(index_out_17[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_8 (
        .a_in     (layer_out_16[8*DW +: DW]),
        .a_in_idx (index_out_16[8*IW +: IW]),
        .b_in     (layer_out_16[24*DW +: DW]),
        .b_in_idx (index_out_16[24*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[8*DW +: DW]),
        .a_out_idx(index_out_17[8*IW +: IW]),
        .b_out    (layer_out_17[24*DW +: DW]),
        .b_out_idx(index_out_17[24*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_9 (
        .a_in     (layer_out_16[9*DW +: DW]),
        .a_in_idx (index_out_16[9*IW +: IW]),
        .b_in     (layer_out_16[25*DW +: DW]),
        .b_in_idx (index_out_16[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[9*DW +: DW]),
        .a_out_idx(index_out_17[9*IW +: IW]),
        .b_out    (layer_out_17[25*DW +: DW]),
        .b_out_idx(index_out_17[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_10 (
        .a_in     (layer_out_16[10*DW +: DW]),
        .a_in_idx (index_out_16[10*IW +: IW]),
        .b_in     (layer_out_16[26*DW +: DW]),
        .b_in_idx (index_out_16[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[10*DW +: DW]),
        .a_out_idx(index_out_17[10*IW +: IW]),
        .b_out    (layer_out_17[26*DW +: DW]),
        .b_out_idx(index_out_17[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_11 (
        .a_in     (layer_out_16[11*DW +: DW]),
        .a_in_idx (index_out_16[11*IW +: IW]),
        .b_in     (layer_out_16[27*DW +: DW]),
        .b_in_idx (index_out_16[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[11*DW +: DW]),
        .a_out_idx(index_out_17[11*IW +: IW]),
        .b_out    (layer_out_17[27*DW +: DW]),
        .b_out_idx(index_out_17[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_12 (
        .a_in     (layer_out_16[12*DW +: DW]),
        .a_in_idx (index_out_16[12*IW +: IW]),
        .b_in     (layer_out_16[28*DW +: DW]),
        .b_in_idx (index_out_16[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[12*DW +: DW]),
        .a_out_idx(index_out_17[12*IW +: IW]),
        .b_out    (layer_out_17[28*DW +: DW]),
        .b_out_idx(index_out_17[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_13 (
        .a_in     (layer_out_16[13*DW +: DW]),
        .a_in_idx (index_out_16[13*IW +: IW]),
        .b_in     (layer_out_16[29*DW +: DW]),
        .b_in_idx (index_out_16[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[13*DW +: DW]),
        .a_out_idx(index_out_17[13*IW +: IW]),
        .b_out    (layer_out_17[29*DW +: DW]),
        .b_out_idx(index_out_17[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_14 (
        .a_in     (layer_out_16[14*DW +: DW]),
        .a_in_idx (index_out_16[14*IW +: IW]),
        .b_in     (layer_out_16[30*DW +: DW]),
        .b_in_idx (index_out_16[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[14*DW +: DW]),
        .a_out_idx(index_out_17[14*IW +: IW]),
        .b_out    (layer_out_17[30*DW +: DW]),
        .b_out_idx(index_out_17[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_15 (
        .a_in     (layer_out_16[15*DW +: DW]),
        .a_in_idx (index_out_16[15*IW +: IW]),
        .b_in     (layer_out_16[31*DW +: DW]),
        .b_in_idx (index_out_16[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[15*DW +: DW]),
        .a_out_idx(index_out_17[15*IW +: IW]),
        .b_out    (layer_out_17[31*DW +: DW]),
        .b_out_idx(index_out_17[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_16 (
        .a_in     (layer_out_16[32*DW +: DW]),
        .a_in_idx (index_out_16[32*IW +: IW]),
        .b_in     (layer_out_16[48*DW +: DW]),
        .b_in_idx (index_out_16[48*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[32*DW +: DW]),
        .a_out_idx(index_out_17[32*IW +: IW]),
        .b_out    (layer_out_17[48*DW +: DW]),
        .b_out_idx(index_out_17[48*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_17 (
        .a_in     (layer_out_16[33*DW +: DW]),
        .a_in_idx (index_out_16[33*IW +: IW]),
        .b_in     (layer_out_16[49*DW +: DW]),
        .b_in_idx (index_out_16[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[33*DW +: DW]),
        .a_out_idx(index_out_17[33*IW +: IW]),
        .b_out    (layer_out_17[49*DW +: DW]),
        .b_out_idx(index_out_17[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_18 (
        .a_in     (layer_out_16[34*DW +: DW]),
        .a_in_idx (index_out_16[34*IW +: IW]),
        .b_in     (layer_out_16[50*DW +: DW]),
        .b_in_idx (index_out_16[50*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[34*DW +: DW]),
        .a_out_idx(index_out_17[34*IW +: IW]),
        .b_out    (layer_out_17[50*DW +: DW]),
        .b_out_idx(index_out_17[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_19 (
        .a_in     (layer_out_16[35*DW +: DW]),
        .a_in_idx (index_out_16[35*IW +: IW]),
        .b_in     (layer_out_16[51*DW +: DW]),
        .b_in_idx (index_out_16[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[35*DW +: DW]),
        .a_out_idx(index_out_17[35*IW +: IW]),
        .b_out    (layer_out_17[51*DW +: DW]),
        .b_out_idx(index_out_17[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_20 (
        .a_in     (layer_out_16[36*DW +: DW]),
        .a_in_idx (index_out_16[36*IW +: IW]),
        .b_in     (layer_out_16[52*DW +: DW]),
        .b_in_idx (index_out_16[52*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[36*DW +: DW]),
        .a_out_idx(index_out_17[36*IW +: IW]),
        .b_out    (layer_out_17[52*DW +: DW]),
        .b_out_idx(index_out_17[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_21 (
        .a_in     (layer_out_16[37*DW +: DW]),
        .a_in_idx (index_out_16[37*IW +: IW]),
        .b_in     (layer_out_16[53*DW +: DW]),
        .b_in_idx (index_out_16[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[37*DW +: DW]),
        .a_out_idx(index_out_17[37*IW +: IW]),
        .b_out    (layer_out_17[53*DW +: DW]),
        .b_out_idx(index_out_17[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_22 (
        .a_in     (layer_out_16[38*DW +: DW]),
        .a_in_idx (index_out_16[38*IW +: IW]),
        .b_in     (layer_out_16[54*DW +: DW]),
        .b_in_idx (index_out_16[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[38*DW +: DW]),
        .a_out_idx(index_out_17[38*IW +: IW]),
        .b_out    (layer_out_17[54*DW +: DW]),
        .b_out_idx(index_out_17[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_23 (
        .a_in     (layer_out_16[39*DW +: DW]),
        .a_in_idx (index_out_16[39*IW +: IW]),
        .b_in     (layer_out_16[55*DW +: DW]),
        .b_in_idx (index_out_16[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[39*DW +: DW]),
        .a_out_idx(index_out_17[39*IW +: IW]),
        .b_out    (layer_out_17[55*DW +: DW]),
        .b_out_idx(index_out_17[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_24 (
        .a_in     (layer_out_16[40*DW +: DW]),
        .a_in_idx (index_out_16[40*IW +: IW]),
        .b_in     (layer_out_16[56*DW +: DW]),
        .b_in_idx (index_out_16[56*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[40*DW +: DW]),
        .a_out_idx(index_out_17[40*IW +: IW]),
        .b_out    (layer_out_17[56*DW +: DW]),
        .b_out_idx(index_out_17[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_25 (
        .a_in     (layer_out_16[41*DW +: DW]),
        .a_in_idx (index_out_16[41*IW +: IW]),
        .b_in     (layer_out_16[57*DW +: DW]),
        .b_in_idx (index_out_16[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[41*DW +: DW]),
        .a_out_idx(index_out_17[41*IW +: IW]),
        .b_out    (layer_out_17[57*DW +: DW]),
        .b_out_idx(index_out_17[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_26 (
        .a_in     (layer_out_16[42*DW +: DW]),
        .a_in_idx (index_out_16[42*IW +: IW]),
        .b_in     (layer_out_16[58*DW +: DW]),
        .b_in_idx (index_out_16[58*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[42*DW +: DW]),
        .a_out_idx(index_out_17[42*IW +: IW]),
        .b_out    (layer_out_17[58*DW +: DW]),
        .b_out_idx(index_out_17[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_27 (
        .a_in     (layer_out_16[43*DW +: DW]),
        .a_in_idx (index_out_16[43*IW +: IW]),
        .b_in     (layer_out_16[59*DW +: DW]),
        .b_in_idx (index_out_16[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[43*DW +: DW]),
        .a_out_idx(index_out_17[43*IW +: IW]),
        .b_out    (layer_out_17[59*DW +: DW]),
        .b_out_idx(index_out_17[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_28 (
        .a_in     (layer_out_16[44*DW +: DW]),
        .a_in_idx (index_out_16[44*IW +: IW]),
        .b_in     (layer_out_16[60*DW +: DW]),
        .b_in_idx (index_out_16[60*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[44*DW +: DW]),
        .a_out_idx(index_out_17[44*IW +: IW]),
        .b_out    (layer_out_17[60*DW +: DW]),
        .b_out_idx(index_out_17[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_29 (
        .a_in     (layer_out_16[45*DW +: DW]),
        .a_in_idx (index_out_16[45*IW +: IW]),
        .b_in     (layer_out_16[61*DW +: DW]),
        .b_in_idx (index_out_16[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[45*DW +: DW]),
        .a_out_idx(index_out_17[45*IW +: IW]),
        .b_out    (layer_out_17[61*DW +: DW]),
        .b_out_idx(index_out_17[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_30 (
        .a_in     (layer_out_16[46*DW +: DW]),
        .a_in_idx (index_out_16[46*IW +: IW]),
        .b_in     (layer_out_16[62*DW +: DW]),
        .b_in_idx (index_out_16[62*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[46*DW +: DW]),
        .a_out_idx(index_out_17[46*IW +: IW]),
        .b_out    (layer_out_17[62*DW +: DW]),
        .b_out_idx(index_out_17[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_17_31 (
        .a_in     (layer_out_16[47*DW +: DW]),
        .a_in_idx (index_out_16[47*IW +: IW]),
        .b_in     (layer_out_16[63*DW +: DW]),
        .b_in_idx (index_out_16[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_17[47*DW +: DW]),
        .a_out_idx(index_out_17[47*IW +: IW]),
        .b_out    (layer_out_17[63*DW +: DW]),
        .b_out_idx(index_out_17[63*IW +: IW])
    );

    assign data_out  = layer_out_17;
    assign index_out = index_out_17;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_4_pipe_5
// =============================================================================
module Bitonic_Sortor_Part_4_pipe_5 #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [64*DW-1:0] data_in,
    input  wire [64*IW-1:0] index_in,
    output wire [64*DW-1:0] data_out,
    output wire [64*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [64*DW-1:0] layer_out_18;
    wire [64*DW-1:0] layer_out_19;
    wire [64*DW-1:0] layer_out_20;
    wire [64*DW-1:0] layer_out_21;

    wire [64*IW-1:0] index_out_18;
    wire [64*IW-1:0] index_out_19;
    wire [64*IW-1:0] index_out_20;
    wire [64*IW-1:0] index_out_21;

    // -------------------------------------------------------------------------
    // Comparator instances
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Layer 18
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_0 (
        .a_in     (data_in[0*DW +: DW]),
        .a_in_idx (index_in[0*IW +: IW]),
        .b_in     (data_in[8*DW +: DW]),
        .b_in_idx (index_in[8*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[0*DW +: DW]),
        .a_out_idx(index_out_18[0*IW +: IW]),
        .b_out    (layer_out_18[8*DW +: DW]),
        .b_out_idx(index_out_18[8*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_1 (
        .a_in     (data_in[1*DW +: DW]),
        .a_in_idx (index_in[1*IW +: IW]),
        .b_in     (data_in[9*DW +: DW]),
        .b_in_idx (index_in[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[1*DW +: DW]),
        .a_out_idx(index_out_18[1*IW +: IW]),
        .b_out    (layer_out_18[9*DW +: DW]),
        .b_out_idx(index_out_18[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_2 (
        .a_in     (data_in[2*DW +: DW]),
        .a_in_idx (index_in[2*IW +: IW]),
        .b_in     (data_in[10*DW +: DW]),
        .b_in_idx (index_in[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[2*DW +: DW]),
        .a_out_idx(index_out_18[2*IW +: IW]),
        .b_out    (layer_out_18[10*DW +: DW]),
        .b_out_idx(index_out_18[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_3 (
        .a_in     (data_in[3*DW +: DW]),
        .a_in_idx (index_in[3*IW +: IW]),
        .b_in     (data_in[11*DW +: DW]),
        .b_in_idx (index_in[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[3*DW +: DW]),
        .a_out_idx(index_out_18[3*IW +: IW]),
        .b_out    (layer_out_18[11*DW +: DW]),
        .b_out_idx(index_out_18[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_4 (
        .a_in     (data_in[4*DW +: DW]),
        .a_in_idx (index_in[4*IW +: IW]),
        .b_in     (data_in[12*DW +: DW]),
        .b_in_idx (index_in[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[4*DW +: DW]),
        .a_out_idx(index_out_18[4*IW +: IW]),
        .b_out    (layer_out_18[12*DW +: DW]),
        .b_out_idx(index_out_18[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_5 (
        .a_in     (data_in[5*DW +: DW]),
        .a_in_idx (index_in[5*IW +: IW]),
        .b_in     (data_in[13*DW +: DW]),
        .b_in_idx (index_in[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[5*DW +: DW]),
        .a_out_idx(index_out_18[5*IW +: IW]),
        .b_out    (layer_out_18[13*DW +: DW]),
        .b_out_idx(index_out_18[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_6 (
        .a_in     (data_in[6*DW +: DW]),
        .a_in_idx (index_in[6*IW +: IW]),
        .b_in     (data_in[14*DW +: DW]),
        .b_in_idx (index_in[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[6*DW +: DW]),
        .a_out_idx(index_out_18[6*IW +: IW]),
        .b_out    (layer_out_18[14*DW +: DW]),
        .b_out_idx(index_out_18[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_7 (
        .a_in     (data_in[7*DW +: DW]),
        .a_in_idx (index_in[7*IW +: IW]),
        .b_in     (data_in[15*DW +: DW]),
        .b_in_idx (index_in[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[7*DW +: DW]),
        .a_out_idx(index_out_18[7*IW +: IW]),
        .b_out    (layer_out_18[15*DW +: DW]),
        .b_out_idx(index_out_18[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_8 (
        .a_in     (data_in[16*DW +: DW]),
        .a_in_idx (index_in[16*IW +: IW]),
        .b_in     (data_in[24*DW +: DW]),
        .b_in_idx (index_in[24*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[16*DW +: DW]),
        .a_out_idx(index_out_18[16*IW +: IW]),
        .b_out    (layer_out_18[24*DW +: DW]),
        .b_out_idx(index_out_18[24*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_9 (
        .a_in     (data_in[17*DW +: DW]),
        .a_in_idx (index_in[17*IW +: IW]),
        .b_in     (data_in[25*DW +: DW]),
        .b_in_idx (index_in[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[17*DW +: DW]),
        .a_out_idx(index_out_18[17*IW +: IW]),
        .b_out    (layer_out_18[25*DW +: DW]),
        .b_out_idx(index_out_18[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_10 (
        .a_in     (data_in[18*DW +: DW]),
        .a_in_idx (index_in[18*IW +: IW]),
        .b_in     (data_in[26*DW +: DW]),
        .b_in_idx (index_in[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[18*DW +: DW]),
        .a_out_idx(index_out_18[18*IW +: IW]),
        .b_out    (layer_out_18[26*DW +: DW]),
        .b_out_idx(index_out_18[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_11 (
        .a_in     (data_in[19*DW +: DW]),
        .a_in_idx (index_in[19*IW +: IW]),
        .b_in     (data_in[27*DW +: DW]),
        .b_in_idx (index_in[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[19*DW +: DW]),
        .a_out_idx(index_out_18[19*IW +: IW]),
        .b_out    (layer_out_18[27*DW +: DW]),
        .b_out_idx(index_out_18[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_12 (
        .a_in     (data_in[20*DW +: DW]),
        .a_in_idx (index_in[20*IW +: IW]),
        .b_in     (data_in[28*DW +: DW]),
        .b_in_idx (index_in[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[20*DW +: DW]),
        .a_out_idx(index_out_18[20*IW +: IW]),
        .b_out    (layer_out_18[28*DW +: DW]),
        .b_out_idx(index_out_18[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_13 (
        .a_in     (data_in[21*DW +: DW]),
        .a_in_idx (index_in[21*IW +: IW]),
        .b_in     (data_in[29*DW +: DW]),
        .b_in_idx (index_in[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[21*DW +: DW]),
        .a_out_idx(index_out_18[21*IW +: IW]),
        .b_out    (layer_out_18[29*DW +: DW]),
        .b_out_idx(index_out_18[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_14 (
        .a_in     (data_in[22*DW +: DW]),
        .a_in_idx (index_in[22*IW +: IW]),
        .b_in     (data_in[30*DW +: DW]),
        .b_in_idx (index_in[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[22*DW +: DW]),
        .a_out_idx(index_out_18[22*IW +: IW]),
        .b_out    (layer_out_18[30*DW +: DW]),
        .b_out_idx(index_out_18[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_15 (
        .a_in     (data_in[23*DW +: DW]),
        .a_in_idx (index_in[23*IW +: IW]),
        .b_in     (data_in[31*DW +: DW]),
        .b_in_idx (index_in[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[23*DW +: DW]),
        .a_out_idx(index_out_18[23*IW +: IW]),
        .b_out    (layer_out_18[31*DW +: DW]),
        .b_out_idx(index_out_18[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_16 (
        .a_in     (data_in[32*DW +: DW]),
        .a_in_idx (index_in[32*IW +: IW]),
        .b_in     (data_in[40*DW +: DW]),
        .b_in_idx (index_in[40*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[32*DW +: DW]),
        .a_out_idx(index_out_18[32*IW +: IW]),
        .b_out    (layer_out_18[40*DW +: DW]),
        .b_out_idx(index_out_18[40*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_17 (
        .a_in     (data_in[33*DW +: DW]),
        .a_in_idx (index_in[33*IW +: IW]),
        .b_in     (data_in[41*DW +: DW]),
        .b_in_idx (index_in[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[33*DW +: DW]),
        .a_out_idx(index_out_18[33*IW +: IW]),
        .b_out    (layer_out_18[41*DW +: DW]),
        .b_out_idx(index_out_18[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_18 (
        .a_in     (data_in[34*DW +: DW]),
        .a_in_idx (index_in[34*IW +: IW]),
        .b_in     (data_in[42*DW +: DW]),
        .b_in_idx (index_in[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[34*DW +: DW]),
        .a_out_idx(index_out_18[34*IW +: IW]),
        .b_out    (layer_out_18[42*DW +: DW]),
        .b_out_idx(index_out_18[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_19 (
        .a_in     (data_in[35*DW +: DW]),
        .a_in_idx (index_in[35*IW +: IW]),
        .b_in     (data_in[43*DW +: DW]),
        .b_in_idx (index_in[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[35*DW +: DW]),
        .a_out_idx(index_out_18[35*IW +: IW]),
        .b_out    (layer_out_18[43*DW +: DW]),
        .b_out_idx(index_out_18[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_20 (
        .a_in     (data_in[36*DW +: DW]),
        .a_in_idx (index_in[36*IW +: IW]),
        .b_in     (data_in[44*DW +: DW]),
        .b_in_idx (index_in[44*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[36*DW +: DW]),
        .a_out_idx(index_out_18[36*IW +: IW]),
        .b_out    (layer_out_18[44*DW +: DW]),
        .b_out_idx(index_out_18[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_21 (
        .a_in     (data_in[37*DW +: DW]),
        .a_in_idx (index_in[37*IW +: IW]),
        .b_in     (data_in[45*DW +: DW]),
        .b_in_idx (index_in[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[37*DW +: DW]),
        .a_out_idx(index_out_18[37*IW +: IW]),
        .b_out    (layer_out_18[45*DW +: DW]),
        .b_out_idx(index_out_18[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_22 (
        .a_in     (data_in[38*DW +: DW]),
        .a_in_idx (index_in[38*IW +: IW]),
        .b_in     (data_in[46*DW +: DW]),
        .b_in_idx (index_in[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[38*DW +: DW]),
        .a_out_idx(index_out_18[38*IW +: IW]),
        .b_out    (layer_out_18[46*DW +: DW]),
        .b_out_idx(index_out_18[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_23 (
        .a_in     (data_in[39*DW +: DW]),
        .a_in_idx (index_in[39*IW +: IW]),
        .b_in     (data_in[47*DW +: DW]),
        .b_in_idx (index_in[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[39*DW +: DW]),
        .a_out_idx(index_out_18[39*IW +: IW]),
        .b_out    (layer_out_18[47*DW +: DW]),
        .b_out_idx(index_out_18[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_24 (
        .a_in     (data_in[48*DW +: DW]),
        .a_in_idx (index_in[48*IW +: IW]),
        .b_in     (data_in[56*DW +: DW]),
        .b_in_idx (index_in[56*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[48*DW +: DW]),
        .a_out_idx(index_out_18[48*IW +: IW]),
        .b_out    (layer_out_18[56*DW +: DW]),
        .b_out_idx(index_out_18[56*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_25 (
        .a_in     (data_in[49*DW +: DW]),
        .a_in_idx (index_in[49*IW +: IW]),
        .b_in     (data_in[57*DW +: DW]),
        .b_in_idx (index_in[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[49*DW +: DW]),
        .a_out_idx(index_out_18[49*IW +: IW]),
        .b_out    (layer_out_18[57*DW +: DW]),
        .b_out_idx(index_out_18[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_26 (
        .a_in     (data_in[50*DW +: DW]),
        .a_in_idx (index_in[50*IW +: IW]),
        .b_in     (data_in[58*DW +: DW]),
        .b_in_idx (index_in[58*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[50*DW +: DW]),
        .a_out_idx(index_out_18[50*IW +: IW]),
        .b_out    (layer_out_18[58*DW +: DW]),
        .b_out_idx(index_out_18[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_27 (
        .a_in     (data_in[51*DW +: DW]),
        .a_in_idx (index_in[51*IW +: IW]),
        .b_in     (data_in[59*DW +: DW]),
        .b_in_idx (index_in[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[51*DW +: DW]),
        .a_out_idx(index_out_18[51*IW +: IW]),
        .b_out    (layer_out_18[59*DW +: DW]),
        .b_out_idx(index_out_18[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_28 (
        .a_in     (data_in[52*DW +: DW]),
        .a_in_idx (index_in[52*IW +: IW]),
        .b_in     (data_in[60*DW +: DW]),
        .b_in_idx (index_in[60*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[52*DW +: DW]),
        .a_out_idx(index_out_18[52*IW +: IW]),
        .b_out    (layer_out_18[60*DW +: DW]),
        .b_out_idx(index_out_18[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_29 (
        .a_in     (data_in[53*DW +: DW]),
        .a_in_idx (index_in[53*IW +: IW]),
        .b_in     (data_in[61*DW +: DW]),
        .b_in_idx (index_in[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[53*DW +: DW]),
        .a_out_idx(index_out_18[53*IW +: IW]),
        .b_out    (layer_out_18[61*DW +: DW]),
        .b_out_idx(index_out_18[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_30 (
        .a_in     (data_in[54*DW +: DW]),
        .a_in_idx (index_in[54*IW +: IW]),
        .b_in     (data_in[62*DW +: DW]),
        .b_in_idx (index_in[62*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[54*DW +: DW]),
        .a_out_idx(index_out_18[54*IW +: IW]),
        .b_out    (layer_out_18[62*DW +: DW]),
        .b_out_idx(index_out_18[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_18_31 (
        .a_in     (data_in[55*DW +: DW]),
        .a_in_idx (index_in[55*IW +: IW]),
        .b_in     (data_in[63*DW +: DW]),
        .b_in_idx (index_in[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_18[55*DW +: DW]),
        .a_out_idx(index_out_18[55*IW +: IW]),
        .b_out    (layer_out_18[63*DW +: DW]),
        .b_out_idx(index_out_18[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 19
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_0 (
        .a_in     (layer_out_18[0*DW +: DW]),
        .a_in_idx (index_out_18[0*IW +: IW]),
        .b_in     (layer_out_18[4*DW +: DW]),
        .b_in_idx (index_out_18[4*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[0*DW +: DW]),
        .a_out_idx(index_out_19[0*IW +: IW]),
        .b_out    (layer_out_19[4*DW +: DW]),
        .b_out_idx(index_out_19[4*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_1 (
        .a_in     (layer_out_18[1*DW +: DW]),
        .a_in_idx (index_out_18[1*IW +: IW]),
        .b_in     (layer_out_18[5*DW +: DW]),
        .b_in_idx (index_out_18[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[1*DW +: DW]),
        .a_out_idx(index_out_19[1*IW +: IW]),
        .b_out    (layer_out_19[5*DW +: DW]),
        .b_out_idx(index_out_19[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_2 (
        .a_in     (layer_out_18[2*DW +: DW]),
        .a_in_idx (index_out_18[2*IW +: IW]),
        .b_in     (layer_out_18[6*DW +: DW]),
        .b_in_idx (index_out_18[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[2*DW +: DW]),
        .a_out_idx(index_out_19[2*IW +: IW]),
        .b_out    (layer_out_19[6*DW +: DW]),
        .b_out_idx(index_out_19[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_3 (
        .a_in     (layer_out_18[3*DW +: DW]),
        .a_in_idx (index_out_18[3*IW +: IW]),
        .b_in     (layer_out_18[7*DW +: DW]),
        .b_in_idx (index_out_18[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[3*DW +: DW]),
        .a_out_idx(index_out_19[3*IW +: IW]),
        .b_out    (layer_out_19[7*DW +: DW]),
        .b_out_idx(index_out_19[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_4 (
        .a_in     (layer_out_18[8*DW +: DW]),
        .a_in_idx (index_out_18[8*IW +: IW]),
        .b_in     (layer_out_18[12*DW +: DW]),
        .b_in_idx (index_out_18[12*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[8*DW +: DW]),
        .a_out_idx(index_out_19[8*IW +: IW]),
        .b_out    (layer_out_19[12*DW +: DW]),
        .b_out_idx(index_out_19[12*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_5 (
        .a_in     (layer_out_18[9*DW +: DW]),
        .a_in_idx (index_out_18[9*IW +: IW]),
        .b_in     (layer_out_18[13*DW +: DW]),
        .b_in_idx (index_out_18[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[9*DW +: DW]),
        .a_out_idx(index_out_19[9*IW +: IW]),
        .b_out    (layer_out_19[13*DW +: DW]),
        .b_out_idx(index_out_19[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_6 (
        .a_in     (layer_out_18[10*DW +: DW]),
        .a_in_idx (index_out_18[10*IW +: IW]),
        .b_in     (layer_out_18[14*DW +: DW]),
        .b_in_idx (index_out_18[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[10*DW +: DW]),
        .a_out_idx(index_out_19[10*IW +: IW]),
        .b_out    (layer_out_19[14*DW +: DW]),
        .b_out_idx(index_out_19[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_7 (
        .a_in     (layer_out_18[11*DW +: DW]),
        .a_in_idx (index_out_18[11*IW +: IW]),
        .b_in     (layer_out_18[15*DW +: DW]),
        .b_in_idx (index_out_18[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[11*DW +: DW]),
        .a_out_idx(index_out_19[11*IW +: IW]),
        .b_out    (layer_out_19[15*DW +: DW]),
        .b_out_idx(index_out_19[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_8 (
        .a_in     (layer_out_18[16*DW +: DW]),
        .a_in_idx (index_out_18[16*IW +: IW]),
        .b_in     (layer_out_18[20*DW +: DW]),
        .b_in_idx (index_out_18[20*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[16*DW +: DW]),
        .a_out_idx(index_out_19[16*IW +: IW]),
        .b_out    (layer_out_19[20*DW +: DW]),
        .b_out_idx(index_out_19[20*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_9 (
        .a_in     (layer_out_18[17*DW +: DW]),
        .a_in_idx (index_out_18[17*IW +: IW]),
        .b_in     (layer_out_18[21*DW +: DW]),
        .b_in_idx (index_out_18[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[17*DW +: DW]),
        .a_out_idx(index_out_19[17*IW +: IW]),
        .b_out    (layer_out_19[21*DW +: DW]),
        .b_out_idx(index_out_19[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_10 (
        .a_in     (layer_out_18[18*DW +: DW]),
        .a_in_idx (index_out_18[18*IW +: IW]),
        .b_in     (layer_out_18[22*DW +: DW]),
        .b_in_idx (index_out_18[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[18*DW +: DW]),
        .a_out_idx(index_out_19[18*IW +: IW]),
        .b_out    (layer_out_19[22*DW +: DW]),
        .b_out_idx(index_out_19[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_11 (
        .a_in     (layer_out_18[19*DW +: DW]),
        .a_in_idx (index_out_18[19*IW +: IW]),
        .b_in     (layer_out_18[23*DW +: DW]),
        .b_in_idx (index_out_18[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[19*DW +: DW]),
        .a_out_idx(index_out_19[19*IW +: IW]),
        .b_out    (layer_out_19[23*DW +: DW]),
        .b_out_idx(index_out_19[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_12 (
        .a_in     (layer_out_18[24*DW +: DW]),
        .a_in_idx (index_out_18[24*IW +: IW]),
        .b_in     (layer_out_18[28*DW +: DW]),
        .b_in_idx (index_out_18[28*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[24*DW +: DW]),
        .a_out_idx(index_out_19[24*IW +: IW]),
        .b_out    (layer_out_19[28*DW +: DW]),
        .b_out_idx(index_out_19[28*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_13 (
        .a_in     (layer_out_18[25*DW +: DW]),
        .a_in_idx (index_out_18[25*IW +: IW]),
        .b_in     (layer_out_18[29*DW +: DW]),
        .b_in_idx (index_out_18[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[25*DW +: DW]),
        .a_out_idx(index_out_19[25*IW +: IW]),
        .b_out    (layer_out_19[29*DW +: DW]),
        .b_out_idx(index_out_19[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_14 (
        .a_in     (layer_out_18[26*DW +: DW]),
        .a_in_idx (index_out_18[26*IW +: IW]),
        .b_in     (layer_out_18[30*DW +: DW]),
        .b_in_idx (index_out_18[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[26*DW +: DW]),
        .a_out_idx(index_out_19[26*IW +: IW]),
        .b_out    (layer_out_19[30*DW +: DW]),
        .b_out_idx(index_out_19[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_15 (
        .a_in     (layer_out_18[27*DW +: DW]),
        .a_in_idx (index_out_18[27*IW +: IW]),
        .b_in     (layer_out_18[31*DW +: DW]),
        .b_in_idx (index_out_18[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[27*DW +: DW]),
        .a_out_idx(index_out_19[27*IW +: IW]),
        .b_out    (layer_out_19[31*DW +: DW]),
        .b_out_idx(index_out_19[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_16 (
        .a_in     (layer_out_18[32*DW +: DW]),
        .a_in_idx (index_out_18[32*IW +: IW]),
        .b_in     (layer_out_18[36*DW +: DW]),
        .b_in_idx (index_out_18[36*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[32*DW +: DW]),
        .a_out_idx(index_out_19[32*IW +: IW]),
        .b_out    (layer_out_19[36*DW +: DW]),
        .b_out_idx(index_out_19[36*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_17 (
        .a_in     (layer_out_18[33*DW +: DW]),
        .a_in_idx (index_out_18[33*IW +: IW]),
        .b_in     (layer_out_18[37*DW +: DW]),
        .b_in_idx (index_out_18[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[33*DW +: DW]),
        .a_out_idx(index_out_19[33*IW +: IW]),
        .b_out    (layer_out_19[37*DW +: DW]),
        .b_out_idx(index_out_19[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_18 (
        .a_in     (layer_out_18[34*DW +: DW]),
        .a_in_idx (index_out_18[34*IW +: IW]),
        .b_in     (layer_out_18[38*DW +: DW]),
        .b_in_idx (index_out_18[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[34*DW +: DW]),
        .a_out_idx(index_out_19[34*IW +: IW]),
        .b_out    (layer_out_19[38*DW +: DW]),
        .b_out_idx(index_out_19[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_19 (
        .a_in     (layer_out_18[35*DW +: DW]),
        .a_in_idx (index_out_18[35*IW +: IW]),
        .b_in     (layer_out_18[39*DW +: DW]),
        .b_in_idx (index_out_18[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[35*DW +: DW]),
        .a_out_idx(index_out_19[35*IW +: IW]),
        .b_out    (layer_out_19[39*DW +: DW]),
        .b_out_idx(index_out_19[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_20 (
        .a_in     (layer_out_18[40*DW +: DW]),
        .a_in_idx (index_out_18[40*IW +: IW]),
        .b_in     (layer_out_18[44*DW +: DW]),
        .b_in_idx (index_out_18[44*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[40*DW +: DW]),
        .a_out_idx(index_out_19[40*IW +: IW]),
        .b_out    (layer_out_19[44*DW +: DW]),
        .b_out_idx(index_out_19[44*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_21 (
        .a_in     (layer_out_18[41*DW +: DW]),
        .a_in_idx (index_out_18[41*IW +: IW]),
        .b_in     (layer_out_18[45*DW +: DW]),
        .b_in_idx (index_out_18[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[41*DW +: DW]),
        .a_out_idx(index_out_19[41*IW +: IW]),
        .b_out    (layer_out_19[45*DW +: DW]),
        .b_out_idx(index_out_19[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_22 (
        .a_in     (layer_out_18[42*DW +: DW]),
        .a_in_idx (index_out_18[42*IW +: IW]),
        .b_in     (layer_out_18[46*DW +: DW]),
        .b_in_idx (index_out_18[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[42*DW +: DW]),
        .a_out_idx(index_out_19[42*IW +: IW]),
        .b_out    (layer_out_19[46*DW +: DW]),
        .b_out_idx(index_out_19[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_23 (
        .a_in     (layer_out_18[43*DW +: DW]),
        .a_in_idx (index_out_18[43*IW +: IW]),
        .b_in     (layer_out_18[47*DW +: DW]),
        .b_in_idx (index_out_18[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[43*DW +: DW]),
        .a_out_idx(index_out_19[43*IW +: IW]),
        .b_out    (layer_out_19[47*DW +: DW]),
        .b_out_idx(index_out_19[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_24 (
        .a_in     (layer_out_18[48*DW +: DW]),
        .a_in_idx (index_out_18[48*IW +: IW]),
        .b_in     (layer_out_18[52*DW +: DW]),
        .b_in_idx (index_out_18[52*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[48*DW +: DW]),
        .a_out_idx(index_out_19[48*IW +: IW]),
        .b_out    (layer_out_19[52*DW +: DW]),
        .b_out_idx(index_out_19[52*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_25 (
        .a_in     (layer_out_18[49*DW +: DW]),
        .a_in_idx (index_out_18[49*IW +: IW]),
        .b_in     (layer_out_18[53*DW +: DW]),
        .b_in_idx (index_out_18[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[49*DW +: DW]),
        .a_out_idx(index_out_19[49*IW +: IW]),
        .b_out    (layer_out_19[53*DW +: DW]),
        .b_out_idx(index_out_19[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_26 (
        .a_in     (layer_out_18[50*DW +: DW]),
        .a_in_idx (index_out_18[50*IW +: IW]),
        .b_in     (layer_out_18[54*DW +: DW]),
        .b_in_idx (index_out_18[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[50*DW +: DW]),
        .a_out_idx(index_out_19[50*IW +: IW]),
        .b_out    (layer_out_19[54*DW +: DW]),
        .b_out_idx(index_out_19[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_27 (
        .a_in     (layer_out_18[51*DW +: DW]),
        .a_in_idx (index_out_18[51*IW +: IW]),
        .b_in     (layer_out_18[55*DW +: DW]),
        .b_in_idx (index_out_18[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[51*DW +: DW]),
        .a_out_idx(index_out_19[51*IW +: IW]),
        .b_out    (layer_out_19[55*DW +: DW]),
        .b_out_idx(index_out_19[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_28 (
        .a_in     (layer_out_18[56*DW +: DW]),
        .a_in_idx (index_out_18[56*IW +: IW]),
        .b_in     (layer_out_18[60*DW +: DW]),
        .b_in_idx (index_out_18[60*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[56*DW +: DW]),
        .a_out_idx(index_out_19[56*IW +: IW]),
        .b_out    (layer_out_19[60*DW +: DW]),
        .b_out_idx(index_out_19[60*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_29 (
        .a_in     (layer_out_18[57*DW +: DW]),
        .a_in_idx (index_out_18[57*IW +: IW]),
        .b_in     (layer_out_18[61*DW +: DW]),
        .b_in_idx (index_out_18[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[57*DW +: DW]),
        .a_out_idx(index_out_19[57*IW +: IW]),
        .b_out    (layer_out_19[61*DW +: DW]),
        .b_out_idx(index_out_19[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_30 (
        .a_in     (layer_out_18[58*DW +: DW]),
        .a_in_idx (index_out_18[58*IW +: IW]),
        .b_in     (layer_out_18[62*DW +: DW]),
        .b_in_idx (index_out_18[62*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[58*DW +: DW]),
        .a_out_idx(index_out_19[58*IW +: IW]),
        .b_out    (layer_out_19[62*DW +: DW]),
        .b_out_idx(index_out_19[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_19_31 (
        .a_in     (layer_out_18[59*DW +: DW]),
        .a_in_idx (index_out_18[59*IW +: IW]),
        .b_in     (layer_out_18[63*DW +: DW]),
        .b_in_idx (index_out_18[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_19[59*DW +: DW]),
        .a_out_idx(index_out_19[59*IW +: IW]),
        .b_out    (layer_out_19[63*DW +: DW]),
        .b_out_idx(index_out_19[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 20
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_0 (
        .a_in     (layer_out_19[0*DW +: DW]),
        .a_in_idx (index_out_19[0*IW +: IW]),
        .b_in     (layer_out_19[2*DW +: DW]),
        .b_in_idx (index_out_19[2*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[0*DW +: DW]),
        .a_out_idx(index_out_20[0*IW +: IW]),
        .b_out    (layer_out_20[2*DW +: DW]),
        .b_out_idx(index_out_20[2*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_1 (
        .a_in     (layer_out_19[1*DW +: DW]),
        .a_in_idx (index_out_19[1*IW +: IW]),
        .b_in     (layer_out_19[3*DW +: DW]),
        .b_in_idx (index_out_19[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[1*DW +: DW]),
        .a_out_idx(index_out_20[1*IW +: IW]),
        .b_out    (layer_out_20[3*DW +: DW]),
        .b_out_idx(index_out_20[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_2 (
        .a_in     (layer_out_19[4*DW +: DW]),
        .a_in_idx (index_out_19[4*IW +: IW]),
        .b_in     (layer_out_19[6*DW +: DW]),
        .b_in_idx (index_out_19[6*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[4*DW +: DW]),
        .a_out_idx(index_out_20[4*IW +: IW]),
        .b_out    (layer_out_20[6*DW +: DW]),
        .b_out_idx(index_out_20[6*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_3 (
        .a_in     (layer_out_19[5*DW +: DW]),
        .a_in_idx (index_out_19[5*IW +: IW]),
        .b_in     (layer_out_19[7*DW +: DW]),
        .b_in_idx (index_out_19[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[5*DW +: DW]),
        .a_out_idx(index_out_20[5*IW +: IW]),
        .b_out    (layer_out_20[7*DW +: DW]),
        .b_out_idx(index_out_20[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_4 (
        .a_in     (layer_out_19[8*DW +: DW]),
        .a_in_idx (index_out_19[8*IW +: IW]),
        .b_in     (layer_out_19[10*DW +: DW]),
        .b_in_idx (index_out_19[10*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[8*DW +: DW]),
        .a_out_idx(index_out_20[8*IW +: IW]),
        .b_out    (layer_out_20[10*DW +: DW]),
        .b_out_idx(index_out_20[10*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_5 (
        .a_in     (layer_out_19[9*DW +: DW]),
        .a_in_idx (index_out_19[9*IW +: IW]),
        .b_in     (layer_out_19[11*DW +: DW]),
        .b_in_idx (index_out_19[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[9*DW +: DW]),
        .a_out_idx(index_out_20[9*IW +: IW]),
        .b_out    (layer_out_20[11*DW +: DW]),
        .b_out_idx(index_out_20[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_6 (
        .a_in     (layer_out_19[12*DW +: DW]),
        .a_in_idx (index_out_19[12*IW +: IW]),
        .b_in     (layer_out_19[14*DW +: DW]),
        .b_in_idx (index_out_19[14*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[12*DW +: DW]),
        .a_out_idx(index_out_20[12*IW +: IW]),
        .b_out    (layer_out_20[14*DW +: DW]),
        .b_out_idx(index_out_20[14*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_7 (
        .a_in     (layer_out_19[13*DW +: DW]),
        .a_in_idx (index_out_19[13*IW +: IW]),
        .b_in     (layer_out_19[15*DW +: DW]),
        .b_in_idx (index_out_19[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[13*DW +: DW]),
        .a_out_idx(index_out_20[13*IW +: IW]),
        .b_out    (layer_out_20[15*DW +: DW]),
        .b_out_idx(index_out_20[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_8 (
        .a_in     (layer_out_19[16*DW +: DW]),
        .a_in_idx (index_out_19[16*IW +: IW]),
        .b_in     (layer_out_19[18*DW +: DW]),
        .b_in_idx (index_out_19[18*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[16*DW +: DW]),
        .a_out_idx(index_out_20[16*IW +: IW]),
        .b_out    (layer_out_20[18*DW +: DW]),
        .b_out_idx(index_out_20[18*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_9 (
        .a_in     (layer_out_19[17*DW +: DW]),
        .a_in_idx (index_out_19[17*IW +: IW]),
        .b_in     (layer_out_19[19*DW +: DW]),
        .b_in_idx (index_out_19[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[17*DW +: DW]),
        .a_out_idx(index_out_20[17*IW +: IW]),
        .b_out    (layer_out_20[19*DW +: DW]),
        .b_out_idx(index_out_20[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_10 (
        .a_in     (layer_out_19[20*DW +: DW]),
        .a_in_idx (index_out_19[20*IW +: IW]),
        .b_in     (layer_out_19[22*DW +: DW]),
        .b_in_idx (index_out_19[22*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[20*DW +: DW]),
        .a_out_idx(index_out_20[20*IW +: IW]),
        .b_out    (layer_out_20[22*DW +: DW]),
        .b_out_idx(index_out_20[22*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_11 (
        .a_in     (layer_out_19[21*DW +: DW]),
        .a_in_idx (index_out_19[21*IW +: IW]),
        .b_in     (layer_out_19[23*DW +: DW]),
        .b_in_idx (index_out_19[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[21*DW +: DW]),
        .a_out_idx(index_out_20[21*IW +: IW]),
        .b_out    (layer_out_20[23*DW +: DW]),
        .b_out_idx(index_out_20[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_12 (
        .a_in     (layer_out_19[24*DW +: DW]),
        .a_in_idx (index_out_19[24*IW +: IW]),
        .b_in     (layer_out_19[26*DW +: DW]),
        .b_in_idx (index_out_19[26*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[24*DW +: DW]),
        .a_out_idx(index_out_20[24*IW +: IW]),
        .b_out    (layer_out_20[26*DW +: DW]),
        .b_out_idx(index_out_20[26*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_13 (
        .a_in     (layer_out_19[25*DW +: DW]),
        .a_in_idx (index_out_19[25*IW +: IW]),
        .b_in     (layer_out_19[27*DW +: DW]),
        .b_in_idx (index_out_19[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[25*DW +: DW]),
        .a_out_idx(index_out_20[25*IW +: IW]),
        .b_out    (layer_out_20[27*DW +: DW]),
        .b_out_idx(index_out_20[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_14 (
        .a_in     (layer_out_19[28*DW +: DW]),
        .a_in_idx (index_out_19[28*IW +: IW]),
        .b_in     (layer_out_19[30*DW +: DW]),
        .b_in_idx (index_out_19[30*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[28*DW +: DW]),
        .a_out_idx(index_out_20[28*IW +: IW]),
        .b_out    (layer_out_20[30*DW +: DW]),
        .b_out_idx(index_out_20[30*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_15 (
        .a_in     (layer_out_19[29*DW +: DW]),
        .a_in_idx (index_out_19[29*IW +: IW]),
        .b_in     (layer_out_19[31*DW +: DW]),
        .b_in_idx (index_out_19[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[29*DW +: DW]),
        .a_out_idx(index_out_20[29*IW +: IW]),
        .b_out    (layer_out_20[31*DW +: DW]),
        .b_out_idx(index_out_20[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_16 (
        .a_in     (layer_out_19[32*DW +: DW]),
        .a_in_idx (index_out_19[32*IW +: IW]),
        .b_in     (layer_out_19[34*DW +: DW]),
        .b_in_idx (index_out_19[34*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[32*DW +: DW]),
        .a_out_idx(index_out_20[32*IW +: IW]),
        .b_out    (layer_out_20[34*DW +: DW]),
        .b_out_idx(index_out_20[34*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_17 (
        .a_in     (layer_out_19[33*DW +: DW]),
        .a_in_idx (index_out_19[33*IW +: IW]),
        .b_in     (layer_out_19[35*DW +: DW]),
        .b_in_idx (index_out_19[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[33*DW +: DW]),
        .a_out_idx(index_out_20[33*IW +: IW]),
        .b_out    (layer_out_20[35*DW +: DW]),
        .b_out_idx(index_out_20[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_18 (
        .a_in     (layer_out_19[36*DW +: DW]),
        .a_in_idx (index_out_19[36*IW +: IW]),
        .b_in     (layer_out_19[38*DW +: DW]),
        .b_in_idx (index_out_19[38*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[36*DW +: DW]),
        .a_out_idx(index_out_20[36*IW +: IW]),
        .b_out    (layer_out_20[38*DW +: DW]),
        .b_out_idx(index_out_20[38*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_19 (
        .a_in     (layer_out_19[37*DW +: DW]),
        .a_in_idx (index_out_19[37*IW +: IW]),
        .b_in     (layer_out_19[39*DW +: DW]),
        .b_in_idx (index_out_19[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[37*DW +: DW]),
        .a_out_idx(index_out_20[37*IW +: IW]),
        .b_out    (layer_out_20[39*DW +: DW]),
        .b_out_idx(index_out_20[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_20 (
        .a_in     (layer_out_19[40*DW +: DW]),
        .a_in_idx (index_out_19[40*IW +: IW]),
        .b_in     (layer_out_19[42*DW +: DW]),
        .b_in_idx (index_out_19[42*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[40*DW +: DW]),
        .a_out_idx(index_out_20[40*IW +: IW]),
        .b_out    (layer_out_20[42*DW +: DW]),
        .b_out_idx(index_out_20[42*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_21 (
        .a_in     (layer_out_19[41*DW +: DW]),
        .a_in_idx (index_out_19[41*IW +: IW]),
        .b_in     (layer_out_19[43*DW +: DW]),
        .b_in_idx (index_out_19[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[41*DW +: DW]),
        .a_out_idx(index_out_20[41*IW +: IW]),
        .b_out    (layer_out_20[43*DW +: DW]),
        .b_out_idx(index_out_20[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_22 (
        .a_in     (layer_out_19[44*DW +: DW]),
        .a_in_idx (index_out_19[44*IW +: IW]),
        .b_in     (layer_out_19[46*DW +: DW]),
        .b_in_idx (index_out_19[46*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[44*DW +: DW]),
        .a_out_idx(index_out_20[44*IW +: IW]),
        .b_out    (layer_out_20[46*DW +: DW]),
        .b_out_idx(index_out_20[46*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_23 (
        .a_in     (layer_out_19[45*DW +: DW]),
        .a_in_idx (index_out_19[45*IW +: IW]),
        .b_in     (layer_out_19[47*DW +: DW]),
        .b_in_idx (index_out_19[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[45*DW +: DW]),
        .a_out_idx(index_out_20[45*IW +: IW]),
        .b_out    (layer_out_20[47*DW +: DW]),
        .b_out_idx(index_out_20[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_24 (
        .a_in     (layer_out_19[48*DW +: DW]),
        .a_in_idx (index_out_19[48*IW +: IW]),
        .b_in     (layer_out_19[50*DW +: DW]),
        .b_in_idx (index_out_19[50*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[48*DW +: DW]),
        .a_out_idx(index_out_20[48*IW +: IW]),
        .b_out    (layer_out_20[50*DW +: DW]),
        .b_out_idx(index_out_20[50*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_25 (
        .a_in     (layer_out_19[49*DW +: DW]),
        .a_in_idx (index_out_19[49*IW +: IW]),
        .b_in     (layer_out_19[51*DW +: DW]),
        .b_in_idx (index_out_19[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[49*DW +: DW]),
        .a_out_idx(index_out_20[49*IW +: IW]),
        .b_out    (layer_out_20[51*DW +: DW]),
        .b_out_idx(index_out_20[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_26 (
        .a_in     (layer_out_19[52*DW +: DW]),
        .a_in_idx (index_out_19[52*IW +: IW]),
        .b_in     (layer_out_19[54*DW +: DW]),
        .b_in_idx (index_out_19[54*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[52*DW +: DW]),
        .a_out_idx(index_out_20[52*IW +: IW]),
        .b_out    (layer_out_20[54*DW +: DW]),
        .b_out_idx(index_out_20[54*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_27 (
        .a_in     (layer_out_19[53*DW +: DW]),
        .a_in_idx (index_out_19[53*IW +: IW]),
        .b_in     (layer_out_19[55*DW +: DW]),
        .b_in_idx (index_out_19[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[53*DW +: DW]),
        .a_out_idx(index_out_20[53*IW +: IW]),
        .b_out    (layer_out_20[55*DW +: DW]),
        .b_out_idx(index_out_20[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_28 (
        .a_in     (layer_out_19[56*DW +: DW]),
        .a_in_idx (index_out_19[56*IW +: IW]),
        .b_in     (layer_out_19[58*DW +: DW]),
        .b_in_idx (index_out_19[58*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[56*DW +: DW]),
        .a_out_idx(index_out_20[56*IW +: IW]),
        .b_out    (layer_out_20[58*DW +: DW]),
        .b_out_idx(index_out_20[58*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_29 (
        .a_in     (layer_out_19[57*DW +: DW]),
        .a_in_idx (index_out_19[57*IW +: IW]),
        .b_in     (layer_out_19[59*DW +: DW]),
        .b_in_idx (index_out_19[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[57*DW +: DW]),
        .a_out_idx(index_out_20[57*IW +: IW]),
        .b_out    (layer_out_20[59*DW +: DW]),
        .b_out_idx(index_out_20[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_30 (
        .a_in     (layer_out_19[60*DW +: DW]),
        .a_in_idx (index_out_19[60*IW +: IW]),
        .b_in     (layer_out_19[62*DW +: DW]),
        .b_in_idx (index_out_19[62*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[60*DW +: DW]),
        .a_out_idx(index_out_20[60*IW +: IW]),
        .b_out    (layer_out_20[62*DW +: DW]),
        .b_out_idx(index_out_20[62*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_20_31 (
        .a_in     (layer_out_19[61*DW +: DW]),
        .a_in_idx (index_out_19[61*IW +: IW]),
        .b_in     (layer_out_19[63*DW +: DW]),
        .b_in_idx (index_out_19[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_20[61*DW +: DW]),
        .a_out_idx(index_out_20[61*IW +: IW]),
        .b_out    (layer_out_20[63*DW +: DW]),
        .b_out_idx(index_out_20[63*IW +: IW])
    );

    // ---------------------------------------------------------------------
    // Layer 21
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_0 (
        .a_in     (layer_out_20[0*DW +: DW]),
        .a_in_idx (index_out_20[0*IW +: IW]),
        .b_in     (layer_out_20[1*DW +: DW]),
        .b_in_idx (index_out_20[1*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[0*DW +: DW]),
        .a_out_idx(index_out_21[0*IW +: IW]),
        .b_out    (layer_out_21[1*DW +: DW]),
        .b_out_idx(index_out_21[1*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_1 (
        .a_in     (layer_out_20[2*DW +: DW]),
        .a_in_idx (index_out_20[2*IW +: IW]),
        .b_in     (layer_out_20[3*DW +: DW]),
        .b_in_idx (index_out_20[3*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[2*DW +: DW]),
        .a_out_idx(index_out_21[2*IW +: IW]),
        .b_out    (layer_out_21[3*DW +: DW]),
        .b_out_idx(index_out_21[3*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_2 (
        .a_in     (layer_out_20[4*DW +: DW]),
        .a_in_idx (index_out_20[4*IW +: IW]),
        .b_in     (layer_out_20[5*DW +: DW]),
        .b_in_idx (index_out_20[5*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[4*DW +: DW]),
        .a_out_idx(index_out_21[4*IW +: IW]),
        .b_out    (layer_out_21[5*DW +: DW]),
        .b_out_idx(index_out_21[5*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_3 (
        .a_in     (layer_out_20[6*DW +: DW]),
        .a_in_idx (index_out_20[6*IW +: IW]),
        .b_in     (layer_out_20[7*DW +: DW]),
        .b_in_idx (index_out_20[7*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[6*DW +: DW]),
        .a_out_idx(index_out_21[6*IW +: IW]),
        .b_out    (layer_out_21[7*DW +: DW]),
        .b_out_idx(index_out_21[7*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_4 (
        .a_in     (layer_out_20[8*DW +: DW]),
        .a_in_idx (index_out_20[8*IW +: IW]),
        .b_in     (layer_out_20[9*DW +: DW]),
        .b_in_idx (index_out_20[9*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[8*DW +: DW]),
        .a_out_idx(index_out_21[8*IW +: IW]),
        .b_out    (layer_out_21[9*DW +: DW]),
        .b_out_idx(index_out_21[9*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_5 (
        .a_in     (layer_out_20[10*DW +: DW]),
        .a_in_idx (index_out_20[10*IW +: IW]),
        .b_in     (layer_out_20[11*DW +: DW]),
        .b_in_idx (index_out_20[11*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[10*DW +: DW]),
        .a_out_idx(index_out_21[10*IW +: IW]),
        .b_out    (layer_out_21[11*DW +: DW]),
        .b_out_idx(index_out_21[11*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_6 (
        .a_in     (layer_out_20[12*DW +: DW]),
        .a_in_idx (index_out_20[12*IW +: IW]),
        .b_in     (layer_out_20[13*DW +: DW]),
        .b_in_idx (index_out_20[13*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[12*DW +: DW]),
        .a_out_idx(index_out_21[12*IW +: IW]),
        .b_out    (layer_out_21[13*DW +: DW]),
        .b_out_idx(index_out_21[13*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_7 (
        .a_in     (layer_out_20[14*DW +: DW]),
        .a_in_idx (index_out_20[14*IW +: IW]),
        .b_in     (layer_out_20[15*DW +: DW]),
        .b_in_idx (index_out_20[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[14*DW +: DW]),
        .a_out_idx(index_out_21[14*IW +: IW]),
        .b_out    (layer_out_21[15*DW +: DW]),
        .b_out_idx(index_out_21[15*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_8 (
        .a_in     (layer_out_20[16*DW +: DW]),
        .a_in_idx (index_out_20[16*IW +: IW]),
        .b_in     (layer_out_20[17*DW +: DW]),
        .b_in_idx (index_out_20[17*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[16*DW +: DW]),
        .a_out_idx(index_out_21[16*IW +: IW]),
        .b_out    (layer_out_21[17*DW +: DW]),
        .b_out_idx(index_out_21[17*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_9 (
        .a_in     (layer_out_20[18*DW +: DW]),
        .a_in_idx (index_out_20[18*IW +: IW]),
        .b_in     (layer_out_20[19*DW +: DW]),
        .b_in_idx (index_out_20[19*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[18*DW +: DW]),
        .a_out_idx(index_out_21[18*IW +: IW]),
        .b_out    (layer_out_21[19*DW +: DW]),
        .b_out_idx(index_out_21[19*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_10 (
        .a_in     (layer_out_20[20*DW +: DW]),
        .a_in_idx (index_out_20[20*IW +: IW]),
        .b_in     (layer_out_20[21*DW +: DW]),
        .b_in_idx (index_out_20[21*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[20*DW +: DW]),
        .a_out_idx(index_out_21[20*IW +: IW]),
        .b_out    (layer_out_21[21*DW +: DW]),
        .b_out_idx(index_out_21[21*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_11 (
        .a_in     (layer_out_20[22*DW +: DW]),
        .a_in_idx (index_out_20[22*IW +: IW]),
        .b_in     (layer_out_20[23*DW +: DW]),
        .b_in_idx (index_out_20[23*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[22*DW +: DW]),
        .a_out_idx(index_out_21[22*IW +: IW]),
        .b_out    (layer_out_21[23*DW +: DW]),
        .b_out_idx(index_out_21[23*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_12 (
        .a_in     (layer_out_20[24*DW +: DW]),
        .a_in_idx (index_out_20[24*IW +: IW]),
        .b_in     (layer_out_20[25*DW +: DW]),
        .b_in_idx (index_out_20[25*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[24*DW +: DW]),
        .a_out_idx(index_out_21[24*IW +: IW]),
        .b_out    (layer_out_21[25*DW +: DW]),
        .b_out_idx(index_out_21[25*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_13 (
        .a_in     (layer_out_20[26*DW +: DW]),
        .a_in_idx (index_out_20[26*IW +: IW]),
        .b_in     (layer_out_20[27*DW +: DW]),
        .b_in_idx (index_out_20[27*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[26*DW +: DW]),
        .a_out_idx(index_out_21[26*IW +: IW]),
        .b_out    (layer_out_21[27*DW +: DW]),
        .b_out_idx(index_out_21[27*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_14 (
        .a_in     (layer_out_20[28*DW +: DW]),
        .a_in_idx (index_out_20[28*IW +: IW]),
        .b_in     (layer_out_20[29*DW +: DW]),
        .b_in_idx (index_out_20[29*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[28*DW +: DW]),
        .a_out_idx(index_out_21[28*IW +: IW]),
        .b_out    (layer_out_21[29*DW +: DW]),
        .b_out_idx(index_out_21[29*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_15 (
        .a_in     (layer_out_20[30*DW +: DW]),
        .a_in_idx (index_out_20[30*IW +: IW]),
        .b_in     (layer_out_20[31*DW +: DW]),
        .b_in_idx (index_out_20[31*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[30*DW +: DW]),
        .a_out_idx(index_out_21[30*IW +: IW]),
        .b_out    (layer_out_21[31*DW +: DW]),
        .b_out_idx(index_out_21[31*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_16 (
        .a_in     (layer_out_20[32*DW +: DW]),
        .a_in_idx (index_out_20[32*IW +: IW]),
        .b_in     (layer_out_20[33*DW +: DW]),
        .b_in_idx (index_out_20[33*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[32*DW +: DW]),
        .a_out_idx(index_out_21[32*IW +: IW]),
        .b_out    (layer_out_21[33*DW +: DW]),
        .b_out_idx(index_out_21[33*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_17 (
        .a_in     (layer_out_20[34*DW +: DW]),
        .a_in_idx (index_out_20[34*IW +: IW]),
        .b_in     (layer_out_20[35*DW +: DW]),
        .b_in_idx (index_out_20[35*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[34*DW +: DW]),
        .a_out_idx(index_out_21[34*IW +: IW]),
        .b_out    (layer_out_21[35*DW +: DW]),
        .b_out_idx(index_out_21[35*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_18 (
        .a_in     (layer_out_20[36*DW +: DW]),
        .a_in_idx (index_out_20[36*IW +: IW]),
        .b_in     (layer_out_20[37*DW +: DW]),
        .b_in_idx (index_out_20[37*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[36*DW +: DW]),
        .a_out_idx(index_out_21[36*IW +: IW]),
        .b_out    (layer_out_21[37*DW +: DW]),
        .b_out_idx(index_out_21[37*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_19 (
        .a_in     (layer_out_20[38*DW +: DW]),
        .a_in_idx (index_out_20[38*IW +: IW]),
        .b_in     (layer_out_20[39*DW +: DW]),
        .b_in_idx (index_out_20[39*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[38*DW +: DW]),
        .a_out_idx(index_out_21[38*IW +: IW]),
        .b_out    (layer_out_21[39*DW +: DW]),
        .b_out_idx(index_out_21[39*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_20 (
        .a_in     (layer_out_20[40*DW +: DW]),
        .a_in_idx (index_out_20[40*IW +: IW]),
        .b_in     (layer_out_20[41*DW +: DW]),
        .b_in_idx (index_out_20[41*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[40*DW +: DW]),
        .a_out_idx(index_out_21[40*IW +: IW]),
        .b_out    (layer_out_21[41*DW +: DW]),
        .b_out_idx(index_out_21[41*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_21 (
        .a_in     (layer_out_20[42*DW +: DW]),
        .a_in_idx (index_out_20[42*IW +: IW]),
        .b_in     (layer_out_20[43*DW +: DW]),
        .b_in_idx (index_out_20[43*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[42*DW +: DW]),
        .a_out_idx(index_out_21[42*IW +: IW]),
        .b_out    (layer_out_21[43*DW +: DW]),
        .b_out_idx(index_out_21[43*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_22 (
        .a_in     (layer_out_20[44*DW +: DW]),
        .a_in_idx (index_out_20[44*IW +: IW]),
        .b_in     (layer_out_20[45*DW +: DW]),
        .b_in_idx (index_out_20[45*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[44*DW +: DW]),
        .a_out_idx(index_out_21[44*IW +: IW]),
        .b_out    (layer_out_21[45*DW +: DW]),
        .b_out_idx(index_out_21[45*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_23 (
        .a_in     (layer_out_20[46*DW +: DW]),
        .a_in_idx (index_out_20[46*IW +: IW]),
        .b_in     (layer_out_20[47*DW +: DW]),
        .b_in_idx (index_out_20[47*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[46*DW +: DW]),
        .a_out_idx(index_out_21[46*IW +: IW]),
        .b_out    (layer_out_21[47*DW +: DW]),
        .b_out_idx(index_out_21[47*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_24 (
        .a_in     (layer_out_20[48*DW +: DW]),
        .a_in_idx (index_out_20[48*IW +: IW]),
        .b_in     (layer_out_20[49*DW +: DW]),
        .b_in_idx (index_out_20[49*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[48*DW +: DW]),
        .a_out_idx(index_out_21[48*IW +: IW]),
        .b_out    (layer_out_21[49*DW +: DW]),
        .b_out_idx(index_out_21[49*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_25 (
        .a_in     (layer_out_20[50*DW +: DW]),
        .a_in_idx (index_out_20[50*IW +: IW]),
        .b_in     (layer_out_20[51*DW +: DW]),
        .b_in_idx (index_out_20[51*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[50*DW +: DW]),
        .a_out_idx(index_out_21[50*IW +: IW]),
        .b_out    (layer_out_21[51*DW +: DW]),
        .b_out_idx(index_out_21[51*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_26 (
        .a_in     (layer_out_20[52*DW +: DW]),
        .a_in_idx (index_out_20[52*IW +: IW]),
        .b_in     (layer_out_20[53*DW +: DW]),
        .b_in_idx (index_out_20[53*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[52*DW +: DW]),
        .a_out_idx(index_out_21[52*IW +: IW]),
        .b_out    (layer_out_21[53*DW +: DW]),
        .b_out_idx(index_out_21[53*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_27 (
        .a_in     (layer_out_20[54*DW +: DW]),
        .a_in_idx (index_out_20[54*IW +: IW]),
        .b_in     (layer_out_20[55*DW +: DW]),
        .b_in_idx (index_out_20[55*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[54*DW +: DW]),
        .a_out_idx(index_out_21[54*IW +: IW]),
        .b_out    (layer_out_21[55*DW +: DW]),
        .b_out_idx(index_out_21[55*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_28 (
        .a_in     (layer_out_20[56*DW +: DW]),
        .a_in_idx (index_out_20[56*IW +: IW]),
        .b_in     (layer_out_20[57*DW +: DW]),
        .b_in_idx (index_out_20[57*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[56*DW +: DW]),
        .a_out_idx(index_out_21[56*IW +: IW]),
        .b_out    (layer_out_21[57*DW +: DW]),
        .b_out_idx(index_out_21[57*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_29 (
        .a_in     (layer_out_20[58*DW +: DW]),
        .a_in_idx (index_out_20[58*IW +: IW]),
        .b_in     (layer_out_20[59*DW +: DW]),
        .b_in_idx (index_out_20[59*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[58*DW +: DW]),
        .a_out_idx(index_out_21[58*IW +: IW]),
        .b_out    (layer_out_21[59*DW +: DW]),
        .b_out_idx(index_out_21[59*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_30 (
        .a_in     (layer_out_20[60*DW +: DW]),
        .a_in_idx (index_out_20[60*IW +: IW]),
        .b_in     (layer_out_20[61*DW +: DW]),
        .b_in_idx (index_out_20[61*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[60*DW +: DW]),
        .a_out_idx(index_out_21[60*IW +: IW]),
        .b_out    (layer_out_21[61*DW +: DW]),
        .b_out_idx(index_out_21[61*IW +: IW])
    );

    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_21_31 (
        .a_in     (layer_out_20[62*DW +: DW]),
        .a_in_idx (index_out_20[62*IW +: IW]),
        .b_in     (layer_out_20[63*DW +: DW]),
        .b_in_idx (index_out_20[63*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_21[62*DW +: DW]),
        .a_out_idx(index_out_21[62*IW +: IW]),
        .b_out    (layer_out_21[63*DW +: DW]),
        .b_out_idx(index_out_21[63*IW +: IW])
    );

    assign data_out  = layer_out_21;
    assign index_out = index_out_21;
endmodule


// =============================================================================
// Comparator
// orange = 1 : ascending compare in this branch direction
// orange = 0 : descending compare in this branch direction
// =============================================================================
module Comparator #(
    parameter integer IW = 6,
    parameter integer DW = 8
)(
    input  wire [DW-1:0] a_in,
    input  wire [IW-1:0] a_in_idx,
    input  wire [DW-1:0] b_in,
    input  wire [IW-1:0] b_in_idx,
    input  wire          orange,
    output wire [DW-1:0] a_out,
    output wire [IW-1:0] a_out_idx,
    output wire [DW-1:0] b_out,
    output wire [IW-1:0] b_out_idx
);

    wire signed [DW-1:0] a_s;
    wire signed [DW-1:0] b_s;
    wire                 swap_en;

    assign a_s = a_in;
    assign b_s = b_in;

    assign swap_en = (orange && (a_s > b_s)) || ((!orange) && (a_s < b_s));

    assign a_out     = swap_en ? b_in     : a_in;
    assign b_out     = swap_en ? a_in     : b_in;
    assign a_out_idx = swap_en ? b_in_idx : a_in_idx;
    assign b_out_idx = swap_en ? a_in_idx : b_in_idx;
endmodule
