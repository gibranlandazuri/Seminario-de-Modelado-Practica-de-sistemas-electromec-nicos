clear; clc; close all

Ra = 2;
Kt = 0.01;
b  = 0.0012;
La = 0.023;
Ke = 0.01;
J  = 0.001;

Tsim = [0 1];
x0 = [0; 0; 0];

options = odeset('MaxStep', 1e-3);
[t, x] = ode45(@(t,x) motor(t, x, Ra, Kt, b, La, Ke, J), Tsim, x0, options);

figure
subplot(2,1,1)
plot(t, x(:,1), 'b', 'LineWidth', 1.5)
grid on
title('Corriente')

subplot(2,1,2)
plot(t, x(:,2), 'r', 'LineWidth', 1.5)
grid on
title('Velocidad')

function dx = motor(t, x, Ra, Kt, b, La, Ke, J)
    ia   = x(1);
    omega = x(2);
    
    va = 1;
    
    dx = zeros(3,1);
    dx(1) = (va - Ra*ia - Ke*omega) / La;
    dx(2) = (Kt*ia - b*omega) / J;
    dx(3) = omega;
end
