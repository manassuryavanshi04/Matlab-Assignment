clc;
clear;
f = @(x)-(x-3)^2+10; 	%Evaluation function 

x = 0;			%initaial state 
step = 1;
while true
    fx = f(x);
    left=f(x-1);
    right=f(x+1);

fprintf("Step %d: Current x = %d, f(x) = %.2f\n",step,x,f(x));

    if left > fx
        x = z-1;
        disp(" Moving to left neighbour")
    elseif right > fx
        x = x+1;
        disp(" Moving to right neighbour")
    else
        disp(" No better neighbour found")
        disp(" Local Optimum Reached")
        break
    end

    step = step + 1;
end
fprintf("\n Final state: x = %d,f(x) = %.2f\n",x,f(x));