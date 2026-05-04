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

classdef BitonicSorter
    % BitonicSorter
    % Static utility class for bitonic sort and layer connection generation.

    methods
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        %--------------------------- Bitonic Sort --------------------------%
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        function [data_sorted, index] = BitonicSort(obj, data, isDesc)
            % Input:
            %   data        : input data vector
            %   isDesc      : 0 for ascending, 1 for descending
            % Output:
            %   data_sorted : sorted data
            %   index       : original indices after sorting

            len = length(data);

            if mod(len, 2) ~= 0 || bitand(len, len - 1) ~= 0
                error('BitonicSort: input length must be a power of 2.');
            end

            index = 0:len-1;
            data_sorted = data;

            half_stride = 1;
            hn = len / 2;
            stride = 2;

            while (stride <= len)
                s = stride;
                while (s >= 2)
                    hs = floor(s / 2);
                    for i = 0:hn-1
                        orange = mod(floor(i / half_stride), 2) == 0;
                        j = floor(i / hs) * s + mod(i, hs);
                        k = j + hs;

                        if isDesc == 1
                            if (orange == 1 && data_sorted(j + 1) < data_sorted(k + 1))
                                t = data_sorted(k + 1);
                                data_sorted(k + 1) = data_sorted(j + 1);
                                data_sorted(j + 1) = t;

                                t = index(j + 1);
                                index(j + 1) = index(k + 1);
                                index(k + 1) = t;
                            elseif (orange == 0 && data_sorted(j + 1) > data_sorted(k + 1))
                                t = data_sorted(k + 1);
                                data_sorted(k + 1) = data_sorted(j + 1);
                                data_sorted(j + 1) = t;

                                t = index(j + 1);
                                index(j + 1) = index(k + 1);
                                index(k + 1) = t;
                            end
                        elseif isDesc == 0
                            if (orange == 1 && data_sorted(j + 1) > data_sorted(k + 1))
                                t = data_sorted(k + 1);
                                data_sorted(k + 1) = data_sorted(j + 1);
                                data_sorted(j + 1) = t;

                                t = index(j + 1);
                                index(j + 1) = index(k + 1);
                                index(k + 1) = t;
                            elseif (orange == 0 && data_sorted(j + 1) < data_sorted(k + 1))
                                t = data_sorted(k + 1);
                                data_sorted(k + 1) = data_sorted(j + 1);
                                data_sorted(j + 1) = t;

                                t = index(j + 1);
                                index(j + 1) = index(k + 1);
                                index(k + 1) = t;
                            end
                        else
                            error('BitonicSort: isDesc must be 0 or 1.');
                        end
                    end
                    s = hs;
                end
                half_stride = stride;
                stride = stride * 2;
            end
        end

        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        %--------------------- Bitonic Sort Layer Calc --------------------%
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        function [layer, conn_mat, orange_mat] = layer_Cacl(obj, N)
            % Input:
            %   N           : number of elements to sort
            % Output:
            %   layer       : number of sorter layers
            %   conn_mat    : connection relationship for each layer
            %   orange_mat  : cross or bar indicator for each comparator

            if mod(N, 2) ~= 0 || bitand(N, N - 1) ~= 0
                error('layer_Cacl: N must be a power of 2.');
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
    end
end