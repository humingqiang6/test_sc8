function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
% 输出:
%   x - 解向量
%   info - 求解信息结构体
%        info.success - 是否成功求解
%        info.method - 使用的求解方法
%        info.condition_number - 矩阵条件数

    % 初始化信息结构体
    info.success = false;
    info.method = '';
    info.condition_number = cond(A);
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= n
        error('常数向量b的长度必须与矩阵A的行数相等');
    end
    
    % 检查矩阵是否奇异或接近奇异
    if rcond(A) < eps
        warning('矩阵A接近奇异，解可能不准确');
    end
    
    % 尝试不同的求解方法
    try
        % 首先尝试直接求解 A*x = b
        x = A \ b;
        info.success = true;
        info.method = 'Backslash operator (\)';
    catch ME
        % 如果直接求解失败，尝试使用伪逆
        warning('直接求解失败，尝试使用伪逆');
        try
            x = pinv(A) * b;
            info.success = true;
            info.method = 'Pseudoinverse (pinv)';
        catch
            % 如果伪逆也失败，尝试最小二乘解
            warning('伪逆求解也失败，尝试最小二乘解');
            x = A \ b;  % 使用最小二乘意义下的解
            info.success = true;
            info.method = 'Least squares (backslash)';
        end
    end
    
    % 验证解的准确性
    residual = norm(A * x - b);
    info.residual = residual;
    
    if residual > 1e-10
        warning(['解的残差较大: ', num2str(residual)]);
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 简单的3x3系统
    fprintf('\n示例1: 3x3线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('系数矩阵A1:\n');
    disp(A1);
    fprintf('常数向量b1:\n');
    disp(b1);
    fprintf('解向量x1:\n');
    disp(x1);
    fprintf('求解方法: %s\n', info1.method);
    fprintf('残差: %e\n', info1.residual);
    
    % 示例2: 2x2系统
    fprintf('\n示例2: 2x2线性方程组\n');
    A2 = [3, 2; 
          1, 4];
    b2 = [7; 8];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('系数矩阵A2:\n');
    disp(A2);
    fprintf('常数向量b2:\n');
    disp(b2);
    fprintf('解向量x2:\n');
    disp(x2);
    fprintf('求解方法: %s\n', info2.method);
    fprintf('残差: %e\n', info2.residual);
end