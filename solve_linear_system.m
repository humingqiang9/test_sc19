function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵A是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘解');
        solution = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            solution = A \ b;
        else
            % 使用左除运算求解线性方程组
            solution = A \ b;
        end
    end
end

% 示例用法
% A = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
% b = [1; -2; 0];
% x = solve_linear_system(A, b);
% fprintf('解为: [%.4f, %.4f, %.4f]\n', x(1), x(2), x(3));