t = -6 : 0.05 : 6; %start = -6 step = 0.05 end = 6
%in 1 sec I have 200 points in between fs = 200
y = exp(-abs(t) / 5) .* ( (t>=-1) - (t>=3) ); %equivalent to [ u(t+1) - u(t-3) ] 
subplot(2,2,1); %create space 2*2 and generate it in the 1st
plot(t,y)
xlabel('Time (s)');
ylabel('Amplitude');
title('y=e^ |t/5| [u(t+1)-u(t-3)]') %set title y
y1 = exp(-abs(3*t) / 5) .* [ ((3*t)>=-1) - ((3*t)>=3) ]; %change t -> 3t
subplot(2,2,2); %create space 2*2 and generate it in the 2nd
plot(t,y1)
xlabel('Time (s)');
ylabel('Amplitude');
title('y1=y(3t)') %set title y1
y2 = exp(-abs(t+2) / 5) .* ( ((t+2)>=-1) - ((t+2)>=3) ); %change t -> t+2
subplot(2,2,3); %create space 2*2 and generate it in the 3rd
plot(t,y2)
xlabel('Time (s)');
ylabel('Amplitude');
title('y2=y(t+2)') %set title y2
y3 = exp(-abs(4-2*t) / 5) .* ( ((4-2*t)>=-1) - ((4-2*t)>=3) ); %change t -> 4-2*t
subplot(2,2,4); %create space 2*2 and generate it in the 4th
plot(t,y3)
xlabel('Time (s)');
ylabel('Amplitude');
title('y3=y(4-2t)') %set title y3