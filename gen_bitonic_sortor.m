
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%---------------- Bitonic Sorter Verilog Generator (Single File) ---------%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc; clear; clc;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Parameters
N = 16;

% If you already have BitonicSorter.m in MATLAB path, you can replace the
% following line with:
% [layer, conn_mat, orange_mat] = BitonicSorter.layer_Cacl(N);
[layer, conn_mat, orange_mat] = layer_Cacl_local(N);

Reg_Insert_Pos = [0, ...
                  ceil(layer/2), ...
                  layer];

PIPE_NUM = length(Reg_Insert_Pos) - 1;
IW = ceil(log2(N));
DW = 8;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Directory and file
disp('Generating ascending bitonic sorter Verilog (with original index)...')

dir_name = ['Sortor_', num2str(N), '/pipe_', num2str(PIPE_NUM)];
if ~exist(dir_name, 'dir')
    mkdir(dir_name);
end

file_name = ['Bitonic_Sortor_', num2str(N), '_pipe_', num2str(PIPE_NUM), '.v'];
file_path = fullfile(dir_name, file_name);
fid = fopen(file_path, 'w');

if fid == -1
    error('Cannot open output file: %s', file_path);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% File header
fprintf(fid, '// -----------------------------------------------------------------------------\n');
fprintf(fid, '// Auto-generated Verilog for Bitonic Sorter\n');
fprintf(fid, '// N = %d, PIPE_NUM = %d\n', N, PIPE_NUM);
fprintf(fid, '// Top module first, then partition modules, then comparator module\n');
fprintf(fid, '// -----------------------------------------------------------------------------\n\n');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Top module
top_name = ['Bitonic_Sortor_', num2str(N), '_pipe_', num2str(PIPE_NUM)];

fprintf(fid, 'module %s #(\n', top_name);
fprintf(fid, '    parameter integer IW = %d,\n', IW);
fprintf(fid, '    parameter integer DW = %d\n', DW);
fprintf(fid, ')(\n');
fprintf(fid, '    input  wire                    clk,\n');
fprintf(fid, '    input  wire [%d*DW-1:0]        data_in,\n', N);
fprintf(fid, '    output wire [%d*DW-1:0]        data_out,\n', N);
fprintf(fid, '    output wire [%d*IW-1:0]        index_out\n', N);
fprintf(fid, ');\n\n');

fprintf(fid, '    // -------------------------------------------------------------------------\n');
fprintf(fid, '    // Internal signals\n');
fprintf(fid, '    // -------------------------------------------------------------------------\n');

% layer_out_reg_x and index_out_reg_x
for i = 1:length(Reg_Insert_Pos)
    pos = Reg_Insert_Pos(i);
    if pos == 0
        fprintf(fid, '    wire [%d*DW-1:0] layer_out_reg_%d;\n', N, pos);
    else
        fprintf(fid, '    reg  [%d*DW-1:0] layer_out_reg_%d;\n', N, pos);
    end
end
fprintf(fid, '\n');

for i = 1:length(Reg_Insert_Pos)
    pos = Reg_Insert_Pos(i);
    if pos == 0
        fprintf(fid, '    wire [%d*IW-1:0] index_out_reg_%d;\n', N, pos);
    else
        fprintf(fid, '    reg  [%d*IW-1:0] index_out_reg_%d;\n', N, pos);
    end
end
fprintf(fid, '\n');

% layer_out_x and index_out_x
for i = 2:length(Reg_Insert_Pos)
    pos = Reg_Insert_Pos(i);
    fprintf(fid, '    wire [%d*DW-1:0] layer_out_%d;\n', N, pos);
end
fprintf(fid, '\n');

for i = 2:length(Reg_Insert_Pos)
    pos = Reg_Insert_Pos(i);
    fprintf(fid, '    wire [%d*IW-1:0] index_out_%d;\n', N, pos);
end
fprintf(fid, '\n');

fprintf(fid, '    // -------------------------------------------------------------------------\n');
fprintf(fid, '    // Input stage\n');
fprintf(fid, '    // -------------------------------------------------------------------------\n');
fprintf(fid, '    assign layer_out_reg_0 = data_in;\n');

for j = 0:N-1
    fprintf(fid, '    assign index_out_reg_0[%d*IW +: IW] = %d''d%d;\n', j, IW, j);
end
fprintf(fid, '\n');

fprintf(fid, '    // -------------------------------------------------------------------------\n');
fprintf(fid, '    // Partition instances and pipeline registers\n');
fprintf(fid, '    // -------------------------------------------------------------------------\n\n');

