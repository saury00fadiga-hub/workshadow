-- Stock de scénarios WorkShadow, lot 1 (généré le 2026-12-17)
-- À exécuter dans phpMyAdmin, onglet SQL de workshadow_db.
-- Sans danger si relancé : un scénario déjà présent (même titre) est ignoré.

-- Le tableau de bord du directeur
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 5, 'Le tableau de bord du directeur', 'Le directeur veut suivre les ventes chaque matin en un coup d''œil. Tu dois construire un tableau de bord clair et fiable.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le tableau de bord du directeur');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le tableau de bord du directeur');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le directeur te demande un tableau de bord des ventes. Par quoi commences-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui demander quels indicateurs il veut suivre et à quelle fréquence.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui demander quels indicateurs il veut suivre et à quelle fréquence.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Créer directement 20 graphiques colorés.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Créer directement 20 graphiques colorés.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui envoyer le fichier brut des ventes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui envoyer le fichier brut des ventes.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Il veut le chiffre d''affaires, le nombre de commandes et le panier moyen. Tes données contiennent des commandes annulées. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Exclure les commandes annulées du chiffre d''affaires et le préciser.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Exclure les commandes annulées du chiffre d''affaires et le préciser.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tout inclure, ça gonfle les chiffres.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tout inclure, ça gonfle les chiffres.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimer la colonne des statuts.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimer la colonne des statuts.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le panier moyen baisse alors que les commandes augmentent. Comment le montres-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un graphique avec les deux courbes et une phrase d''explication.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un graphique avec les deux courbes et une phrase d''explication.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cacher le panier moyen pour ne pas inquiéter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cacher le panier moyen pour ne pas inquiéter.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Afficher seulement le total annuel.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Afficher seulement le total annuel.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le directeur veut comparer avec l''année dernière. Les données de l''an dernier sont dans un autre fichier, avec des noms de colonnes différents. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Harmoniser les colonnes puis fusionner les deux fichiers.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Harmoniser les colonnes puis fusionner les deux fichiers.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Comparer les chiffres de tête.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Comparer les chiffres de tête.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dire que c''est impossible.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dire que c''est impossible.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Ton tableau de bord est prêt. Avant de le livrer, tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies les totaux avec une source connue et documentes les définitions.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies les totaux avec une source connue et documentes les définitions.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''envoies sans vérifier, le directeur est pressé.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''envoies sans vérifier, le directeur est pressé.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ajoutes des animations partout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ajoutes des animations partout.');

-- Clients qui disparaissent
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 5, 'Clients qui disparaissent', 'L''entreprise perd des clients chaque mois. À toi de comprendre pourquoi et de proposer un plan.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Clients qui disparaissent');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Clients qui disparaissent');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'On te demande pourquoi les clients partent. Ta première étape ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mesurer le taux de départ par mois et par type de client.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mesurer le taux de départ par mois et par type de client.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Envoyer un questionnaire à tout le monde tout de suite.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Envoyer un questionnaire à tout le monde tout de suite.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Baisser les prix pour tous.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Baisser les prix pour tous.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Tu découvres que les clients partis utilisaient peu le produit les 2 premières semaines. Qu''en conclus-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''onboarding est un moment critique à améliorer.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''onboarding est un moment critique à améliorer.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ces clients n''étaient pas sérieux.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ces clients n''étaient pas sérieux.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Il faut plus de publicité.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Il faut plus de publicité.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le service client dit que les prix sont la cause. Tes données montrent surtout un problème d''usage. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Présenter les deux hypothèses avec les chiffres à l''appui.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Présenter les deux hypothèses avec les chiffres à l''appui.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donner raison au service client sans vérifier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donner raison au service client sans vérifier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignorer le service client.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignorer le service client.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Tu proposes un test : accompagner les nouveaux clients pendant 14 jours. Comment mesures-tu le succès ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Comparer le taux de départ du groupe accompagné et d''un groupe témoin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Comparer le taux de départ du groupe accompagné et d''un groupe témoin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demander aux commerciaux leur avis.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demander aux commerciaux leur avis.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Regarder seulement le chiffre d''affaires global.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Regarder seulement le chiffre d''affaires global.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Le test réduit les départs de 30 %. Ta recommandation ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Généraliser l''accompagnement et continuer à mesurer.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Généraliser l''accompagnement et continuer à mesurer.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêter, le problème est réglé pour toujours.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêter, le problème est réglé pour toujours.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Doubler les prix puisque les clients restent.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Doubler les prix puisque les clients restent.');

