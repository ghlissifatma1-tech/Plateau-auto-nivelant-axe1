
clc;
clear;
close all;

% Parametres illustratifs
Ks = 1;
tau = 0.5;

% Differentes valeurs de Kp
Kp_values = [1 2 5];

% Fonction de transfert
s = tf('s');

% Temps de simulation
t = 0:0.01:5;

% Perturbation de +10 degres
u = 10*ones(size(t));

% Tracer les courbes
figure;
hold on;

for i = 1:length(Kp_values)

    Kp = Kp_values(i);

    % Fonction de transfert en boucle fermee
    H = (tau*s + 1)/(tau*s + 1 + Kp*Ks);

    % Simulation
    theta_m = lsim(H, u, t);

    % Stocker les resultats
    if Kp == 1
        theta_m_Kp1 = theta_m;
    elseif Kp == 2
        theta_m_Kp2 = theta_m;
    elseif Kp == 5
        theta_m_Kp5 = theta_m;
    end

    % Tracer la courbe
    plot(t, theta_m, 'LineWidth', 2);

end

grid on;
xlabel('Temps (s)');
ylabel('Angle residuel du plateau (degres)');
title('Influence du gain proportionnel Kp');

legend('Kp = 1', 'Kp = 2', 'Kp = 5');
hold off;

% Exporter les resultats en CSV
T = table(t', theta_m_Kp1', theta_m_Kp2', theta_m_Kp5', ...
    'VariableNames', {'Temps_s', 'Kp_1', 'Kp_2', 'Kp_5'});
writetable(T, 'Resultats_Code6.csv');

% Enregistrer la courbe en image PNG
saveas(gcf, 'Courbe_Code6.png');