for i = 1:PIPE_NUM
    curr_pos = Reg_Insert_Pos(i);
    next_pos = Reg_Insert_Pos(i+1);

    fprintf(fid, '    // ---------------------------------------------------------------------\n');
    fprintf(fid, '    // Partition %d: layers %d to %d\n', i-1, curr_pos+1, next_pos);
    fprintf(fid, '    // ---------------------------------------------------------------------\n');

    if i > 1
        % Register data bus
        fprintf(fid, '    always @(posedge clk) begin\n');
        fprintf(fid, '        layer_out_reg_%d <= layer_out_%d;\n', curr_pos, curr_pos);
        fprintf(fid, '    end\n\n');

        % Register index bus
        fprintf(fid, '    always @(posedge clk) begin\n');
        fprintf(fid, '        index_out_reg_%d <= index_out_%d;\n', curr_pos, curr_pos);
        fprintf(fid, '    end\n\n');
    end

    fprintf(fid, '    Bitonic_Sortor_Part_%d_pipe_%d #(\n', i-1, PIPE_NUM);
    fprintf(fid, '        .IW(IW),\n');
    fprintf(fid, '        .DW(DW)\n');
    fprintf(fid, '    ) U_SORTOR_%d (\n', i-1);
    fprintf(fid, '        .data_in  (layer_out_reg_%d),\n', curr_pos);
    fprintf(fid, '        .index_in (index_out_reg_%d),\n', curr_pos);
    fprintf(fid, '        .data_out (layer_out_%d),\n', next_pos);
    fprintf(fid, '        .index_out(index_out_%d)\n', next_pos);
    fprintf(fid, '    );\n\n');
end

fprintf(fid, '    // -------------------------------------------------------------------------\n');
fprintf(fid, '    // Output registers\n');
fprintf(fid, '    // -------------------------------------------------------------------------\n');

last_pos = Reg_Insert_Pos(end);

fprintf(fid, '    always @(posedge clk) begin\n');
fprintf(fid, '        layer_out_reg_%d <= layer_out_%d;\n', last_pos, last_pos);
fprintf(fid, '    end\n\n');

fprintf(fid, '    always @(posedge clk) begin\n');
fprintf(fid, '        index_out_reg_%d <= index_out_%d;\n', last_pos, last_pos);
fprintf(fid, '    end\n\n');

fprintf(fid, '    assign data_out  = layer_out_reg_%d;\n', last_pos);
fprintf(fid, '    assign index_out = index_out_reg_%d;\n', last_pos);

fprintf(fid, 'endmodule\n\n\n');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Partition modules
for p = 1:PIPE_NUM
    part_name = ['Bitonic_Sortor_Part_', num2str(p-1), '_pipe_', num2str(PIPE_NUM)];
    layer_num = Reg_Insert_Pos(p)+1 : Reg_Insert_Pos(p+1);

    fprintf(fid, '// =============================================================================\n');
    fprintf(fid, '// %s\n', part_name);
    fprintf(fid, '// =============================================================================\n');
    fprintf(fid, 'module %s #(\n', part_name);
    fprintf(fid, '    parameter integer IW = %d,\n', IW);
    fprintf(fid, '    parameter integer DW = %d\n', DW);
    fprintf(fid, ')(\n');
    fprintf(fid, '    input  wire [%d*DW-1:0] data_in,\n', N);
    fprintf(fid, '    input  wire [%d*IW-1:0] index_in,\n', N);
    fprintf(fid, '    output wire [%d*DW-1:0] data_out,\n', N);
    fprintf(fid, '    output wire [%d*IW-1:0] index_out\n', N);
    fprintf(fid, ');\n\n');

    fprintf(fid, '    // -------------------------------------------------------------------------\n');
    fprintf(fid, '    // Internal layer buses\n');
    fprintf(fid, '    // -------------------------------------------------------------------------\n');
    for j = 1:length(layer_num)
        fprintf(fid, '    wire [%d*DW-1:0] layer_out_%d;\n', N, layer_num(j));
    end
    fprintf(fid, '\n');
    for j = 1:length(layer_num)
        fprintf(fid, '    wire [%d*IW-1:0] index_out_%d;\n', N, layer_num(j));
    end
    fprintf(fid, '\n');

    fprintf(fid, '    // -------------------------------------------------------------------------\n');
    fprintf(fid, '    // Comparator instances\n');
    fprintf(fid, '    // -------------------------------------------------------------------------\n\n');

    for j = layer_num(1):layer_num(end)
        fprintf(fid, '    // ---------------------------------------------------------------------\n');
        fprintf(fid, '    // Layer %d\n', j);
        fprintf(fid, '    // ---------------------------------------------------------------------\n');

        for k = 0:(N/2 - 1)
            a_idx = conn_mat(j, 2*k + 1);
            b_idx = conn_mat(j, 2*k + 2);
            orange = orange_mat(j, k + 1);

            if orange == 1
                orange_str = '1''b1';
            else
                orange_str = '1''b0';
            end

            fprintf(fid, '    Comparator #(\n');
            fprintf(fid, '        .IW(IW),\n');
            fprintf(fid, '        .DW(DW)\n');
            fprintf(fid, '    ) U_SWITCH_%d_%d (\n', j, k);

            if j == layer_num(1)
                fprintf(fid, '        .a_in     (data_in[%d*DW +: DW]),\n', a_idx);
                fprintf(fid, '        .a_in_idx (index_in[%d*IW +: IW]),\n', a_idx);
                fprintf(fid, '        .b_in     (data_in[%d*DW +: DW]),\n', b_idx);
                fprintf(fid, '        .b_in_idx (index_in[%d*IW +: IW]),\n', b_idx);
            else
                fprintf(fid, '        .a_in     (layer_out_%d[%d*DW +: DW]),\n', j-1, a_idx);
                fprintf(fid, '        .a_in_idx (index_out_%d[%d*IW +: IW]),\n', j-1, a_idx);
                fprintf(fid, '        .b_in     (layer_out_%d[%d*DW +: DW]),\n', j-1, b_idx);
                fprintf(fid, '        .b_in_idx (index_out_%d[%d*IW +: IW]),\n', j-1, b_idx);
            end

            fprintf(fid, '        .orange   (%s),\n', orange_str);
            fprintf(fid, '        .a_out    (layer_out_%d[%d*DW +: DW]),\n', j, a_idx);
            fprintf(fid, '        .a_out_idx(index_out_%d[%d*IW +: IW]),\n', j, a_idx);
            fprintf(fid, '        .b_out    (layer_out_%d[%d*DW +: DW]),\n', j, b_idx);
            fprintf(fid, '        .b_out_idx(index_out_%d[%d*IW +: IW])\n', j, b_idx);
            fprintf(fid, '    );\n\n');
        end
    end

    fprintf(fid, '    assign data_out  = layer_out_%d;\n', layer_num(end));
    fprintf(fid, '    assign index_out = index_out_%d;\n', layer_num(end));
    fprintf(fid, 'endmodule\n\n\n');
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Comparator module
fprintf(fid, '// =============================================================================\n');
fprintf(fid, '// Comparator\n');
fprintf(fid, '// orange = 1 : ascending compare in this branch direction\n');
fprintf(fid, '// orange = 0 : descending compare in this branch direction\n');
fprintf(fid, '// =============================================================================\n');
fprintf(fid, 'module Comparator #(\n');
fprintf(fid, '    parameter integer IW = %d,\n', IW);
fprintf(fid, '    parameter integer DW = %d\n', DW);
fprintf(fid, ')(\n');
fprintf(fid, '    input  wire [DW-1:0] a_in,\n');
fprintf(fid, '    input  wire [IW-1:0] a_in_idx,\n');
fprintf(fid, '    input  wire [DW-1:0] b_in,\n');
fprintf(fid, '    input  wire [IW-1:0] b_in_idx,\n');
fprintf(fid, '    input  wire          orange,\n');
fprintf(fid, '    output wire [DW-1:0] a_out,\n');
fprintf(fid, '    output wire [IW-1:0] a_out_idx,\n');
fprintf(fid, '    output wire [DW-1:0] b_out,\n');
fprintf(fid, '    output wire [IW-1:0] b_out_idx\n');
fprintf(fid, ');\n\n');