-- Le fichier impossible
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 5, 'Le fichier impossible', 'Un service t''envoie un fichier Excel chaotique : dates mélangées, doublons, montants en texte. Tu dois le rendre exploitable.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le fichier impossible');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le fichier impossible');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Tu ouvres le fichier : 3 formats de dates différents. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Convertir toutes les dates dans un format unique et vérifier les erreurs.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Convertir toutes les dates dans un format unique et vérifier les erreurs.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimer la colonne des dates.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimer la colonne des dates.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisser comme ça, Excel comprendra.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisser comme ça, Excel comprendra.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Les montants contiennent des espaces et des symboles €. Ton analyse plante. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Nettoies les montants pour les transformer en nombres.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Nettoies les montants pour les transformer en nombres.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Recopies les montants à la main.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Recopies les montants à la main.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrondis tout à zéro.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrondis tout à zéro.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Tu trouves 200 lignes en double exact. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifier qu''elles sont vraiment identiques puis n''en garder qu''une.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifier qu''elles sont vraiment identiques puis n''en garder qu''une.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tout garder, plus de lignes = plus de ventes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tout garder, plus de lignes = plus de ventes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimer le fichier entier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimer le fichier entier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Certaines villes sont écrites « Paris », « PARIS » et « paris ». Pour regrouper par ville, tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Uniformises l''écriture avant de regrouper.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Uniformises l''écriture avant de regrouper.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Crées trois groupes différents.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Crées trois groupes différents.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores la ville.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores la ville.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Le fichier est propre. Pour éviter de refaire ce travail chaque mois, tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Écris un script de nettoyage réutilisable et documenté.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Écris un script de nettoyage réutilisable et documenté.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Gardes ta méthode dans ta tête.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Gardes ta méthode dans ta tête.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demandes au service de ne plus rien envoyer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demandes au service de ne plus rien envoyer.');

-- Prévoir les ventes de Noël
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 5, 'Prévoir les ventes de Noël', 'La direction veut prévoir les ventes de décembre pour préparer les stocks. Tu dois produire une prévision crédible.', 'Avancé'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Prévoir les ventes de Noël');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Prévoir les ventes de Noël');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Pour prévoir décembre, quelles données utilises-tu d''abord ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les ventes des années précédentes, mois par mois, pour voir la saisonnalité.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les ventes des années précédentes, mois par mois, pour voir la saisonnalité.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Uniquement les ventes du mois dernier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Uniquement les ventes du mois dernier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les ventes d''une autre entreprise.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les ventes d''une autre entreprise.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Tu remarques un pic chaque décembre et un creux en août. C''est…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un effet de saisonnalité à intégrer dans la prévision.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un effet de saisonnalité à intégrer dans la prévision.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une erreur de données.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une erreur de données.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un hasard sans importance.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un hasard sans importance.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Ton modèle prévoit +40 % en décembre, mais une grève des transports est annoncée. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Présenter la prévision avec un scénario prudent et expliquer l''incertitude.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Présenter la prévision avec un scénario prudent et expliquer l''incertitude.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donner un chiffre unique et certain.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donner un chiffre unique et certain.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Annuler la prévision.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Annuler la prévision.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'La direction veut un seul chiffre pour commander les stocks. Tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une fourchette avec un scénario central et les risques de rupture/surstock.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une fourchette avec un scénario central et les risques de rupture/surstock.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le chiffre le plus haut, au cas où.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le chiffre le plus haut, au cas où.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le chiffre de l''année dernière copié-collé.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le chiffre de l''année dernière copié-collé.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après Noël, les ventes réelles sont 10 % sous ta prévision centrale. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Analyses l''écart pour améliorer le modèle l''an prochain.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Analyses l''écart pour améliorer le modèle l''an prochain.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Caches le résultat.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Caches le résultat.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Blâmes l''équipe commerciale.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Blâmes l''équipe commerciale.');

