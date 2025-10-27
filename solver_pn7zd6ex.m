function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solveLinearSystem(A, b);
%   % 结果: x = [1; 1]

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: 系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须等于常数向量b的长度');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的秩以确定解的存在性
    rankA = rank(A);
    augmented_matrix = [A, b];
    rankAug = rank(augmented_matrix);
    
    if rankA ~= rankAug
        error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
    elseif rankA < n
        warning('方程组有无穷多解，因为系数矩阵的秩小于未知数的个数');
        % 使用最小二乘解
        x = A \ b;
    else
        % 使用左除运算求解（最有效的方法）
        x = A \ b;
    end
    
    % 验证解的正确性（可选）
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的精度可能不高，残差为: %e', residual);
    end
end