function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 求解信息结构体
%       info.status - 求解状态 ('success', 'singular', 'ill_conditioned')
%       info.condition_number - 矩阵条件数
%       info.residual - 残差范数

    % 检查输入参数
    if nargin < 2
        error('需要提供系数矩阵A和常数向量b');
    end
    
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 初始化信息结构体
    info.status = 'success';
    info.condition_number = cond(A);
    
    % 检查矩阵是否接近奇异
    if info.condition_number > 1e12
        info.status = 'ill_conditioned';
        warning('矩阵接近奇异或病态条件，解可能不准确');
    elseif det(A) == 0
        info.status = 'singular';
        error('矩阵奇异，方程组无唯一解');
    end
    
    % 使用MATLAB内置方法求解
    if strcmp(info.status, 'success') || strcmp(info.status, 'ill_conditioned')
        x = A \ b;  % 使用左除法求解
        
        % 计算残差
        residual = A * x - b;
        info.residual = norm(residual);
    else
        x = [];
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 简单的3x3系统
    A1 = [2, 1, 1;
          1, 3, 2;
          1, 0, 0];
    b1 = [4; 5; 1];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵A1:\n');
    disp(A1);
    fprintf('常数向量b1:\n');
    disp(b1);
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('解 x1:\n');
    disp(x1);
    fprintf('求解状态: %s\n', info1.status);
    fprintf('条件数: %.2e\n', info1.condition_number);
    fprintf('残差范数: %.2e\n', info1.residual);
    fprintf('\n');
    
    % 验证解
    fprintf('验证 A1*x1 = b1:\n');
    disp(A1 * x1);
    fprintf('实际b1:\n');
    disp(b1);
    fprintf('\n');
    
    % 示例2: 2x2系统
    A2 = [3, 2;
          1, 4];
    b2 = [7; 8];
    
    fprintf('示例2:\n');
    fprintf('系数矩阵A2:\n');
    disp(A2);
    fprintf('常数向量b2:\n');
    disp(b2);
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('解 x2:\n');
    disp(x2);
    fprintf('求解状态: %s\n', info2.status);
    fprintf('条件数: %.2e\n', info2.condition_number);
    fprintf('残差范数: %.2e\n', info2.residual);
    fprintf('\n');
    
    % 验证解
    fprintf('验证 A2*x2 = b2:\n');
    disp(A2 * x2);
    fprintf('实际b2:\n');
    disp(b2);
end