%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copyright (c) 2026.5, Xun Li.
% All rights reserved.
%
% Redistribution and use in source and binary forms, with or without 
% modification, are permitted provided that:
% the source code retains the above copyright notice,
% and te redistribtuion condition.
% Freely distributed for educational and research purposes.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%-----------------------------排序器VHDL(带原索引)-------------------------%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;
clc;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 参数生成
N = 64;
[layer, conn_mat, orange_mat] = layer_Cacl(N);
Reg_Insert_Pos = [0,ceil(layer/5), ceil(2*layer/5),ceil(3*layer/5),ceil(4*layer/5), layer];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
disp('正在生成升序排序器HDL(带原索引)......')
% 单个交换节点生成Comparator
dir_name = ['Sortor_', num2str(N)];
if ~exist(dir_name, 'dir')
    mkdir(dir_name);
end  
%
file_ID = fopen(['Sortor_', num2str(N),'/Comparator.vhd'], 'w');
fprintf(file_ID, 'library ieee; \n');
fprintf(file_ID, 'use ieee.std_logic_1164.all; \n');
fprintf(file_ID, 'use ieee.std_logic_signed.all; \n');
fprintf(file_ID, 'use ieee.std_logic_arith.all; \n\n');
fprintf(file_ID, 'use work.acmLDPC_pack.all; \n\n');
% 写入实体&端口
% a_in        : std_logic_vector(DW-1 downto 0);
% a_in_idx    : std_logic_vector(IW-1 downto 0);
% b_in        : std_logic_vector(DW-1 downto 0);
% b_in_idx    : std_logic_vector(IW-1 downto 0);
% orange      : std_logic;
% a_out       : std_logic_vector(DW-1 downto 0);
% a_out_idx   : std_logic_vector(IW-1 downto 0);
% b_out       : std_logic_vector(DW-1 downto 0);
% b_out_idx   : std_logic_vector(IW-1 downto 0);
fprintf(file_ID, 'entity Comparator is\n');
fprintf(file_ID, '\tgeneric (\n');
fprintf(file_ID, '\t\tIW\t\t\t:\tinteger range 0 to 8 := 4;\n');
fprintf(file_ID, '\t\tDW\t\t\t:\tinteger range 0 to 15 := 8\n');
fprintf(file_ID, '\t);\n');
fprintf(file_ID, '\tport (\n');
fprintf(file_ID, '\t\ta_in\t\t:\tin std_logic_vector(DW-1 downto 0);\n');
fprintf(file_ID, '\t\ta_in_idx\t:\tin std_logic_vector(IW-1 downto 0);\n');
fprintf(file_ID, '\t\tb_in\t\t:\tin std_logic_vector(DW-1 downto 0);\n');
fprintf(file_ID, '\t\tb_in_idx\t:\tin std_logic_vector(IW-1 downto 0);\n');
fprintf(file_ID, '\t\torange\t\t:\tin std_logic;\n');
fprintf(file_ID, '\t\ta_out\t\t:\tout std_logic_vector(DW-1 downto 0);\n');
fprintf(file_ID, '\t\ta_out_idx\t:\tout std_logic_vector(IW-1 downto 0);\n');
fprintf(file_ID, '\t\tb_out\t\t:\tout std_logic_vector(DW-1 downto 0);\n');
fprintf(file_ID, '\t\tb_out_idx\t:\tout std_logic_vector(IW-1 downto 0)\n');
fprintf(file_ID, '\t);\n');
fprintf(file_ID, 'end entity Comparator;\n\n');
fprintf(file_ID, 'architecture rtl of Comparator is\n\n');

% 写入中间信号
fprintf(file_ID, '\tsignal a_int : integer range -(2**(DW-1)) to (2**(DW-1))-1;\n');
fprintf(file_ID, '\tsignal b_int : integer range -(2**(DW-1)) to (2**(DW-1))-1;\n\n');
fprintf(file_ID, 'begin\n\n');

% 写入交换逻辑
fprintf(file_ID, '\ta_int <= CONV_INTEGER(a_in );\n');
fprintf(file_ID, '\tb_int <= CONV_INTEGER(b_in );\n\n');
fprintf(file_ID, "\ta_out <= b_in when (orange = '1' and a_int > b_int) or (orange = '0' and a_int < b_int) else a_in;\n");
fprintf(file_ID, "\tb_out <= a_in when (orange = '1' and a_int > b_int) or (orange = '0' and a_int < b_int) else b_in;\n\n");
fprintf(file_ID, "\ta_out_idx <= b_in_idx when (orange = '1' and a_int > b_int) or (orange = '0' and a_int < b_int) else a_in_idx;\n");
fprintf(file_ID, "\tb_out_idx <= a_in_idx when (orange = '1' and a_int > b_int) or (orange = '0' and a_int < b_int) else b_in_idx;\n\n");
fprintf(file_ID, 'end architecture;\n');
fclose(file_ID);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 双调排序器顶层文件生成

