% === PARAMETER FISIK ASV (DUMMY) ===
% Ini supaya Simulink tau seberapa berat kapalmu
m = 15;        % Massa kapal (kg)
L = 1.2;       % Panjang kapal (meter)
B = 0.4;       % Lebar kapal (meter)

% Menghitung Inersia (momen kelembaman saat belok)
Iz = (1/12) * m * (L^2 + B^2); 
I_add = 0.1 * Iz; % Added mass (efek air terseret)
J = Iz + I_add;   % Total Inersia

% Parameter Hidrodinamika (Gesekan air)
D = 2.5;       % Damping (semakin besar, makin cepat kapal berhenti muter)
K_gain = 0.5;  % Sensitivitas gaya dorong terhadap putaran

% === PARAMETER MODEL NOMOTO (Untuk Transfer Function) ===
T_nomoto = J / D;  % Konstanta waktu (seberapa telat kapal ngerespon)
K_nomoto = K_gain / D; 

% === PARAMETER NAVIGASI ===
v_kapal = 2;   % Kecepatan maju konstan kapal (meter/detik)