clc
clear
%%
Data = xlsread("Matlab Simulink Course\Battery_Parameters.xlsx")
SOC = Data(:,1);
OCV = Data(:,2);
Chg_R = Data(:,3);
Dis_R = Data(:,4);
%%
plot(SOC,OCV)
figure
plot(SOC,Chg_R)
figure
plot(SOC_Dis_R)
%%
I = 2.3;
Cn = 2.3*3600;
sim("Matlab Simulink Course\Project6a_Discharge.slx")
