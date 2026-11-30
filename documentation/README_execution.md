# Plateau Auto-Nivelant à un Axe

## 1. Présentation du projet

Ce projet consiste à concevoir et à réaliser un plateau auto-nivelant à un axe capable de maintenir une position horizontale malgré les inclinaisons de sa base.

Le système repose sur un capteur inertiel MPU6050 pour mesurer l'inclinaison et un servomoteur pour corriger la position angulaire du plateau.

L'objectif principal est d'assurer la stabilisation du plateau autour d'une consigne horizontale de 0° à l'aide d'une régulation proportionnelle (P).

## 2. Objectifs du projet

- Mesurer l'inclinaison du plateau à l'aide du capteur MPU6050.
- Maintenir le plateau autour d'une consigne de 0°.
- Mettre en œuvre une régulation proportionnelle (P).
- Étudier le comportement du système en boucle fermée.
- Comparer le fonctionnement avec et sans compensation.
- Évaluer les performances du système en termes de précision, de temps de retour à l'équilibre, d'oscillations et de sensibilité au bruit de mesure.

## 3. Matériel utilisé

- Arduino Uno.
- Capteur inertiel MPU6050.
- Servomoteur.
- Plateau mécanique.
- Alimentation électrique.
- Fils de connexion.

## 4. Logiciels et outils utilisés

- Arduino Uno : programmation et téléversement du code sur Arduino.
- MATLAB  : modélisation, simulation et analyse des résultats, selon les outils effectivement utilisés.
- VS Code : organisation et documentation des fichiers du projet.
- Overleaf : rédaction du rapport technique en LaTeX.
- Zotero : gestion des références bibliographiques.

## 5. Principe de fonctionnement

Le fonctionnement du système repose sur une boucle de régulation :

1. Le capteur MPU6050 mesure l'inclinaison du plateau.
2. L'Arduino récupère la mesure et la compare à la consigne de 0°.
3. L'erreur est calculée à partir de la différence entre la consigne et la mesure.
4. Le régulateur proportionnel (P) génère une commande en fonction de cette erreur.
5. Le servomoteur agit sur le plateau afin de corriger son inclinaison.

Cette boucle est répétée continuellement afin de maintenir le plateau en position horizontale malgré les perturbations extérieures, notamment l'inclinaison de la base.

## 6. Structure du projet

- `01_Cahier_des_charges/` : cahier des charges et schéma fonctionnel.
- `02_Bibliographie_Zotero/` : état de l'art, tableau comparatif et références bibliographiques.
- `03_Modelisation/` : modèle mathématique et paramètres du système.
- `04_Simulation_et_code/` : codes sources, modèles et tests.
- `05_Resultats_figures_csv/` : résultats expérimentaux, figures et fichiers CSV.
- `README.md` : présentation générale du projet et instructions d'exécution.

## 7. Exécution du système

1. Installer Arduino IDE.
2. Connecter l'Arduino Uno à l'ordinateur.
3. Vérifier les connexions du capteur MPU6050 et du servomoteur.
4. Ouvrir le programme Arduino.
5. Sélectionner la carte Arduino Uno et le port de communication approprié.
6. Téléverser le programme sur la carte.
7. Mettre le système sous tension et observer le comportement du plateau.
8. Vérifier la capacité du système à retrouver sa position horizontale après une perturbation.

## 8. Résultats attendus

- Stabilisation du plateau autour de la consigne de 0°.
- Correction des perturbations liées à l'inclinaison de la base.
- Réduction de l'erreur angulaire.
- Évaluation du temps de retour à l'équilibre.
- Analyse des oscillations et de la sensibilité au bruit de mesure.
- Comparaison des performances en boucle fermée et sans compensation.

## 9. Équipe

Projet réalisé dans le cadre d'un mini-projet universitaire.

## 10. Conclusion

Ce projet permet d'étudier la stabilisation d'un système mécanique à un axe à travers l'intégration d'un capteur inertiel, d'un servomoteur et d'une régulation proportionnelle.

Il permet également de mettre en pratique les notions de mesure, de commande et d'asservissement en boucle fermée, tout en évaluant les performances du système face aux perturbations extérieures.
# Phase 5 – Modèle Simulink

## 11. Construction du modèle Simulink

Un modèle graphique a été réalisé sous MATLAB/Simulink afin de représenter le système de régulation du plateau auto-nivelant à un axe en boucle fermée.

Le modèle comprend un correcteur proportionnel, un modèle de servomoteur, une perturbation extérieure et une boucle de retour négative.

## 12. Rôle des blocs Simulink

- **Step 1 :** représente la consigne de référence de 0°.
- **Sum 1 :** calcule l'erreur entre la consigne et le signal de retour.
- **Gain :** représente le correcteur proportionnel P.
- **Saturation :** limite le signal de commande entre -20° et +20°.
- **Transfer Fcn :** représente la fonction de transfert du servomoteur.
- **Step 2 :** représente une perturbation de +10° appliquée à t = 1 s.
- **Sum 2 :** ajoute la perturbation à la sortie du servomoteur.
- **Scope :** permet de visualiser la réponse du système.

## 13. Paramètres du modèle

| Paramètre | Valeur |
|---|---|
| Gain du servomoteur Ks | 1 |
| Constante de temps τ | 0,5 s |
| Gain proportionnel Kp | 1 |
| Consigne | 0° |
| Perturbation | +10° |
| Instant de perturbation | 1 s |
| Limite supérieure | +20° |
| Limite inférieure | -20° |
| Temps de simulation | 5 s |

La fonction de transfert utilisée est :

\[
G(s)=\frac{1}{0,5s+1}
\]

## 14. Vérification du modèle

Une première simulation a été réalisée avec une perturbation de +10° appliquée à t = 1 s et un gain proportionnel Kp = 1.

La réponse obtenue sur le Scope présente une augmentation de la sortie après l'application de la perturbation, suivie d'une stabilisation autour de 5°.

Cette réponse est cohérente avec le comportement théorique attendu pour les paramètres utilisés.

## 15. Fichier du modèle

Le modèle Simulink est enregistré sous le nom :

`Modele_Plateau_Axe.slx`

Il est disponible dans le dossier :

`04_Simulation_et_code/modeles/`

La figure de vérification est enregistrée dans :

`05_Resultats_figures_csv/figures/`
