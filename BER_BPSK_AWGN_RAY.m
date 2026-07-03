bit_count = 10000;
SNR = 0: 1: 40;
for aa = 1: 1: length(SNR)
    T_Errors = 0;
    T_bits = 0;
    while T_Errors < 100
        % bit ngau nhien
        uncoded_bits = round(rand(1,bit_count));
        
        % dieu che BPSK
        tx = -2*(uncoded_bits-0.5);
        
        % nhieu
        N0 = 1/10^(SNR(aa)/10);
        
        % kenh fading rayleigh
        h = 1/sqrt(2)*[randn(1,length(tx)) + j*randn(1,length(tx))];
        rx = h.*tx + sqrt(N0/2)*(randn(1,length(tx))+i*randn(1,length(tx)));
        rx = rx./h;
        
        % Khoi phu dieu che
        rx2 = rx < 0;
        
        % tinh bi loi
        diff = uncoded_bits - rx2;
        T_Errors = T_Errors + sum(abs(diff));
        T_bits = T_bits + length(uncoded_bits);
    end
    
    % tinh toc do bit loi
    BER(aa) = T_Errors / T_bits;
    disp(sprintf('bit error probability = %f',BER(aa)));
end

SNRLin = 10.^(SNR/10);
theoryBer = 0.5.*(1-sqrt(SNRLin./(SNRLin+1)));

% ve ber theo tinh toan
figure(1);
semilogy(SNR,theoryBer,'-','LineWidth',2);
hold on;

% BER
figure(1);
semilogy(SNR,BER,'or','LineWidth',2);
hold on;

xlabel('SNR (dB)');
ylabel('BER');
title('So sánh SNR và BER giữa kênh AWGN và kênh Rayleigh');

%BER
figure(1);
theoryBerAWGN = 0.5*erfc(sqrt(10.^(SNR/10)));
semilogy(SNR,theoryBerAWGN,'yellowo-','LineWidth',2);
legend('Rayleigh Theoretical','Rayleigh Simulated', 'AWGN Theoretical');
axis([0 40 10^-5 0.5]);
grid on