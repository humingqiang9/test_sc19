% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 求解以下线性方程组：
% 2x + y = 5
% x - 3y = 1

% 定义系数矩阵 A 和常数向量 b
A = [2 1; 1 -3];
b = [5; 1];

% 调用函数求解
x = solve_linear_system(A, b);

% 显示结果
fprintf('方程组的解为:\n');
fprintf('x1 = %.4f\n', x(1));
fprintf('x2 = %.4f\n', x(2));

% 验证解的正确性
residual = A * x - b;
fprintf('\n验证 (A*x - b 应该接近零):\n');
fprintf('%.6f\n', residual);

% 另一个示例：三元线性方程组
fprintf('\n\n另一个示例:\n');
A2 = [1 2 3; 4 5 6; 7 8 10];
b2 = [1; 2; 3];
x2 = solve_linear_system(A2, b2);
fprintf('三元方程组的解:\n');
for i = 1:length(x2)
    fprintf('x%d = %.4f\n', i, x2(i));
end