-- Le site qui rame
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 4, 'Le site qui rame', 'Les visiteurs quittent le site car les pages mettent 8 secondes à charger. Tu dois diagnostiquer et corriger.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le site qui rame');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le site qui rame');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le site est lent. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mesurer où le temps part : images, serveur, scripts.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mesurer où le temps part : images, serveur, scripts.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refaire tout le site.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refaire tout le site.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ajouter un message « patience… ».', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ajouter un message « patience… ».');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Les images de la page d''accueil pèsent 12 Mo. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les compresser et les redimensionner à la taille affichée.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les compresser et les redimensionner à la taille affichée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les supprimer toutes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les supprimer toutes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les agrandir pour la qualité.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les agrandir pour la qualité.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un script de publicité bloque l''affichage. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le charges en différé pour ne pas bloquer la page.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le charges en différé pour ne pas bloquer la page.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisses comme ça, c''est la pub qui paie.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisses comme ça, c''est la pub qui paie.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimes tout le JavaScript du site.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimes tout le JavaScript du site.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Après tes corrections, la page charge en 2 secondes. Comment le prouves-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mesurer avant/après avec un outil et tester sur mobile.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mesurer avant/après avec un outil et tester sur mobile.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dire « ça a l''air plus rapide ».', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dire « ça a l''air plus rapide ».');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demander à ton cousin.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demander à ton cousin.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour éviter que ça recommence, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une limite de poids pour les images et un suivi régulier des performances.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une limite de poids pour les images et un suivi régulier des performances.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, c''est réglé.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, c''est réglé.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un site plus lent pour les autres pages.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un site plus lent pour les autres pages.');

-- Bug en production un vendredi soir
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 4, 'Bug en production un vendredi soir', 'À 18 h un vendredi, les clients ne peuvent plus payer. C''est toi le développeur de garde.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Bug en production un vendredi soir');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Bug en production un vendredi soir');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Les paiements échouent. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifier les journaux d''erreur et l''état du prestataire de paiement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifier les journaux d''erreur et l''état du prestataire de paiement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Redémarrer le serveur au hasard.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Redémarrer le serveur au hasard.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attendre lundi.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attendre lundi.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'L''erreur vient d''une mise à jour déployée à 17 h. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Revenir à la version précédente qui fonctionnait.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Revenir à la version précédente qui fonctionnait.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Coder un correctif en urgence sans tester.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Coder un correctif en urgence sans tester.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Désactiver les paiements définitivement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Désactiver les paiements définitivement.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le retour arrière fonctionne, les paiements repartent. Ensuite, tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Préviens l''équipe et les clients, puis documentes l''incident.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Préviens l''équipe et les clients, puis documentes l''incident.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne dis rien à personne.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne dis rien à personne.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Effaces les journaux.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Effaces les journaux.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Lundi, on cherche la cause. Le bug venait d''une clé API expirée. Tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une alerte avant expiration et un test automatique des paiements.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une alerte avant expiration et un test automatique des paiements.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'De ne plus jamais mettre à jour.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'De ne plus jamais mettre à jour.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'De changer de prestataire sans analyser.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'De changer de prestataire sans analyser.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour les prochains déploiements du vendredi, la règle devient…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Pas de gros déploiement le vendredi soir sans filet de sécurité.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Pas de gros déploiement le vendredi soir sans filet de sécurité.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Déployer plus souvent le vendredi.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Déployer plus souvent le vendredi.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne plus déployer du tout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne plus déployer du tout.');

-- L'e-mail piégé
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 6, 'L''e-mail piégé', 'Plusieurs employés ont reçu un e-mail suspect demandant de se connecter en urgence. Tu es l''expert cybersécurité.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'L''e-mail piégé');
SET @sid = (SELECT id FROM scenarios WHERE title = 'L''e-mail piégé');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Un employé te signale un e-mail bizarre. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui dire de ne pas cliquer et analyser l''e-mail.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui dire de ne pas cliquer et analyser l''e-mail.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cliquer toi-même pour voir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cliquer toi-même pour voir.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''ignorer, c''est sûrement rien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''ignorer, c''est sûrement rien.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'L''adresse de l''expéditeur ressemble à celle du directeur, avec une lettre en plus. C''est…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une tentative de phishing ciblée.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une tentative de phishing ciblée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le directeur qui a changé d''adresse.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le directeur qui a changé d''adresse.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un bug de la messagerie.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un bug de la messagerie.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Deux employés ont déjà cliqué et entré leur mot de passe. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fais changer leurs mots de passe immédiatement et vérifies leurs comptes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fais changer leurs mots de passe immédiatement et vérifies leurs comptes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attends de voir s''il se passe quelque chose.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attends de voir s''il se passe quelque chose.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les réprimandes et c''est tout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les réprimandes et c''est tout.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Pour protéger toute l''entreprise, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''authentification à deux facteurs et une formation anti-phishing.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''authentification à deux facteurs et une formation anti-phishing.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''interdiction des e-mails.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''interdiction des e-mails.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un mot de passe commun pour tous.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un mot de passe commun pour tous.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Tu veux vérifier que la formation fonctionne. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lances une simulation de phishing et mesures les clics.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lances une simulation de phishing et mesures les clics.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demandes aux employés s''ils ont compris.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demandes aux employés s''ils ont compris.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne vérifies jamais.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne vérifies jamais.');

