function example_linear_system()
% EXAMPLE_LINEAR_SYSTEM 示例演示如何使用线性求解器
% 此函数演示了使用linear_solver函数求解线性方程组的方法

    % 示例1：2x2线性方程组
    % 2x + y = 5
    % x - 3y = 7
    fprintf('示例1：求解2x2线性方程组\n');
    fprintf('方程组：\n');
    fprintf('2x + y = 5\n');
    fprintf('x - 3y = 7\n');
    
    A1 = [2, 1; 1, -3];
    b1 = [5; 7];
    
    x1 = linear_solver(A1, b1);
    
    fprintf('解为：x = %.4f, y = %.4f\n', x1(1), x1(2));
    fprintf('\n');
    
    % 示例2：3x3线性方程组
    % 3x + 2y + z = 10
    % x + 4y - z = 8
    % 2x - y + 5z = 6
    fprintf('示例2：求解3x3线性方程组\n');
    fprintf('方程组：\n');
    fprintf('3x + 2y + z = 10\n');
    fprintf('x + 4y - z = 8\n');
    fprintf('2x - y + 5z = 6\n');
    
    A2 = [3, 2, 1; 1, 4, -1; 2, -1, 5];
    b2 = [10; 8; 6];
    
    x2 = linear_solver(A2, b2);
    
    fprintf('解为：x = %.4f, y = %.4f, z = %.4f\n', x2(1), x2(2), x2(3));
    fprintf('\n');
    
    % 示例3：验证解的正确性
    fprintf('验证第二个例子的解：\n');
    verification = A2 * x2;
    fprintf('Ax = [%.4f; %.4f; %.4f]\n', verification(1), verification(2), verification(3));
    fprintf('b  = [%.4f; %.4f; %.4f]\n', b2(1), b2(2), b2(3));
end