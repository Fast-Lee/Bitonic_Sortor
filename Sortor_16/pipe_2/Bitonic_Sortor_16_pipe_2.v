// -----------------------------------------------------------------------------
// Auto-generated Verilog for Bitonic Sorter
// N = 16, PIPE_NUM = 2
// Top module first, then partition modules, then comparator module
// -----------------------------------------------------------------------------

module Bitonic_Sortor_16_pipe_2 #(
    parameter integer IW = 4,
    parameter integer DW = 8
)(
    input  wire                    clk,
    input  wire [16*DW-1:0]        data_in,
    output wire [16*DW-1:0]        data_out,
    output wire [16*IW-1:0]        index_out
);

    // -------------------------------------------------------------------------
    // Internal signals
    // -------------------------------------------------------------------------
    wire [16*DW-1:0] layer_out_reg_0;
    reg  [16*DW-1:0] layer_out_reg_5;
    reg  [16*DW-1:0] layer_out_reg_10;

    wire [16*IW-1:0] index_out_reg_0;
    reg  [16*IW-1:0] index_out_reg_5;
    reg  [16*IW-1:0] index_out_reg_10;

    wire [16*DW-1:0] layer_out_5;
    wire [16*DW-1:0] layer_out_10;

    wire [16*IW-1:0] index_out_5;
    wire [16*IW-1:0] index_out_10;

    // -------------------------------------------------------------------------
    // Input stage
    // -------------------------------------------------------------------------
    assign layer_out_reg_0 = data_in;
    assign index_out_reg_0[0*IW +: IW] = 4'd0;
    assign index_out_reg_0[1*IW +: IW] = 4'd1;
    assign index_out_reg_0[2*IW +: IW] = 4'd2;
    assign index_out_reg_0[3*IW +: IW] = 4'd3;
    assign index_out_reg_0[4*IW +: IW] = 4'd4;
    assign index_out_reg_0[5*IW +: IW] = 4'd5;
    assign index_out_reg_0[6*IW +: IW] = 4'd6;
    assign index_out_reg_0[7*IW +: IW] = 4'd7;
    assign index_out_reg_0[8*IW +: IW] = 4'd8;
    assign index_out_reg_0[9*IW +: IW] = 4'd9;
    assign index_out_reg_0[10*IW +: IW] = 4'd10;
    assign index_out_reg_0[11*IW +: IW] = 4'd11;
    assign index_out_reg_0[12*IW +: IW] = 4'd12;
    assign index_out_reg_0[13*IW +: IW] = 4'd13;
    assign index_out_reg_0[14*IW +: IW] = 4'd14;
    assign index_out_reg_0[15*IW +: IW] = 4'd15;

    // -------------------------------------------------------------------------
    // Partition instances and pipeline registers
    // -------------------------------------------------------------------------

    // ---------------------------------------------------------------------
    // Partition 0: layers 1 to 5
    // ---------------------------------------------------------------------
    Bitonic_Sortor_Part_0_pipe_2 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_0 (
        .data_in  (layer_out_reg_0),
        .index_in (index_out_reg_0),
        .data_out (layer_out_5),
        .index_out(index_out_5)
    );

    // ---------------------------------------------------------------------
    // Partition 1: layers 6 to 10
    // ---------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_5 <= layer_out_5;
    end

    always @(posedge clk) begin
        index_out_reg_5 <= index_out_5;
    end

    Bitonic_Sortor_Part_1_pipe_2 #(
        .IW(IW),
        .DW(DW)
    ) U_SORTOR_1 (
        .data_in  (layer_out_reg_5),
        .index_in (index_out_reg_5),
        .data_out (layer_out_10),
        .index_out(index_out_10)
    );

    // -------------------------------------------------------------------------
    // Output registers
    // -------------------------------------------------------------------------
    always @(posedge clk) begin
        layer_out_reg_10 <= layer_out_10;
    end

    always @(posedge clk) begin
        index_out_reg_10 <= index_out_10;
    end

    assign data_out  = layer_out_reg_10;
    assign index_out = index_out_reg_10;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_0_pipe_2
