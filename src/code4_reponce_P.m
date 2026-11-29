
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

% Perturbation de +10 degres
t = 0:0.01:5;
u = 10*ones(size(t));

% Reponse du systeme
theta_m = lsim(H, u, t);

% Tracer la courbe
figure;
plot(t, theta_m, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Angle residuel du plateau (degres)');
title('Reponse indicielle avec correcteur P');

% Exporter les resultats en CSV
T = table(t', theta_m', ...
    'VariableNames', {'Temps_s', 'Angle_residuel_deg'});
writetable(T, 'Resultats_Code4.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code4.png');
