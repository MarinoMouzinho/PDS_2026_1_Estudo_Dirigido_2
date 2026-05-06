clc;
clear ;
close all ;

x = [2 5 4 6 8 7 5 4];
h = (1/3) *[1 1 1];

y = conv (x , h) ;

figure ;
stem (0: length ( x) -1,x ,'filled');
grid on ;
xlabel ('n');
ylabel ('x[n]') ;
title ('Sinal original ');

figure ;
stem (0: length ( y) -1,y ,'filled');
grid on ;
xlabel ('n');
ylabel ('y[n]') ;
title ('Sinal suavizado por convolucao ');