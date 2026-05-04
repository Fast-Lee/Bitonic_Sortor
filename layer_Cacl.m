%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%---------------------------双调排序器层数计算------------------------------%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [layer, conn_mat, orange_mat] = layer_Cacl(N)
% Input:
%   N           : 排序个数
% Output: 
%   layer       : 排序器层数
%   conn_mat    : 单个层之间的连接关系
%   orange_mat  : cross or bar?

layer = 0;
conn_mat = [];
orange_mat = [];


half_stride = 1;
hn = N / 2;
stride = 2;

while(stride <= N)
    s = stride;
    while(s >= 2)
        layer = layer + 1;
        coff = [];
        o = [];
        hs = floor(s/2);
        for i = 0:hn-1
            orange = mod(floor(i/half_stride), 2) == 0;
            j = floor(i/hs) * s + mod(i, hs);
            k = j + hs;
            coff = [coff j k];
            o = [o orange];
        end
        conn_mat = [conn_mat; coff];
        orange_mat = [orange_mat; o];
        s = hs;
    end
    half_stride = stride;
    stride = stride * 2;
end

end