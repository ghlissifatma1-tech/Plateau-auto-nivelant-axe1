
clc;
clear;
close all;

% Temps de simulation
t = 0:0.01:5;

% Perturbations successives
theta_b = zeros(size(t));

theta_b(t >= 1 & t < 3) = 10;
theta_b(t >= 3) = -10;

% Sans correcteur
theta_m = theta_b;

% Tracer les perturbations
figure;
plot(t, theta_m, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Angle du plateau (degres)');
title('Etude des perturbations en boucle ouverte');

legend('Angle du plateau sans correcteur');

% Exporter les resultats en CSV
T = table(t', theta_m', ...
    'VariableNames', {'Temps_s', 'Angle_plateau_deg'});
writetable(T, 'Resultats_Code3.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code3.png');
