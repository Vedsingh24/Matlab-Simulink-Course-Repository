clc
clear
sim_time = 100;
M=1;
b=1.0;
k = 20;
F = 5;
sim("Matlab Simulink Course\Project4_Laplace.slx")
open_system("Matlab Simulink Course\Project4_Laplace.slx")