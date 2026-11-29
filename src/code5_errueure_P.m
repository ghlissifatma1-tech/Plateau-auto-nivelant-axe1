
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

% Angle residuel du plateau
theta_m = lsim(H, u, t);

% Calcul de l'erreur
e = -theta_m;

% Tracer la courbe
figure;
plot(t, e, 'LineWidth', 2);

grid on;
xlabel('Temps (s)');
ylabel('Erreur e(t) (degres)');
title('Evolution de l''erreur avec correcteur P');

% Exporter les resultats en CSV
T = table(t', e', ...
    'VariableNames', {'Temps_s', 'Erreur_deg'});
writetable(T, 'Resultats_Code5.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code5.png');
