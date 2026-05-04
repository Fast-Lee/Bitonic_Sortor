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

clc; clear; clc;

N = 32;
for i = 1:1000
    a = randi([0, 100], 1, N);
    [a1, b1] = sort(a);
    [a2, b2] = BitonicSorter().BitonicSort(a, 0);
    if a1 ~= a2
        disp('排序出现错误');
    end
    if b1 ~= b2+1
        disp('索引出现错误');
    end
end


list = [37, 20, -25, 94, 95, 87, 10, 62,-49, -22, -16, 107, 1, 98, -127,57, -50, 67, -29, -115, -8, 7, 66, -31, -8, -123, 78, -33, -44, 66, 61, 43
        27, 65, 106, 22, 96, -38, -68, -12, -107, -123, -9, -127, -105, 47, 58, 60, 21, -107, 122, -103, 92, 8, -44, -41,-109, -40, 78, -34,70, 105, 67, -26
    ];

[layer, conn_mat, orange_mat] = layer_Cacl(N);

source_data = list(1, :);

for i = 1: layer
    for j = 0:N/2-1 
        addr1 = conn_mat(i, 2*j + 1) + 1;
        addr2 = conn_mat(i, 2*j + 2) + 1;
        data1 = source_data(addr1);
        data2 = source_data(addr2);
        if orange_mat(i, j+1) == 1 && data1 > data2
            t = source_data(addr1);
            source_data(addr1) = source_data(addr2);
            source_data(addr2) = t;
        elseif orange_mat(i, j+1) == 0 && data1 < data2
            t = source_data(addr1);
            source_data(addr1) = source_data(addr2);
            source_data(addr2) = t;
        end
    end
    
end


[data1, idx] = sort(list(1, :));
length(find(source_data ~= data1))

% [a, b] = BitonicSort(list(2, :), 0)
[a, b] = BitonicSorter().BitonicSort(list(2, :), 0)