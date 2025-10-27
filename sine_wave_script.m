% MATLAB script to plot a sine wave
clear all;
close all;

% Define the x-axis values
x = 0:0.01:2*pi;

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;