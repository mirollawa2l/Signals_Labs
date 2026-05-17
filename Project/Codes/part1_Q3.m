syms x t n
x= exp(-t);
Dn = 1/pi * int ( x.* exp(-2.* n.* t.* j) , t , 0 , pi); %int of x * e^(-2ntj) with respect to t from 0 -> pi
n = -10 : 10;
Dn_values= subs(Dn,n);
subplot(1,2,1);
stem(n,abs(Dn_values)); %stem to generate discrete values
title('Dn Values');


subplot(1,2,2);
stem(n,angle(Dn_values)); %stem to generate discrete values
title('Dn Angles');