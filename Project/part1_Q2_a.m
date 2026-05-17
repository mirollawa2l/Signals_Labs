fs=5; %sampling frequency
ts=1/fs;
t=linspace(-100000,100000,200000*fs); %to avoid 0 as sinc = sinx/x so math error
x=(10^(-3)) * t;
m= (sin(x) ./ x) .^2; % . to multiply and divide each element
subplot(1,2,1);
plot(t,m)
title('Time domain')
xlabel('Time (s)');
ylabel('Amplitude');

M= ts * fftshift(fft(m)); %fftshift to centre the function about y - axis
n= length( m );
f= ( -n/2 : n/2-1 ) * ( fs/2 );
w= 2*pi*f; %generate w from -fs/2 to fs/2
subplot(1,2,2);
plot( w , abs(M)) %as M is complex so i take magnitude only and not angle
xlabel('Frequency (Hz)');
ylabel('Magnitude')
xlim([-1,1]) %to zoom the figure 
title('Frequency domain')