dir_name = ['Sortor_', num2str(N), '/pipe_', num2str(length(Reg_Insert_Pos)-1)];
if ~exist(dir_name, 'dir')
    mkdir(dir_name);
end  

fileID = fopen(['Sortor_', num2str(N), '/pipe_', num2str(length(Reg_Insert_Pos)-1), '/Bitonic_Sortor_', num2str(N), '_pipe_', num2str(length(Reg_Insert_Pos)-1),'.vhd'], 'w');
fprintf(fileID, 'library ieee; \n');
fprintf(fileID, 'use ieee.std_logic_1164.all; \n');
fprintf(fileID, 'use ieee.std_logic_signed.all; \n');
fprintf(fileID, 'use ieee.std_logic_arith.all; \n\n');
fprintf(fileID, 'use work.acmLDPC_pack.all; \n\n');

% 写入顶层VHDL实体&端口
% clk       : std_logic;
% data_in   : DATA_DW_REG(0 to N-1);
% data_out  : DATA_DW_REG(0 to N-1);
% index_out : DATA_IW_REG(0 to N-1);
fprintf(fileID, ['entity Bitonic_Sortor_', num2str(N), '_pipe_', num2str(length(Reg_Insert_Pos)-1) ,' is\n']);
fprintf(file_ID, '\tgeneric (\n');
fprintf(file_ID, '\t\tIW\t\t\t:\tinteger range 0 to 8 := 4;\n');
fprintf(file_ID, '\t\tDW\t\t\t:\tinteger range 0 to 15 := 8\n');
fprintf(file_ID, '\t);\n');
fprintf(fileID, '\tport (\n');
fprintf(fileID, '\t\tclk    \t\t\t:\tin std_logic;\n');
fprintf(fileID, ['\t\tdata_in\t\t\t:\tin DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
fprintf(fileID, ['\t\tdata_out\t\t:  out DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
fprintf(fileID, ['\t\tindex_out\t\t:  out DATA_IW_REG(0 to ', num2str(N-1) ,' )\n']);
fprintf(fileID, '\t);\n');
fprintf(fileID, ['end entity Bitonic_Sortor_', num2str(N), '_pipe_', num2str(length(Reg_Insert_Pos)-1) ,';\n\n']);
fprintf(fileID, ['architecture rtl of Bitonic_Sortor_', num2str(N), '_pipe_', num2str(length(Reg_Insert_Pos)-1) ,' is\n\n']);

% 向顶层VHDL写入几级寄存器信号
% 输出寄存器
for i = 1: length(Reg_Insert_Pos)
    fprintf(fileID, ['\tsignal layer_out_reg_', num2str(Reg_Insert_Pos(i)), '\t\t: DATA_DW_REG(0 to ', num2str(N - 1), ' );\n' ]);
end
% 输出wire线网
fprintf(fileID, '\n');
for i = 2: length(Reg_Insert_Pos)
    fprintf(fileID, ['\tsignal layer_out_', num2str(Reg_Insert_Pos(i)), '\t\t\t: DATA_DW_REG(0 to ', num2str(N - 1), ' );\n' ]);
end
% 输出寄存器
fprintf(fileID, '\n');
for i = 1: length(Reg_Insert_Pos)
    fprintf(fileID, ['\tsignal index_out_reg_', num2str(Reg_Insert_Pos(i)), '\t\t: DATA_IW_REG(0 to ', num2str(N - 1), ' );\n' ]);
end
% 输出wire线网
fprintf(fileID, '\n');
for i = 2: length(Reg_Insert_Pos)
    fprintf(fileID, ['\tsignal index_out_', num2str(Reg_Insert_Pos(i)), '\t\t\t: DATA_IW_REG(0 to ', num2str(N - 1), ' );\n' ]);
end
fprintf(fileID, '\n');

% Bitonic排序器网络被寄存器拆成length(Reg_Insert_Pos)-1段
for i = 1: length(Reg_Insert_Pos)-1
    fprintf(fileID, ['\tcomponent Bitonic_Sortor_Part_', num2str(i-1), '_pipe_', num2str(length(Reg_Insert_Pos)-1) ,' is\n']);
    fprintf(file_ID, '\t\tgeneric (\n');
    fprintf(file_ID, '\t\t\tIW\t\t\t\t:\tinteger range 0 to 8 := 4;\n');
    fprintf(file_ID, '\t\t\tDW\t\t\t\t:\tinteger range 0 to 15 := 8\n');
    fprintf(file_ID, '\t\t);\n');
    fprintf(fileID, '\t\tport (\n');
    fprintf(fileID, ['\t\t\tdata_in\t\t\t:\tin DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(fileID, ['\t\t\tindex_in\t\t:\tin DATA_IW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(fileID, ['\t\t\tdata_out\t\t:\tout DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(fileID, ['\t\t\tindex_out\t\t:\tout DATA_IW_REG(0 to ', num2str(N-1) ,' )\n']);
    fprintf(fileID, '\t\t);\n');
    fprintf(fileID, '\tend component;\n\n');
end

fprintf(fileID, 'begin\n\n');
for i = 1: length(Reg_Insert_Pos)-1
    % 寄存器输入缓冲
    fprintf(fileID, '\t-------------------------------------------------------------------------------\n');
    fprintf(fileID, ['\t-- Layer ', num2str(i) , '\n']);
    fprintf(fileID, '\t-------------------------------------------------------------------------------\n');
    
    if i == 1
        fprintf(fileID, ['\tlayer_out_reg_', num2str(Reg_Insert_Pos(i)),' <= data_in;\n\n']);
        for j = 0: N-1
            fprintf(fileID, ['\tindex_out_reg_', num2str(Reg_Insert_Pos(i)),'(', num2str(j),') <= CONV_STD_LOGIC_VECTOR(', num2str(j),', ',num2str(log2(N)), ');\n']);
        end
        fprintf(fileID, '\n');
        % 模块调用
        fprintf(fileID, ['\tU_SORTOR_', num2str(i-1),': Bitonic_Sortor_Part_',num2str(i-1),'_pipe_', num2str(length(Reg_Insert_Pos)-1) ,'\n']);
        fprintf(file_ID, '\tgeneric map(\n');
        fprintf(file_ID, '\t\tIW\t\t\t\t=> IW,\n');
        fprintf(file_ID, '\t\tDW\t\t\t\t=> DW\n');
        fprintf(file_ID, '\t)\n');
        fprintf(fileID, '\tport map (\n');
        fprintf(fileID, ['\t\tdata_in\t\t\t=> layer_out_reg_', num2str(Reg_Insert_Pos(i)), ' ,\n']);
        fprintf(fileID, ['\t\tindex_in\t\t=> index_out_reg_', num2str(Reg_Insert_Pos(i)), ' ,\n']);
        fprintf(fileID, ['\t\tdata_out\t\t=> layer_out_', num2str(Reg_Insert_Pos(i+1)), ',\n']);
        fprintf(fileID, ['\t\tindex_out\t\t=> index_out_', num2str(Reg_Insert_Pos(i+1)), '\n']);
        fprintf(fileID, '\t);\n\n');
    else
        fprintf(fileID, '\tprocess (clk)\n');
        fprintf(fileID, '\tbegin\n');
        fprintf(fileID, '\t\tif rising_edge(clk) then\n');
        fprintf(fileID, ['\t\t\tlayer_out_reg_', num2str(Reg_Insert_Pos(i)),' <= layer_out_',num2str(Reg_Insert_Pos(i)),';\n']);
        fprintf(fileID, ['\t\t\tindex_out_reg_', num2str(Reg_Insert_Pos(i)),' <= index_out_',num2str(Reg_Insert_Pos(i)),';\n']);
        fprintf(fileID, '\t\tend if;\n');
        fprintf(fileID, '\tend process;\n\n\n');
        % 模块调用
        fprintf(fileID, ['\tU_SORTOR_', num2str(i-1),': Bitonic_Sortor_Part_',num2str(i-1),'_pipe_', num2str(length(Reg_Insert_Pos)-1) ,'\n']);
        fprintf(file_ID, '\tgeneric map(\n');
        fprintf(file_ID, '\t\tIW\t\t\t\t=> IW,\n');
        fprintf(file_ID, '\t\tDW\t\t\t\t=> DW\n');
        fprintf(file_ID, '\t)\n');
        fprintf(fileID, '\tport map (\n');
        fprintf(fileID, ['\t\tdata_in\t\t\t=> layer_out_reg_', num2str(Reg_Insert_Pos(i)), ' ,\n']);
        fprintf(fileID, ['\t\tindex_in\t\t=> index_out_reg_', num2str(Reg_Insert_Pos(i)), ' ,\n']);
        fprintf(fileID, ['\t\tdata_out\t\t=> layer_out_', num2str(Reg_Insert_Pos(i+1)), ',\n']);
        fprintf(fileID, ['\t\tindex_out\t\t=> index_out_', num2str(Reg_Insert_Pos(i+1)), '\n']);
        fprintf(fileID, '\t);\n\n');
    end
end

% 最后一级寄存器用于输出级
fprintf(fileID, '\tprocess (clk)\n');
fprintf(fileID, '\tbegin\n');
fprintf(fileID, '\t\tif rising_edge(clk) then\n');
fprintf(fileID, ['\t\t\tlayer_out_reg_', num2str(Reg_Insert_Pos(end)),' <= layer_out_',num2str(Reg_Insert_Pos(end)),';\n']);
fprintf(fileID, ['\t\t\tindex_out_reg_', num2str(Reg_Insert_Pos(end)),' <= index_out_',num2str(Reg_Insert_Pos(end)),';\n']);
fprintf(fileID, '\t\tend if;\n');
fprintf(fileID, '\tend process;\n\n\n');
% 输出data_out
fprintf(fileID, ['\tdata_out <= layer_out_reg_', num2str(Reg_Insert_Pos(end)), ';\n']);
fprintf(fileID, ['\tindex_out <= index_out_reg_', num2str(Reg_Insert_Pos(end)), ';\n\n']);
fprintf(fileID, 'end architecture;\n');
fclose(fileID);
disp('双调排序器网络顶层文件编写完成!')


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Bitonic网络拆分写入子模块

for i = 1: length(Reg_Insert_Pos) - 1
    file = fopen(['Sortor_', num2str(N), '/pipe_', num2str(length(Reg_Insert_Pos)-1), '/Bitonic_Sortor_Part_', num2str(i-1),'_pipe_', num2str(length(Reg_Insert_Pos)-1) , '.vhd'], 'w');
    % 写入头部和实体端口
    fprintf(file, 'library ieee; \n');
    fprintf(file, 'use ieee.std_logic_1164.all; \n');
    fprintf(file, 'use ieee.std_logic_signed.all; \n');
    fprintf(file, 'use ieee.std_logic_arith.all; \n\n');
    fprintf(file, 'use work.acmLDPC_pack.all; \n\n');
    fprintf(file, ['entity ', 'Bitonic_Sortor_Part_', num2str(i-1) ,'_pipe_', num2str(length(Reg_Insert_Pos)-1) ,' is\n']);
    fprintf(file, '\tgeneric (\n');
    fprintf(file, '\t\tIW\t\t\t\t:\tinteger range 0 to 8 := 4;\n');
    fprintf(file, '\t\tDW\t\t\t\t:\tinteger range 0 to 15 := 8\n');
    fprintf(file, '\t);\n');
    fprintf(file, '\tport (\n');
    fprintf(file, ['\t\tdata_in\t\t\t:\tin DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(file, ['\t\tindex_in\t\t:\tin DATA_IW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(file, ['\t\tdata_out\t\t:\tout DATA_DW_REG(0 to ', num2str(N-1) ,' );\n']);
    fprintf(file, ['\t\tindex_out\t\t:\tout DATA_IW_REG(0 to ', num2str(N-1) ,' )\n\t);\n']);
    fprintf(file, ['end entity Bitonic_Sortor_Part_', num2str(i-1),'_pipe_', num2str(length(Reg_Insert_Pos)-1) ,';\n\n']);
    fprintf(file, ['architecture rtl of Bitonic_Sortor_Part_', num2str(i-1),'_pipe_', num2str(length(Reg_Insert_Pos)-1) , ' is\n\n']);
    % 写入信号
    layer_num = Reg_Insert_Pos(i)+1:Reg_Insert_Pos(i+1);
    for j = 1:length(layer_num)
        fprintf(file, ['\tsignal layer_out_', num2str(layer_num(j)), ' : DATA_DW_REG(0 to ', num2str(N - 1), ' );\n' ]);
    end
    fprintf(file, '\n');
    for j = 1:length(layer_num)
        fprintf(file, ['\tsignal index_out_', num2str(layer_num(j)), ' : DATA_IW_REG(0 to ', num2str(N - 1), ' );\n' ]);
    end
    % 写入2X2交换子模块定义
    fprintf(file, '\n\n');
    fprintf(file, '\tcomponent Comparator is\n');
    fprintf(file, '\t\tgeneric (\n');
    fprintf(file, '\t\t\tIW\t\t\t\t:\tinteger range 0 to 8 := 4;\n');
    fprintf(file, '\t\t\tDW\t\t\t\t:\tinteger range 0 to 15 := 8\n');
    fprintf(file, '\t\t);\n');
    fprintf(file, '\t\tport (\n');
    fprintf(file, '\t\t\ta_in\t\t: in STD_LOGIC_VECTOR(DW-1 downto 0);\n');
    fprintf(file, '\t\t\ta_in_idx\t: in STD_LOGIC_VECTOR(IW-1 downto 0);\n');
    fprintf(file, '\t\t\tb_in\t\t: in STD_LOGIC_VECTOR(DW-1 downto 0);\n');
    fprintf(file, '\t\t\tb_in_idx\t: in STD_LOGIC_VECTOR(IW-1 downto 0);\n');
    fprintf(file, '\t\t\torange\t\t: in STD_LOGIC;\n');
    fprintf(file, '\t\t\ta_out\t\t: out STD_LOGIC_VECTOR(DW-1 downto 0);\n');
    fprintf(file, '\t\t\ta_out_idx\t: out STD_LOGIC_VECTOR(IW-1 downto 0);\n');
    fprintf(file, '\t\t\tb_out\t\t: out STD_LOGIC_VECTOR(DW-1 downto 0);\n');
    fprintf(file, '\t\t\tb_out_idx\t: out STD_LOGIC_VECTOR(IW-1 downto 0)\n');
    fprintf(file, '\t\t);\n');
    fprintf(file, '\tend component;\n\n');
    fprintf(file, 'begin\n\n\n');
    
    % 2X2交换子模块调用
    for j = layer_num(1):layer_num(end)
        fprintf(file, '\t-------------------------------------------------------------------------------\n');
        fprintf(file, ['\t-- Layer ', num2str(j) , '\n']);
        fprintf(file, '\t-------------------------------------------------------------------------------\n');
        for k = 0:N/2-1
            fprintf(file, ['\tU_SWITCH_', num2str(j), '_', num2str(k),': Comparator \n']);
            fprintf(file, '\tgeneric map(\n');
            fprintf(file, '\t\tIW\t\t\t=> IW,\n');
            fprintf(file, '\t\tDW\t\t\t=> DW\n');
            fprintf(file, '\t)\n');
            fprintf(file, '\tport map (\n');
            if j == layer_num(1)
                fprintf(file, ['\t\ta_in      \t\t=> data_in(', num2str(conn_mat(j, 2*k+1)), '),\n']);
                fprintf(file, ['\t\ta_in_idx  \t\t=> index_in(', num2str(conn_mat(j, 2*k+1)), '),\n']);
                fprintf(file, ['\t\tb_in      \t\t=> data_in(', num2str(conn_mat(j, 2*k+2)), '),\n']);
                fprintf(file, ['\t\tb_in_idx  \t\t=> index_in(', num2str(conn_mat(j, 2*k+2)), '),\n']);
            else
                fprintf(file, ['\t\ta_in      \t\t=> layer_out_',num2str(j-1) ,'(', num2str(conn_mat(j, 2*k+1)), '),\n']);
                fprintf(file, ['\t\ta_in_idx  \t\t=> index_out_',num2str(j-1) ,'(', num2str(conn_mat(j, 2*k+1)), '),\n']);
                fprintf(file, ['\t\tb_in      \t\t=> layer_out_',num2str(j-1) ,'(', num2str(conn_mat(j, 2*k+2)), '),\n']);
                fprintf(file, ['\t\tb_in_idx  \t\t=> index_out_',num2str(j-1) ,'(', num2str(conn_mat(j, 2*k+2)), '),\n']);
            end
            fprintf(file, ['\t\torange        \t=> ''', num2str(orange_mat(j, k+1)), ''',\n']);
            fprintf(file, ['\t\ta_out         \t=> layer_out_', num2str(j) ,'(', num2str(conn_mat(j, 2*k+1)), '),\n']);
            fprintf(file, ['\t\ta_out_idx     \t=> index_out_', num2str(j) ,'(', num2str(conn_mat(j, 2*k+1)), '),\n']);
            fprintf(file, ['\t\tb_out         \t=> layer_out_', num2str(j) ,'(', num2str(conn_mat(j, 2*k+2)), '),\n']);
            fprintf(file, ['\t\tb_out_idx     \t=> index_out_', num2str(j) ,'(', num2str(conn_mat(j, 2*k+2)), ')\n']);
            fprintf(file, '\t);\n\n');
        end
    end
    fprintf(file, ['\tdata_out <= layer_out_', num2str(layer_num(end)), ';\n']);
    fprintf(file, ['\tindex_out <= index_out_', num2str(layer_num(end)), ';\n\n']);
    fprintf(file, 'end architecture;\n');
    fclose(file);
    disp(['Bitonic排序网络结构Part ', num2str(i-1), ' HDL文件编写完成!'])
end
