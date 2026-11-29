
clc;
clear;
close all;

% Temps de simulation
t = 0:0.01:5;

% Perturbation de +10 degres
theta_b = 10*ones(size(t));

% Sans correcteur : le plateau suit la perturbation
theta_m = theta_b;

% Tracer la courbe
figure;
plot(t, theta_m, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Angle du plateau (degres)');
title('Reponse du plateau sans correcteur');

% Exporter les resultats en CSV
T = table(t', theta_m', ...
    'VariableNames', {'Temps_s', 'Angle_plateau_deg'});
writetable(T, 'Resultats_Code1.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code1.png');