-- Le serveur attaqué
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 6, 'Le serveur attaqué', 'À 3 h du matin, une alerte : le serveur subit des milliers de tentatives de connexion. À toi de réagir.', 'Avancé'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le serveur attaqué');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le serveur attaqué');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'L''alerte tombe : 10 000 tentatives de connexion en 10 minutes. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Bloquer l''adresse source et vérifier si un compte a été compromis.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Bloquer l''adresse source et vérifier si un compte a été compromis.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Éteindre le serveur pour la journée.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Éteindre le serveur pour la journée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attendre le matin.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attendre le matin.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Un compte administrateur a été connecté depuis un pays étranger. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Coupes la session, changes le mot de passe et analyses ses actions.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Coupes la session, changes le mot de passe et analyses ses actions.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisses faire, c''est peut-être un voyage.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisses faire, c''est peut-être un voyage.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimes le compte sans analyser.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimes le compte sans analyser.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'L''attaquant a téléchargé un fichier clients. Quelles obligations ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Documenter, alerter la direction et préparer la notification RGPD sous 72 h.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Documenter, alerter la direction et préparer la notification RGPD sous 72 h.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne rien dire pour éviter la panique.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne rien dire pour éviter la panique.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Payer l''attaquant pour récupérer le fichier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Payer l''attaquant pour récupérer le fichier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Pour empêcher la récidive, tu renforces…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mots de passe forts, double facteur, limitation des tentatives et alertes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mots de passe forts, double facteur, limitation des tentatives et alertes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La taille du logo sur la page de connexion.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La taille du logo sur la page de connexion.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le nombre de comptes administrateurs partagés.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le nombre de comptes administrateurs partagés.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après l''incident, tu rédiges…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un rapport clair : chronologie, impact, corrections et leçons.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un rapport clair : chronologie, impact, corrections et leçons.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un message vague « tout va bien ».', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un message vague « tout va bien ».');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, on passe à autre chose.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, on passe à autre chose.');

-- Lancer un nouveau produit
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 7, 'Lancer un nouveau produit', 'Ton entreprise lance une boisson énergisante pour étudiants. Budget limité, objectif : 10 000 ventes le premier mois.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Lancer un nouveau produit');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Lancer un nouveau produit');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Par quoi commences-tu la campagne ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Définir précisément la cible : quels étudiants, où, avec quel message.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Définir précisément la cible : quels étudiants, où, avec quel message.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acheter de la publicité partout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acheter de la publicité partout.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Copier la campagne d''un concurrent.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Copier la campagne d''un concurrent.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Tu hésites entre TikTok et affichage dans les facs. Comment trancher ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tester les deux en petit budget et comparer le coût par vente.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tester les deux en petit budget et comparer le coût par vente.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Choisir au feeling.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Choisir au feeling.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Faire les deux en gros budget.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Faire les deux en gros budget.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Une vidéo devient virale mais les ventes ne suivent pas. Le problème est peut-être…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le lien d''achat ou le prix : vérifier le parcours jusqu''au paiement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le lien d''achat ou le prix : vérifier le parcours jusqu''au paiement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La vidéo n''est pas assez drôle.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La vidéo n''est pas assez drôle.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Il faut encore plus de vues.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Il faut encore plus de vues.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Les ventes démarrent dans 3 villes seulement. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Concentres le budget là où ça marche et comprends pourquoi.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Concentres le budget là où ça marche et comprends pourquoi.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêtes tout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêtes tout.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Augmentes le budget partout pareil.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Augmentes le budget partout pareil.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Fin du mois : 8 000 ventes. Ton bilan à la direction ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Résultats, coût par client, ce qui a marché et le plan du mois suivant.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Résultats, coût par client, ce qui a marché et le plan du mois suivant.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, '« C''était presque l''objectif » sans chiffres.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = '« C''était presque l''objectif » sans chiffres.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Blâmer l''équipe produit.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Blâmer l''équipe produit.');

