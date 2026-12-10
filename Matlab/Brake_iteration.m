clc;
clear all;

m = 1302;
g = 9.81;
L = 2.7;
h = 0.55;

mu = 0.6;
beta = 0.75;
F_req = 8000;

F_res = 418.23;

a = -6;

Zf_initial = 0.6*m*g;
Zr_initial = 0.4*m*g;

error = 1;

iteration = 0;
max_iteration = 100;

while error >= 0.0001 && iteration < max_iteration
    iteration = iteration +1;
    delta_Z = -(m*a*h)/ L;

    Zf = Zf_initial + delta_Z;
    Zr = Zr_initial - delta_Z;

    front_brake = beta*F_req;
    rear_brake = (1-beta) *F_req;

    F_brake_front = min(front_brake, mu*Zf);
    F_brake_rear = min(rear_brake , mu*Zr);

    F_brake_total = F_brake_rear + F_brake_front;
    a_new = -(F_brake_total +F_res)/m;

    error = abs(a_new - a);

    a = a_new;

end


fprintf('Final Acceleration: %.4f m/s^2\n' , a);
fprintf('Number of iterations: %d\n', iteration);
fprintf('Final error: %.6f\n', error);

