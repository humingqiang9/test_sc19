function solution = linear_solver_12345(A, b)
% LINEAR_SOLVER_12345 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵A不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < 1e-10
            warning('矩阵A接近奇异，解可能不稳定');
        end
    end
    
    % 使用左除运算符求解线性方程组
    solution = A \ b;
    
    % 验证解的正确性
    residual = A * solution - b;
    residual_norm = norm(residual);
    
    fprintf('解向量 x = \n');
    for i = 1:length(solution)
        fprintf('  x(%d) = %.6f\n', i, solution(i));
    end
    
    fprintf('\n残差范数 ||Ax - b|| = %.2e\n', residual_norm);
    
end