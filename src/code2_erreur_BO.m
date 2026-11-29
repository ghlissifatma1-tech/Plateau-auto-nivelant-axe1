
clc;
clear;
close all;

% Temps de simulation
t = 0:0.01:5;

% Perturbation de +10 degres
theta_b = 10*ones(size(t));

% Reference
theta_r = 0;

% Angle du plateau sans correcteur
theta_m = theta_b;

% Calcul de l'erreur
e = theta_r - theta_m;

% Tracer la courbe
figure;
plot(t, e, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Erreur e(t) (degres)');
title('Evolution de l''erreur sans correcteur');

% Exporter les resultats en CSV
T = table(t', e', ...
    'VariableNames', {'Temps_s', 'Erreur_deg'});
writetable(T, 'Resultats_Code2.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code2.png');
