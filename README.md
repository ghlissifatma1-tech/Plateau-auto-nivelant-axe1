# Plateau auto-nivelant à un axe

## Présentation du projet

Ce projet consiste à concevoir et simuler un plateau auto-nivelant à un axe.
Le système permet de maintenir le plateau en position horizontale malgré les perturbations.

## Objectifs

- Mesurer l'inclinaison du plateau.
- Corriger automatiquement son orientation.
- Étudier le comportement du système avec et sans correcteur P.
- Analyser les performances de la simulation.

- ## Outils et composants

- Arduino Uno
- Capteur MPU6050
- Servomoteur
- MATLAB
- Simulink

- ## Organisation du repository

- src : codes MATLAB.
- modeles : modèle Simulink.
- tests : paramètres et tests de simulation.
- resultats : courbes et figures obtenues.
- documentation : documentation et références bibliographiques.

- ## Simulation

Les simulations permettent de comparer le système sans correcteur et avec un correcteur proportionnel P, ainsi que d'étudier l'effet des perturbations.

## Auteurs

Projet réalisé dans le cadre de la formation en Génie Informatique et Industriel à l'ENET'COM.
