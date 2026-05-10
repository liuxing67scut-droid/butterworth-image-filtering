%% 巴特沃斯高通滤波器设计函数
% 生成二维巴特沃斯高通滤波器
% 输入参数：
%   x, y: 图像尺寸（行数和列数）
%   D0: 截止频率（距离阈值）
%   n: 滤波器阶数
% 输出：
%   H: 滤波器传递函数矩阵（大小为 x x y）

function H = butterworth_HPF(x, y, D0, n)

    H = zeros(x, y);
    center_row = floor(x/2) + 1; % 频域中心行
    center_col = floor(y/2) + 1; % 频域中心列

    for i = 1:x
        for j = 1:y
            distance = sqrt((i-center_row)^2 + (j-center_col)^2); % 计算到中心的距离

            % 中心点特殊处理，避免除零
            if distance == 0
                H(i,j) = 0; % 高通滤波器在DC分量处为0
            else
                H(i,j) = 5 / (1 + (D0/distance)^(2*n)); % 巴特沃斯高通滤波器公式（系数5为调整值）
            end
        end
    end
end