-- La marque que personne ne connaît
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 7, 'La marque que personne ne connaît', 'Une petite marque de vêtements veut se faire connaître sans budget télé. Tu dois construire sa notoriété.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'La marque que personne ne connaît');
SET @sid = (SELECT id FROM scenarios WHERE title = 'La marque que personne ne connaît');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Premier chantier pour la notoriété ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un positionnement clair : pour qui, quelle différence, quel ton.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un positionnement clair : pour qui, quelle différence, quel ton.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un logo plus gros.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un logo plus gros.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Poster au hasard tous les jours.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Poster au hasard tous les jours.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Tu proposes de travailler avec des micro-influenceurs. Pourquoi eux ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Communautés engagées et coût adapté au budget.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Communautés engagées et coût adapté au budget.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ils sont célèbres partout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ils sont célèbres partout.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ils acceptent sans rien demander.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ils acceptent sans rien demander.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un influenceur veut être payé mais refuse d''indiquer « partenariat rémunéré ». Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses : la mention est obligatoire et protège la marque.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses : la mention est obligatoire et protège la marque.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acceptes, personne ne vérifiera.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acceptes, personne ne vérifiera.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Paies en produits pour contourner.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Paies en produits pour contourner.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Les abonnés augmentent mais pas les ventes. Tu ajustes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le contenu : montrer le produit porté, avis clients, offres de bienvenue.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le contenu : montrer le produit porté, avis clients, offres de bienvenue.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Poster encore plus de memes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Poster encore plus de memes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acheter des abonnés.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acheter des abonnés.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Comment prouves-tu que la notoriété progresse ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Recherches de la marque, trafic direct et ventes suivies dans le temps.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Recherches de la marque, trafic direct et ventes suivies dans le temps.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le nombre de likes d''un post.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le nombre de likes d''un post.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ton impression personnelle.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ton impression personnelle.');

-- Le projet qui dérape
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 8, 'Le projet qui dérape', 'Tu pilotes la refonte d''une application. À mi-parcours, le retard s''accumule et le budget fond.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le projet qui dérape');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le projet qui dérape');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le projet a 3 semaines de retard. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Identifier ce qui bloque vraiment : périmètre, ressources ou décisions.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Identifier ce qui bloque vraiment : périmètre, ressources ou décisions.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demander à tout le monde de travailler plus vite.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demander à tout le monde de travailler plus vite.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cacher le retard au client.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cacher le retard au client.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le client ajoute des demandes chaque semaine. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Formalises chaque ajout avec son impact sur le délai et le budget.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Formalises chaque ajout avec son impact sur le délai et le budget.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acceptes tout sans rien dire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acceptes tout sans rien dire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses tout en bloc.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses tout en bloc.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Deux développeurs sont surchargés, un autre est libre. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rééquilibres les tâches selon les compétences.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rééquilibres les tâches selon les compétences.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisses faire, ça s''arrangera.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisses faire, ça s''arrangera.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Recrutes sans budget.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Recrutes sans budget.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Il faut choisir : livrer à temps avec moins de fonctions, ou en retard avec tout. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Présentes les options au client avec les conséquences de chacune.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Présentes les options au client avec les conséquences de chacune.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Décides seul sans prévenir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Décides seul sans prévenir.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promets les deux.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promets les deux.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Le projet est livré. Pour le prochain, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un suivi hebdomadaire des risques et un périmètre écrit et validé.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un suivi hebdomadaire des risques et un périmètre écrit et validé.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, chaque projet est différent.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, chaque projet est différent.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Des réunions de 3 heures par jour.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Des réunions de 3 heures par jour.');

-- Déménager les bureaux
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 8, 'Déménager les bureaux', 'L''entreprise déménage dans 2 mois : 80 personnes, serveurs, mobilier. Tu pilotes l''opération.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Déménager les bureaux');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Déménager les bureaux');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Par quoi commences-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un planning à rebours avec les étapes critiques et les responsables.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un planning à rebours avec les étapes critiques et les responsables.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Commander des cartons.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Commander des cartons.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Annoncer la date sans plan.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Annoncer la date sans plan.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le fournisseur internet annonce 6 semaines de délai pour la fibre. C''est…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un risque critique : commander tout de suite et prévoir un plan B.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un risque critique : commander tout de suite et prévoir un plan B.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un détail, on verra sur place.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un détail, on verra sur place.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une raison d''annuler le déménagement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une raison d''annuler le déménagement.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Les employés s''inquiètent du trajet plus long. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Communiques tôt, écoutes et proposes des aménagements (télétravail, horaires).', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Communiques tôt, écoutes et proposes des aménagements (télétravail, horaires).');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores, ils s''habitueront.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores, ils s''habitueront.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promets ce que tu ne peux pas tenir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promets ce que tu ne peux pas tenir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le week-end du déménagement, un serveur ne redémarre pas. Ton plan B ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Restaurer la sauvegarde sur le serveur de secours prévu.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Restaurer la sauvegarde sur le serveur de secours prévu.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attendre lundi en espérant.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attendre lundi en espérant.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tout racheter en urgence.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tout racheter en urgence.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Lundi, tout fonctionne. Tu clôtures par…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un bilan : budget, délais, problèmes et améliorations pour la prochaine fois.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un bilan : budget, délais, problèmes et améliorations pour la prochaine fois.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une fête et aucun document.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une fête et aucun document.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Jeter tous les plans.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Jeter tous les plans.');

