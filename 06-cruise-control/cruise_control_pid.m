m = 1000;
b=50;
r=10;
s=tf('s');
car_tf=(1/(m*s + b));
kp = 500;

%%
% PID controller implementation
ki = 100;
kd = 10;

controller = pid(kp,ki,kd);
final_tf = feedback(car_tf*controller,1);
figure
step(r*final_tf,t)
axis([0 20 0 10])




