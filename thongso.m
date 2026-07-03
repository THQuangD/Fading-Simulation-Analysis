K = 10;

if K == 0
    A = 0;
    sigma_tao = 1/sqrt(2);
else
    A = sqrt(K/(K+1));              %(4)
    sigma_tao = sqrt(1/(2*(K+1)));  %(5)
end