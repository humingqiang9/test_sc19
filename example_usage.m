% 示例：使用 solve_linear_system 函数求解线性方程组

% 定义线性方程组 Ax = b
% 例如求解：
% 2x + 3y + z = 1
% x + 4y + 2z = 2
% 3x + y + 5z = 3

A = [2, 3, 1;
     1, 4, 2;
     3, 1, 5];

b = [1; 2; 3];

% 调用函数求解
fprintf('求解线性方程组:\n');
fprintf('2x + 3y + z = 1\n');
fprintf('x + 4y + 2z = 2\n');
fprintf('3x + y + 5z = 3\n\n');

solution = solve_linear_system(A, b);

% 验证解
fprintf('\n验证: 将解代入原方程组\n');
result = A * solution;
for i = 1:length(b)
    fprintf('方程 %d: 左边 = %.6f, 右边 = %.6f\n', i, result(i), b(i));
end