// =============================================================================
module Bitonic_Sortor_Part_0_pipe_2 #(
    parameter integer IW = 4,
    parameter integer DW = 8
)(
    input  wire [16*DW-1:0] data_in,
    input  wire [16*IW-1:0] index_in,
    output wire [16*DW-1:0] data_out,
    output wire [16*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [16*DW-1:0] layer_out_1;
    wire [16*DW-1:0] layer_out_2;
    wire [16*DW-1:0] layer_out_3;
    wire [16*DW-1:0] layer_out_4;
    wire [16*DW-1:0] layer_out_5;

    wire [16*IW-1:0] index_out_1;
    wire [16*IW-1:0] index_out_2;
    wire [16*IW-1:0] index_out_3;
    wire [16*IW-1:0] index_out_4;
    wire [16*IW-1:0] index_out_5;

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

    assign data_out  = layer_out_5;
    assign index_out = index_out_5;
endmodule


// =============================================================================
// Bitonic_Sortor_Part_1_pipe_2
// =============================================================================
module Bitonic_Sortor_Part_1_pipe_2 #(
    parameter integer IW = 4,
    parameter integer DW = 8
)(
    input  wire [16*DW-1:0] data_in,
    input  wire [16*IW-1:0] index_in,
    output wire [16*DW-1:0] data_out,
    output wire [16*IW-1:0] index_out
);

    // -------------------------------------------------------------------------
    // Internal layer buses
    // -------------------------------------------------------------------------
    wire [16*DW-1:0] layer_out_6;
    wire [16*DW-1:0] layer_out_7;
    wire [16*DW-1:0] layer_out_8;
    wire [16*DW-1:0] layer_out_9;
    wire [16*DW-1:0] layer_out_10;

    wire [16*IW-1:0] index_out_6;
    wire [16*IW-1:0] index_out_7;
    wire [16*IW-1:0] index_out_8;
    wire [16*IW-1:0] index_out_9;
    wire [16*IW-1:0] index_out_10;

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

    // ---------------------------------------------------------------------
    // Layer 10
    // ---------------------------------------------------------------------
    Comparator #(
        .IW(IW),
        .DW(DW)
    ) U_SWITCH_10_0 (
        .a_in     (layer_out_9[0*DW +: DW]),
        .a_in_idx (index_out_9[0*IW +: IW]),
        .b_in     (layer_out_9[1*DW +: DW]),
        .b_in_idx (index_out_9[1*IW +: IW]),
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
        .a_in     (layer_out_9[2*DW +: DW]),
        .a_in_idx (index_out_9[2*IW +: IW]),
        .b_in     (layer_out_9[3*DW +: DW]),
        .b_in_idx (index_out_9[3*IW +: IW]),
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
        .a_in     (layer_out_9[4*DW +: DW]),
        .a_in_idx (index_out_9[4*IW +: IW]),
        .b_in     (layer_out_9[5*DW +: DW]),
        .b_in_idx (index_out_9[5*IW +: IW]),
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
        .a_in     (layer_out_9[6*DW +: DW]),
        .a_in_idx (index_out_9[6*IW +: IW]),
        .b_in     (layer_out_9[7*DW +: DW]),
        .b_in_idx (index_out_9[7*IW +: IW]),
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
        .a_in     (layer_out_9[8*DW +: DW]),
        .a_in_idx (index_out_9[8*IW +: IW]),
        .b_in     (layer_out_9[9*DW +: DW]),
        .b_in_idx (index_out_9[9*IW +: IW]),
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
        .a_in     (layer_out_9[10*DW +: DW]),
        .a_in_idx (index_out_9[10*IW +: IW]),
        .b_in     (layer_out_9[11*DW +: DW]),
        .b_in_idx (index_out_9[11*IW +: IW]),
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
        .a_in     (layer_out_9[12*DW +: DW]),
        .a_in_idx (index_out_9[12*IW +: IW]),
        .b_in     (layer_out_9[13*DW +: DW]),
        .b_in_idx (index_out_9[13*IW +: IW]),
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
        .a_in     (layer_out_9[14*DW +: DW]),
        .a_in_idx (index_out_9[14*IW +: IW]),
        .b_in     (layer_out_9[15*DW +: DW]),
        .b_in_idx (index_out_9[15*IW +: IW]),
        .orange   (1'b1),
        .a_out    (layer_out_10[14*DW +: DW]),
        .a_out_idx(index_out_10[14*IW +: IW]),
        .b_out    (layer_out_10[15*DW +: DW]),
        .b_out_idx(index_out_10[15*IW +: IW])
    );

    assign data_out  = layer_out_10;
    assign index_out = index_out_10;
endmodule


// =============================================================================
// Comparator
// orange = 1 : ascending compare in this branch direction
// orange = 0 : descending compare in this branch direction
// =============================================================================
module Comparator #(
    parameter integer IW = 4,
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
