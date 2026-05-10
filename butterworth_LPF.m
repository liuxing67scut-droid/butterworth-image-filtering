%% 巴特沃斯低通滤波器设计函数
% 生成二维巴特沃斯低通滤波器
% 输入参数：
%   x, y: 图像尺寸（行数和列数）
%   D0: 截止频率（距离阈值）
%   n: 滤波器阶数
% 输出：
%   H: 滤波器传递函数矩阵（大小为 x x y）

function H = butterworth_LPF(x, y, D0, n)

    H = zeros(x, y);
    center_row = floor(x/2) + 1; % 频域中心行
    center_col = floor(y/2) + 1; % 频域中心列

    for i = 1:x
        for j = 1:y
            distance = sqrt((i-center_row)^2 + (j-center_col)^2); % 计算到中心的距离
            H(i,j) = 1 / (1 + (distance/D0)^(2*n)); % 巴特沃斯低通滤波器公式
        end
    end
end