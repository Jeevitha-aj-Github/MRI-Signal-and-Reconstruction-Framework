% rf_pulse_simulation.m
% Simple RF pulse generation and visualization

clear; clc; close all;

dt = 0.001;      % ms
t_end = 5;       % ms
t = 0:dt:t_end;

rf_start = 1;    % ms
rf_end = 2;      % ms
B1_amp = 1e-5;   % Tesla

B1 = zeros(size(t));

for k = 1:length(t)
    if t(k) >= rf_start && t(k) <= rf_end
        B1(k) = B1_amp;
    end
end

figure;
plot(t, B1);
xlabel('Time (ms)');
ylabel('B1 Amplitude (Tesla)');
title('Simulated RF Pulse');
grid on;
