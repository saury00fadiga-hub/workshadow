# WorkShadow

**Simulate. Decide. Learn.**

WorkShadow est une plateforme web de simulation professionnelle : choisis un métier, vis des situations réelles du terrain, prends des décisions et découvre leurs conséquences.

## Fonctionnalités

- 5 domaines, 15 métiers, 33 scénarios jouables (5 étapes, 3 choix par étape)
- Parcours par métier façon Duolingo : étapes qui se débloquent
- Défi du jour en rotation
- XP, niveaux avec titres, flamme de jours consécutifs, badges
- Classement, amis, discussion privée, défis entre amis
- Fil public : posts, likes, republications, commentaires
- Mascotte Shadow

> Les simulations de santé sont fictives et éducatives. Elles ne remplacent pas un avis médical.

## Stack

PHP 8.2 · MySQL/MariaDB · HTML/CSS · PDO — développé en local sous XAMPP.

## Installation locale

1. Copier le dossier dans `htdocs/` (XAMPP) sous le nom `workshadow`
2. Créer la base `workshadow_db` dans phpMyAdmin
3. Importer le schéma et les scénarios depuis `database/`
4. Copier `config/database.example.php` en `config/database.php` et adapter les identifiants
5. Ouvrir `http://localhost/workshadow/`

## Auteur

Ibrahim Saury Fadiga — étudiant en Bachelor IA & Data à l'ECE Paris.
Projet personnel développé en solo.
