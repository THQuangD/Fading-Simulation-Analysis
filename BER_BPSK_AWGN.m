N = 10^6; %so bit
rand('state',100);
randn('state',200);
% May phat
phat = rand(1,N)>0.5; %tao ma tran 0,1 voi xac suat bang nhau
s = 2*phat-1; %dieu che BPSK
n = 1/sqrt(2)*[randn(1,N) + j*randn(1,N)]; %nhieu trang GAUS
Eb_N0_dB = [-3:10]; %nhieu gia tri Eb/N0
for ii = 1:length(Eb_N0_dB)
    % Nhieu cong
    y = s + 10^(-Eb_N0_dB(ii)/20)*n; % them nhieu trang gaus
    thu = real(y)>0;
    nErr(ii) = size(find([phat- thu]),2);
end
simBer = nErr/N; % simulation BER
theoryBer = 0.5*erfc(sqrt(10.^(Eb_N0_dB/10))); % BER theo lý thuyết
% vẽ BER
close all
figure
semilogy(Eb_N0_dB,theoryBer,'y.-');
hold on
semilogy(Eb_N0_dB,simBer,'ro');
axis([-3 10 10^-5 0.5])
grid on
legend('theory', 'simulation');
xlabel('Eb/No, dB');
ylabel('Bit Error Rate');
title('BER-BPSK-AWGN');