fprintf(fid, '    wire signed [DW-1:0] a_s;\n');
fprintf(fid, '    wire signed [DW-1:0] b_s;\n');
fprintf(fid, '    wire                 swap_en;\n\n');

fprintf(fid, '    assign a_s = a_in;\n');
fprintf(fid, '    assign b_s = b_in;\n\n');

fprintf(fid, '    assign swap_en = (orange && (a_s > b_s)) || ((!orange) && (a_s < b_s));\n\n');

fprintf(fid, '    assign a_out     = swap_en ? b_in     : a_in;\n');
fprintf(fid, '    assign b_out     = swap_en ? a_in     : b_in;\n');
fprintf(fid, '    assign a_out_idx = swap_en ? b_in_idx : a_in_idx;\n');
fprintf(fid, '    assign b_out_idx = swap_en ? a_in_idx : b_in_idx;\n');

fprintf(fid, 'endmodule\n');

fclose(fid);

disp(['Single-file Verilog generation done: ', file_path]);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Local helper function
function [layer, conn_mat, orange_mat] = layer_Cacl_local(N)
% Input:
%   N           : number of elements
% Output:
%   layer       : number of sorter layers
%   conn_mat    : connection relationship of each layer
%   orange_mat  : cross/bar flag of each comparator

    if mod(N, 2) ~= 0 || bitand(N, N - 1) ~= 0
        error('N must be a power of 2.');
    end

    layer = 0;
    conn_mat = [];
    orange_mat = [];

    half_stride = 1;
    hn = N / 2;
    stride = 2;

    while (stride <= N)
        s = stride;
        while (s >= 2)
            layer = layer + 1;
            coff = [];
            o = [];
            hs = floor(s / 2);

            for i = 0:hn-1
                orange = mod(floor(i / half_stride), 2) == 0;
                j = floor(i / hs) * s + mod(i, hs);
                k = j + hs;

                coff = [coff, j, k];
                o = [o, orange];
            end

            conn_mat = [conn_mat; coff];
            orange_mat = [orange_mat; o];
            s = hs;
        end

        half_stride = stride;
        stride = stride * 2;
    end
end