%% 应用滤波器到图像函数
% 在频域应用滤波器进行图像滤波
% 输入参数：
%   img: 输入图像（灰度图像）
%   H: 滤波器传递函数矩阵
% 输出：
%   filtered_img: 滤波后的图像（uint8格式）

function filtered_img = apply_filter(img, H)
    % 将图像转换为double精度以进行FFT
    img_double = im2double(img);

    % 进行二维傅里叶变换
    F = fft2(img_double);
    F_shifted = fftshift(F); % 将零频移到中心

    % 在频域相乘滤波器
    F_filtered = F_shifted .* H;

    % 反傅里叶变换
    F_inverse_shifted = ifftshift(F_filtered); % 恢复零频位置
    img_filtered = real(ifft2(F_inverse_shifted)); % 取实部

    % 将结果转换回uint8格式
    filtered_img = im2uint8(img_filtered);
end