-- Le client qui dit non
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 9, 'Le client qui dit non', 'Tu vends des logiciels aux PME. Un prospect intéressé bloque sur le prix. À toi de convaincre sans brader.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le client qui dit non');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le client qui dit non');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le prospect dit « c''est trop cher ». Ta réponse ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Demander par rapport à quoi et ce que le problème lui coûte aujourd''hui.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Demander par rapport à quoi et ce que le problème lui coûte aujourd''hui.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Baisser le prix immédiatement de 30 %.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Baisser le prix immédiatement de 30 %.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dire que les concurrents sont pires.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dire que les concurrents sont pires.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Il utilise un outil gratuit qui lui fait perdre 5 h par semaine. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Chiffres le coût de ces heures perdues face au prix du logiciel.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Chiffres le coût de ces heures perdues face au prix du logiciel.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Critiques l''outil gratuit.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Critiques l''outil gratuit.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Proposes de travailler gratuitement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Proposes de travailler gratuitement.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Il demande une remise exceptionnelle. Tu peux…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Échanger : remise contre engagement plus long ou paiement annuel.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Échanger : remise contre engagement plus long ou paiement annuel.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donner la remise sans contrepartie.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donner la remise sans contrepartie.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuser sèchement et partir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuser sèchement et partir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Il veut « réfléchir ». Pour avancer, tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un essai limité dans le temps avec un objectif mesurable et une date de bilan.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un essai limité dans le temps avec un objectif mesurable et une date de bilan.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attendre qu''il revienne tout seul.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attendre qu''il revienne tout seul.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''appeler tous les jours.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''appeler tous les jours.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Il signe. La suite pour en faire un client fidèle ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un suivi d''onboarding et un point à 30 jours sur les résultats.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un suivi d''onboarding et un point à 30 jours sur les résultats.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Disparaître jusqu''au renouvellement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Disparaître jusqu''au renouvellement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui vendre autre chose dès le lendemain.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui vendre autre chose dès le lendemain.');

-- Prospecter un nouveau secteur
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 9, 'Prospecter un nouveau secteur', 'Ton entreprise veut vendre aux restaurants, un secteur nouveau pour elle. Tu dois ouvrir ce marché.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Prospecter un nouveau secteur');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Prospecter un nouveau secteur');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Par où commences-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Étudier le secteur : problèmes, décideurs, moments pour les joindre.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Étudier le secteur : problèmes, décideurs, moments pour les joindre.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Envoyer le même e-mail qu''aux autres secteurs.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Envoyer le même e-mail qu''aux autres secteurs.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Appeler au hasard dans l''annuaire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Appeler au hasard dans l''annuaire.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Les restaurateurs sont injoignables le midi et le soir. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Visites entre les services, avec un message court et concret.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Visites entre les services, avec un message court et concret.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Insistes pendant le service.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Insistes pendant le service.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Abandonnes le secteur.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Abandonnes le secteur.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un premier restaurant accepte un essai. Ton objectif ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un résultat mesurable et un témoignage utilisable pour les suivants.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un résultat mesurable et un témoignage utilisable pour les suivants.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui vendre tout le catalogue.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui vendre tout le catalogue.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne plus le contacter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne plus le contacter.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un concurrent est déjà bien installé avec des prix bas. Ton angle ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Te différencier sur le service et le résultat, pas seulement le prix.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Te différencier sur le service et le résultat, pas seulement le prix.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Être encore moins cher à perte.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Être encore moins cher à perte.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dire du mal du concurrent.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dire du mal du concurrent.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après 3 mois : 12 clients restaurants. Tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Industrialiser ce qui marche : offre packagée et prospection ciblée.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Industrialiser ce qui marche : offre packagée et prospection ciblée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Changer de secteur.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Changer de secteur.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêter la prospection.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêter la prospection.');
