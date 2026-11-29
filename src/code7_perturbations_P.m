
clc;
clear;
close all;

% Parametres illustratifs
Ks = 1;
tau = 0.5;
Kp = 5;

% Fonction de transfert en boucle fermee
s = tf('s');
H = (tau*s + 1)/(tau*s + 1 + Kp*Ks);

% Temps de simulation
t = 0:0.01:5;

% Perturbations successives
u = zeros(size(t));
u(t >= 1 & t < 3) = 10;
u(t >= 3) = -10;

% Simulation
theta_m = lsim(H, u, t);

% Tracer la courbe
figure;
plot(t, theta_m, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Angle residuel du plateau (degres)');
title('Etude des perturbations avec correcteur P');

legend('Angle residuel du plateau');

% Exporter les resultats en CSV
T = table(t', u', theta_m', ...
    'VariableNames', {'Temps_s', 'Perturbation_deg', 'Angle_residuel_deg'});
writetable(T, 'Resultats_Code7.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code7.png');
