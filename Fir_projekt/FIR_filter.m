%% ============================================================
%     1) Lae Arduino logifail (4 veergu)
% ============================================================

% Oodatav formaat failis:
% index   rawADC   filteredADC   timestamp_us

data = readtable('data.txt', 'Delimiter', '\t', 'ReadVariableNames', false);

Xindex       = data.Var1;
x            = data.Var2;       % Raw ADC
y_arduino    = data.Var3;       % Arduino FIR output (Q10 → integer)
time_us      = data.Var4;
time_ms      = time_us / 1000;


%% ============================================================
%     2) FIR koefitsiendid FLOAT kujul (MATLAB original)
% ============================================================

Cof = [
-0.0143274000082856
-0.0286941235043662
-0.00790034165353991
0.0289083196250993	
0.0349476576611334	
-0.0269737106386075	
-0.0812078690471487
-0.0122344090964950
0.194328570532450	
0.383654000842118	
0.383654000842118	
0.194328570532450	
-0.0122344090964950
-0.0812078690471487
-0.0269737106386075	
0.0349476576611334	
0.0289083196250993	
-0.00790034165353991
-0.0286941235043662	
-0.0143274000082856
];


%% ============================================================
%     3) Arvuta FIR MATLAB-is (float täpsus)
% ============================================================

Y_matlab = conv(x, Cof, 'same'); 


%% ============================================================
%     4) Arduino FIR teisendamine floatiks (Q10 → divide by 1024)
% ============================================================

y_arduino_float = double(y_arduino);


%% ============================================================
%     5) Joonista signaalid
% ============================================================

figure;
plot(time_ms, x); hold on;
plot(time_ms, Y_matlab, 'LineWidth', 2);
plot(time_ms, y_arduino_float, '--', 'LineWidth', 2);
legend("Raw ADC", "MATLAB FIR", "Arduino FIR");
xlabel("Time (ms)");
ylabel("Amplitude");
title("Raw vs MATLAB FIR vs Arduino FIR");
grid on;


%% ============================================================
%     6) Vea analüüs
% ============================================================

error_signal = Y_matlab - y_arduino_float;

RMSE = sqrt(mean(error_signal.^2));
MAXERR = max(abs(error_signal));

disp("==== FIR Comparison Errors ====");
fprintf("RMSE        = %.6f\n", RMSE);
fprintf("Max Error   = %.6f\n", MAXERR);


%% 7) Error plot

figure;
plot(time_ms, error_signal, 'r');
xlabel("Time (ms)");
ylabel("Error (MATLAB - Arduino)");
title("FIR Error Signal");
grid on;



%% ============================================================
%     8) Sageduskarakteristik kontrolliks
% ============================================================

fs = 1 / (256e-6);   % ~3906.25 Hz

figure;
freqz(Cof, 1, 2048, fs);
title("LPF FIR Frequency Response (MATLAB original filter)");
