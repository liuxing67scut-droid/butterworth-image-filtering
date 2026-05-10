% 巴特沃斯滤波器图像处理主脚本
% 功能：读取图像，添加噪声，使用巴特沃斯低通和高通滤波器进行去噪和边缘检测


clear all;
clear
clc;

% 读取图像文件
[file, path] = uigetfile('*.jpg');
img = imread([path, file]);
[x, y, dim] = size(img);
img_origin = img; % 保存原图用于显示

% 转换为灰度图像
img = rgb2gray(img);

% 添加高斯噪声
noise_var = 0.01; % 噪声方差
img_noise = imnoise(img, 'gaussian', 0, noise_var); % 添加均值为0的高斯噪声

% 设计二维巴特沃斯低通滤波器
D0 = 50; % 截止频率（距离）
N0 = 2; % 滤波器阶数
LP = butterworth_LPF(x, y, D0, N0);

% 应用低通滤波器进行去噪
img_afterLP = apply_filter(img_noise, LP);

% 设计二维巴特沃斯高通滤波器
D1 = 25; % 截止频率（距离）
N1 = 3; % 滤波器阶数
HP = butterworth_HPF(x, y, D1, N1);

% 应用高通滤波器进行边缘检测
img_afterHP = apply_filter(img_afterLP, HP);



% %作图
% %原图灰度频谱
% F_origin = fftshift(fft2(double(img)));
% F_origin_log = log(1 + abs(F_origin));
% figure(1)
% imshow(F_origin_log, []); title('原图灰度频谱');
% 
% %加噪后频谱
% F_noise = fftshift(fft2(double(img_noise)));
% F_noise_log = log(1 + abs(F_noise));
% figure(2)
% imshow(F_noise_log, []); title('加噪后图像频谱');
% 
% %LP
% figure(3)
% imshow(LP, []); title(sprintf('巴特沃斯\nD0=%d, n=%d', D0, N0));
% 
% %滤波后
% figure(4)
% imshow(img_afterLP, []); title('巴特沃斯滤波结果');
% %滤波后频谱
% F_afterLP = fftshift(fft2(double(img_afterLP)));
% F_afterLP_log = log(1 + abs(F_afterLP));
% figure(5)
% imshow(F_afterLP_log, []); title('滤波后图像频谱');
% 
% %HP
% figure(6)
% imshow(HP, []); title(sprintf('巴特沃斯HP\nD0=%d, n=%d', D1, N1));
% 
% %滤波后
% figure(7)
% imshow(img_afterHP, []); title('巴特沃斯高通滤波结果');
% %滤波后频谱
% F_afterHP = fftshift(fft2(double(img_afterHP)));
% F_afterHP_log = log(1 + abs(F_afterHP));
% figure(8)
% imshow(F_afterHP_log, []); title('高通滤波后图像频谱');


% 显示全部处理结果
figure(10)
    subplot(2,3,1);
        imshow(img_origin); title('原图');
    subplot(2,3,2);
        imshow(img); title('灰度');
    subplot(2,3,3);
        imshow(img_noise); title('加噪(高斯)');
    subplot(2,3,4);
        imshow(img_afterLP); title('低通滤波后');
    subplot(2,3,5);
        imshow(img_afterHP); title('高通滤波后');


