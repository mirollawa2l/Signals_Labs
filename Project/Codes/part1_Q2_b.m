fs=5; %sampling frequency
ts=1/fs;
t=linspace(-100000,100000,200000*fs); %to avoid 0 as sinc = sinx/x so math error
x=(10^(-3)) * t;
m= (sin(x) ./ x) .^2; % . to multiply and divide each element
r= m .* cos(2*pi * (10^5) *t );
subplot(1,2,1);
plot(t,r)
title('Time domain')
xlabel('Time (s)');
ylabel('Amplitude');


R= ts * fftshift(fft(r));
n= length(r);
f= ( -n/2 : n/2-1 ) * ( fs/n );
w= 2*pi*f;
subplot(1,2,2);
plot(w,abs(R))
title('Frequency domain')
xlabel('Frequency (Hz)');
ylabel('Magnitude')
