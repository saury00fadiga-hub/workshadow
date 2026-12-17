-- Stock de scénarios WorkShadow, lot 2 (Santé, Ingénierie, Droit) - 2026-12-17
-- À importer dans phpMyAdmin (workshadow_db). Sans danger si relancé.

-- Consultation fictive : fatigue persistante
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 1, 'Consultation fictive : fatigue persistante', 'Simulation éducative : un patient fictif se plaint de fatigue depuis des semaines. Tu dois mener la consultation avec méthode.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Consultation fictive : fatigue persistante');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Consultation fictive : fatigue persistante');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le patient décrit une fatigue depuis 3 semaines. Ta première étape ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''interroger : sommeil, appétit, médicaments, antécédents.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''interroger : sommeil, appétit, médicaments, antécédents.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Prescrire immédiatement des vitamines.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Prescrire immédiatement des vitamines.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui dire que c''est le stress sans l''examiner.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui dire que c''est le stress sans l''examiner.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Il dort mal et a perdu 4 kg. Que fais-tu ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Examiner, prendre les constantes et envisager un bilan sanguin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Examiner, prendre les constantes et envisager un bilan sanguin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignorer la perte de poids.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignorer la perte de poids.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui conseiller seulement du repos.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui conseiller seulement du repos.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le bilan montre une anémie. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cherches la cause avant de traiter et expliques au patient.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cherches la cause avant de traiter et expliques au patient.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes du fer sans chercher la cause.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes du fer sans chercher la cause.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne dis rien au patient.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne dis rien au patient.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le patient s''inquiète et cherche ses symptômes sur internet. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Écoutes, rassures avec des faits et donnes un plan de suivi.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Écoutes, rassures avec des faits et donnes un plan de suivi.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Te moques de ses recherches.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Te moques de ses recherches.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui interdis internet.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui interdis internet.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Tu clôtures la consultation en…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Résumant, donnant les signes d''alerte et un rendez-vous de contrôle.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Résumant, donnant les signes d''alerte et un rendez-vous de contrôle.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le laissant partir sans explication.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le laissant partir sans explication.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promettant une guérison certaine.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promettant une guérison certaine.');

-- Journée de cabinet chargée
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 1, 'Journée de cabinet chargée', 'Simulation éducative : salle d''attente pleine, un patient en retard, un autre inquiet. Gère tes priorités.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Journée de cabinet chargée');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Journée de cabinet chargée');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Un patient arrive avec une douleur thoracique fictive. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le prends en priorité et évalues l''urgence immédiatement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le prends en priorité et évalues l''urgence immédiatement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le fais attendre son tour.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le fais attendre son tour.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui donnes un rendez-vous demain.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui donnes un rendez-vous demain.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'La salle d''attente déborde. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Informes les patients du retard et réorganises selon l''urgence.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Informes les patients du retard et réorganises selon l''urgence.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne dis rien et accélères toutes les consultations.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne dis rien et accélères toutes les consultations.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Annules la journée.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Annules la journée.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un patient demande un arrêt sans motif médical. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques les règles et cherches le vrai problème derrière la demande.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques les règles et cherches le vrai problème derrière la demande.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes sans discuter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes sans discuter.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le renvoies sèchement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le renvoies sèchement.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Tu dois annoncer un résultat préoccupant fictif. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Prends le temps, expliques clairement et proposes les prochaines étapes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Prends le temps, expliques clairement et proposes les prochaines étapes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''annonces par message sans explication.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''annonces par message sans explication.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Caches le résultat.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Caches le résultat.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Fin de journée : dossiers en retard. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Termines les dossiers importants et notes ce qui reste pour demain.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Termines les dossiers importants et notes ce qui reste pour demain.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Pars en laissant tout en plan.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Pars en laissant tout en plan.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Effaces les notes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Effaces les notes.');

-- Premier jour dans le service
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 2, 'Premier jour dans le service', 'Simulation éducative : tu débutes comme infirmier fictif. Prise de poste, patients, équipe.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Premier jour dans le service');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Premier jour dans le service');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Tu arrives dans le service. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Te présenter à l''équipe et prendre les transmissions.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Te présenter à l''équipe et prendre les transmissions.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Commencer les soins sans informations.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Commencer les soins sans informations.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rester dans le couloir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rester dans le couloir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Avant un soin, tu vérifies…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''identité du patient, la prescription et l''hygiène des mains.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''identité du patient, la prescription et l''hygiène des mains.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, tu connais déjà.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, tu connais déjà.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Seulement l''heure.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Seulement l''heure.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un patient fictif dit avoir mal. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Évalues la douleur, vérifies la prescription et transmets au médecin si besoin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Évalues la douleur, vérifies la prescription et transmets au médecin si besoin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui donnes un médicament d''un autre patient.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui donnes un médicament d''un autre patient.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui dis d''attendre sans évaluer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui dis d''attendre sans évaluer.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Tu remarques une erreur dans un dossier. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La signales et la corriges selon la procédure.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La signales et la corriges selon la procédure.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La caches.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La caches.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Accuses un collègue.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Accuses un collègue.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Fin de poste, tu transmets…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les informations importantes de chaque patient à l''équipe suivante.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les informations importantes de chaque patient à l''équipe suivante.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, ils verront bien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, ils verront bien.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Seulement les bonnes nouvelles.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Seulement les bonnes nouvelles.');

-- Nuit agitée à l'hôpital
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 2, 'Nuit agitée à l''hôpital', 'Simulation éducative : garde de nuit fictive, un patient agité, une famille inquiète.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Nuit agitée à l''hôpital');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Nuit agitée à l''hôpital');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Un patient fictif sonne sans arrêt. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vas le voir, cherches la cause : douleur, angoisse, besoin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vas le voir, cherches la cause : douleur, angoisse, besoin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Débranches la sonnette.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Débranches la sonnette.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui dis de dormir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui dis de dormir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Sa tension fictive est très élevée. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Recontrôles, évalues les symptômes et alertes le médecin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Recontrôles, évalues les symptômes et alertes le médecin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attends le matin sans rien noter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attends le matin sans rien noter.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui donnes le traitement d''un autre.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui donnes le traitement d''un autre.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'La famille appelle, très inquiète. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes des informations adaptées et rassures sans promettre l''impossible.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes des informations adaptées et rassures sans promettre l''impossible.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Raccroches.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Raccroches.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes des détails confidentiels à n''importe qui.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes des détails confidentiels à n''importe qui.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un collègue te demande de signer un soin non fait. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses : on ne trace que ce qui est réellement fait.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses : on ne trace que ce qui est réellement fait.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes pour lui rendre service.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes pour lui rendre service.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes et tu le feras demain.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes et tu le feras demain.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Au matin, tu transmets la nuit en…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Résumant les événements, constantes et points de vigilance.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Résumant les événements, constantes et points de vigilance.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Disant « nuit calme » alors qu''elle ne l''était pas.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Disant « nuit calme » alors qu''elle ne l''était pas.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Partant sans transmettre.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Partant sans transmettre.');

-- Au comptoir de la pharmacie
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 3, 'Au comptoir de la pharmacie', 'Simulation éducative : clients fictifs, ordonnances, conseils. Le bon usage avant tout.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Au comptoir de la pharmacie');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Au comptoir de la pharmacie');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Un client fictif demande un médicament sans ordonnance pour un rhume. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''interroges sur ses symptômes, traitements et allergies avant de conseiller.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''interroges sur ses symptômes, traitements et allergies avant de conseiller.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui donnes le produit le plus cher.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui donnes le produit le plus cher.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui donnes un antibiotique sans ordonnance.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui donnes un antibiotique sans ordonnance.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Une ordonnance fictive semble contenir une dose inhabituelle. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies et appelles le prescripteur avant de délivrer.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies et appelles le prescripteur avant de délivrer.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Délivres sans vérifier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Délivres sans vérifier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Changes la dose toi-même.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Changes la dose toi-même.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un client prend déjà un traitement incompatible. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques l''interaction et proposes une alternative sûre ou un avis médical.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques l''interaction et proposes une alternative sûre ou un avis médical.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vends quand même.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vends quand même.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores son traitement actuel.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores son traitement actuel.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Une maman demande la dose pour son enfant fictif. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies l''âge, le poids et expliques la posologie clairement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies l''âge, le poids et expliques la posologie clairement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes la dose adulte réduite au hasard.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes la dose adulte réduite au hasard.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis « comme sur la boîte » sans vérifier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis « comme sur la boîte » sans vérifier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Un client veut arrêter son traitement chronique fictif. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques les risques et l''encourages à en parler à son médecin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques les risques et l''encourages à en parler à son médecin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Valides l''arrêt immédiat.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Valides l''arrêt immédiat.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui vends un produit miracle.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui vends un produit miracle.');

-- Gestion du stock et alertes
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 3, 'Gestion du stock et alertes', 'Simulation éducative : ruptures, dates de péremption et rappel de lot fictif.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Gestion du stock et alertes');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Gestion du stock et alertes');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Un médicament essentiel est en rupture. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cherches une alternative équivalente et informes les patients concernés.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cherches une alternative équivalente et informes les patients concernés.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis « revenez plus tard » sans solution.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis « revenez plus tard » sans solution.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes un produit différent sans vérifier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes un produit différent sans vérifier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Tu trouves des boîtes périmées en rayon. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les retires immédiatement et vérifies tout le rayon.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les retires immédiatement et vérifies tout le rayon.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les laisses, ça se vendra.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les laisses, ça se vendra.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Changes les étiquettes de date.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Changes les étiquettes de date.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Alerte : un lot fictif est rappelé. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Isoles le lot, vérifies les ventes et contactes les patients concernés.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Isoles le lot, vérifies les ventes et contactes les patients concernés.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attends que quelqu''un se plaigne.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attends que quelqu''un se plaigne.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vends le reste en promotion.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vends le reste en promotion.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le stock de vaccins fictifs a subi une coupure de froid. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mets en quarantaine et demandes l''avis du fabricant avant tout usage.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mets en quarantaine et demandes l''avis du fabricant avant tout usage.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les utilises quand même.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les utilises quand même.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les jettes sans rien noter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les jettes sans rien noter.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour éviter les ruptures, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un suivi des stocks avec seuils d''alerte et commandes anticipées.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un suivi des stocks avec seuils d''alerte et commandes anticipées.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Des commandes au hasard.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Des commandes au hasard.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, la rupture crée l''envie.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, la rupture crée l''envie.');

-- Le pont à construire
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 10, 'Le pont à construire', 'Tu es ingénieur civil fictif : un pont pour désenclaver un village, budget serré, délais courts.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Le pont à construire');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Le pont à construire');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Avant de dessiner le pont, tu étudies…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le terrain, la rivière, les charges et les usages du village.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le terrain, la rivière, les charges et les usages du village.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La couleur de la peinture.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La couleur de la peinture.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le pont d''une autre ville à copier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le pont d''une autre ville à copier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le sol est plus mou que prévu. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Adaptes les fondations après étude géotechnique.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Adaptes les fondations après étude géotechnique.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Continues comme prévu.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Continues comme prévu.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ajoutes du béton au hasard.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ajoutes du béton au hasard.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le budget dépasse de 20 %. Tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Des variantes chiffrées sans toucher à la sécurité.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Des variantes chiffrées sans toucher à la sécurité.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Réduire l''épaisseur des piliers en secret.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Réduire l''épaisseur des piliers en secret.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêter le chantier sans prévenir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêter le chantier sans prévenir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un ouvrier signale une fissure fictive sur un pilier. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fais inspecter immédiatement et suspends la zone si nécessaire.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fais inspecter immédiatement et suspends la zone si nécessaire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis que c''est normal sans vérifier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis que c''est normal sans vérifier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Recouvres de peinture.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Recouvres de peinture.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Avant l''ouverture, tu exiges…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les tests de charge et la validation de sécurité complète.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les tests de charge et la validation de sécurité complète.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une inauguration immédiate sans tests.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une inauguration immédiate sans tests.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Juste une photo pour la presse.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Juste une photo pour la presse.');

-- Chantier en retard et pluie
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 10, 'Chantier en retard et pluie', 'Simulation : pluies fictives, livraison retardée, riverains mécontents.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Chantier en retard et pluie');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Chantier en retard et pluie');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'La pluie bloque les fondations. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Réorganises le planning : tâches abritées d''abord, pompage si besoin.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Réorganises le planning : tâches abritées d''abord, pompage si besoin.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fais travailler dans la boue sans protection.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fais travailler dans la boue sans protection.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêtes tout un mois.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêtes tout un mois.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Une livraison de poutres a 2 semaines de retard. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cherches un fournisseur alternatif et ajustes la séquence des travaux.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cherches un fournisseur alternatif et ajustes la séquence des travaux.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attends sans rien faire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attends sans rien faire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Remplaces par du bois non prévu.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Remplaces par du bois non prévu.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Les riverains se plaignent du bruit. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Respectes les horaires, informes et mets des protections antibruit.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Respectes les horaires, informes et mets des protections antibruit.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores les plaintes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores les plaintes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Travaux de nuit pour finir plus vite.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Travaux de nuit pour finir plus vite.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un sous-traitant veut bâcler une étape invisible. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses et contrôles la conformité avant de valider.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses et contrôles la conformité avant de valider.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acceptes pour gagner du temps.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acceptes pour gagner du temps.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes sans regarder.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes sans regarder.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Le retard est rattrapé. Tu documentes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les causes, décisions et coûts pour les prochains chantiers.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les causes, décisions et coûts pour les prochains chantiers.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Uniquement les succès.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Uniquement les succès.');

-- Maison pour une famille
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 11, 'Maison pour une famille', 'Tu es architecte fictif : une famille veut une maison lumineuse, budget limité.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Maison pour une famille');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Maison pour une famille');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Première réunion : tu cherches…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Leurs besoins réels, mode de vie, budget et contraintes du terrain.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Leurs besoins réels, mode de vie, budget et contraintes du terrain.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'À imposer ton style.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'À imposer ton style.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'À vendre le projet le plus grand.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'À vendre le projet le plus grand.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le terrain est orienté plein nord. Pour la lumière, tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Places les pièces de vie et ouvertures en tenant compte du soleil et des vis-à-vis.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Places les pièces de vie et ouvertures en tenant compte du soleil et des vis-à-vis.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mets des fenêtres partout sans réfléchir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mets des fenêtres partout sans réfléchir.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores l''orientation.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores l''orientation.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le budget ne permet pas tout. Tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Des priorités : structure et isolation d''abord, finitions évolutives.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Des priorités : structure et isolation d''abord, finitions évolutives.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Réduire l''isolation en secret.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Réduire l''isolation en secret.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dépasser le budget sans le dire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dépasser le budget sans le dire.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le permis de construire fictif est refusé pour la hauteur. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Adaptes le projet aux règles et redéposes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Adaptes le projet aux règles et redéposes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Construis quand même.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Construis quand même.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Abandonnes la famille.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Abandonnes la famille.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Sur le chantier, l''entreprise change un matériau prévu. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies l''équivalence et valides par écrit avant pose.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies l''équivalence et valides par écrit avant pose.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisses faire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisses faire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Découvres à la livraison.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Découvres à la livraison.');

-- Rénovation d'un vieux bâtiment
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 11, 'Rénovation d''un vieux bâtiment', 'Simulation : transformer une ancienne usine fictive en logements.', 'Avancé'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Rénovation d''un vieux bâtiment');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Rénovation d''un vieux bâtiment');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Avant tout projet, tu fais…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un diagnostic structure, pollution et patrimoine.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un diagnostic structure, pollution et patrimoine.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Démolir l''intérieur.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Démolir l''intérieur.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vendre les appartements sur plan.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vendre les appartements sur plan.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'On découvre de l''amiante fictif. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Arrêtes la zone et fais intervenir une entreprise spécialisée.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Arrêtes la zone et fais intervenir une entreprise spécialisée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Continues avec des masques en papier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Continues avec des masques en papier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Caches la découverte.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Caches la découverte.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Les habitants du quartier craignent le bruit et la hauteur. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Organises une concertation et adaptes le projet quand c''est possible.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Organises une concertation et adaptes le projet quand c''est possible.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores le quartier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores le quartier.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promets tout sans tenir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promets tout sans tenir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'La structure ancienne limite les ouvertures. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Travailles avec l''existant : patios, lumière indirecte, plans malins.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Travailles avec l''existant : patios, lumière indirecte, plans malins.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Perces les murs porteurs sans étude.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Perces les murs porteurs sans étude.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Abandonnes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Abandonnes.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'À la livraison, tu fournis…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les plans finaux, garanties et conseils d''entretien aux occupants.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les plans finaux, garanties et conseils d''entretien aux occupants.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Juste les clés.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Juste les clés.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, le chantier est fini.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, le chantier est fini.');

-- Panne sur la ligne de production
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 12, 'Panne sur la ligne de production', 'Simulation : la ligne fictive s''arrête, la production est bloquée. Tu es technicien industriel.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Panne sur la ligne de production');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Panne sur la ligne de production');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'La ligne s''arrête. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Sécuriser la zone et identifier le point d''arrêt.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Sécuriser la zone et identifier le point d''arrêt.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Redémarrer en force.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Redémarrer en force.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Appeler le directeur avant de regarder.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Appeler le directeur avant de regarder.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Un capteur fictif clignote en erreur. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies le capteur, ses connexions et l''historique des alarmes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies le capteur, ses connexions et l''historique des alarmes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le débranches définitivement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le débranches définitivement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tapes dessus.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tapes dessus.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'La panne vient d''une courroie usée. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La remplaces selon la procédure et testes à vide puis en charge.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La remplaces selon la procédure et testes à vide puis en charge.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La rafistoles avec du ruban.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La rafistoles avec du ruban.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Augmentes la vitesse pour compenser.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Augmentes la vitesse pour compenser.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'La production repart. Tu consignes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La cause, la réparation et le temps d''arrêt dans le journal de maintenance.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La cause, la réparation et le temps d''arrêt dans le journal de maintenance.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Une fausse cause.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Une fausse cause.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour éviter la récidive, tu proposes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un contrôle périodique des pièces d''usure avec stock de rechange.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un contrôle périodique des pièces d''usure avec stock de rechange.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Attendre la prochaine panne.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Attendre la prochaine panne.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimer les alarmes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimer les alarmes.');

-- Maintenance préventive
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 12, 'Maintenance préventive', 'Simulation : planifier l''entretien fictif d''un parc de machines sans arrêter l''usine.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Maintenance préventive');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Maintenance préventive');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Tu dois entretenir 20 machines fictives. Tu priorises selon…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La criticité, l''âge et l''historique de pannes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La criticité, l''âge et l''historique de pannes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''ordre alphabétique.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''ordre alphabétique.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Celles près de la cafétéria.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Celles près de la cafétéria.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Une machine critique ne peut s''arrêter qu''un dimanche. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Planifies l''intervention ce jour-là avec pièces et équipe prêtes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Planifies l''intervention ce jour-là avec pièces et équipe prêtes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''arrêtes en pleine production.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''arrêtes en pleine production.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Reportes indéfiniment.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Reportes indéfiniment.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un opérateur signale un bruit anormal fictif. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Inspectes avant que ça casse et traces le signalement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Inspectes avant que ça casse et traces le signalement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis que c''est normal sans écouter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis que c''est normal sans écouter.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Augmentes le volume de la radio.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Augmentes le volume de la radio.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le budget maintenance est réduit. Tu défends…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le coût évité : une panne majeure coûte plus cher que la prévention.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le coût évité : une panne majeure coûte plus cher que la prévention.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, tu acceptes tout.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, tu acceptes tout.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Supprimer tous les contrôles.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Supprimer tous les contrôles.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après 6 mois, les pannes baissent. Tu présentes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les indicateurs : arrêts évités, coûts et plan suivant.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les indicateurs : arrêts évités, coûts et plan suivant.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ton ressenti.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ton ressenti.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien.');

-- Défendre un client fictif
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 13, 'Défendre un client fictif', 'Simulation éducative : tu es avocat fictif, ton client conteste un licenciement.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Défendre un client fictif');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Défendre un client fictif');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Premier rendez-vous : tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Écoutes les faits, demandes les documents et expliques les délais.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Écoutes les faits, demandes les documents et expliques les délais.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promets de gagner à coup sûr.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promets de gagner à coup sûr.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Donnes ton avis sans dossier.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Donnes ton avis sans dossier.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le dossier fictif contient un e-mail compromettant pour ton client. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Prépares une stratégie honnête en tenant compte de cette pièce.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Prépares une stratégie honnête en tenant compte de cette pièce.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Détruis l''e-mail.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Détruis l''e-mail.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fais semblant de ne pas l''avoir vu.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fais semblant de ne pas l''avoir vu.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'L''employeur propose un accord financier. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Évalues l''offre avec ton client : risques, délais, montant.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Évalues l''offre avec ton client : risques, délais, montant.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses sans lui en parler.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses sans lui en parler.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acceptes sans son accord.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acceptes sans son accord.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'À l''audience fictive, le juge pose une question piège. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Réponds calmement en revenant aux faits et aux textes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Réponds calmement en revenant aux faits et aux textes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Inventes une réponse.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Inventes une réponse.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'T''énerves contre le juge.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'T''énerves contre le juge.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Le jugement est défavorable. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques les voies de recours et leurs chances réelles.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques les voies de recours et leurs chances réelles.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Disparais.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Disparais.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Accuses le client.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Accuses le client.');

-- Négocier un contrat
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 13, 'Négocier un contrat', 'Simulation : ton client fictif veut signer vite un gros contrat. Tu dois le protéger.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Négocier un contrat');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Négocier un contrat');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le contrat fictif fait 40 pages. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lis tout, surtout responsabilité, résiliation et pénalités.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lis tout, surtout responsabilité, résiliation et pénalités.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes vite, le client est pressé.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes vite, le client est pressé.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lis seulement la première page.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lis seulement la première page.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Une clause engage ton client pour 5 ans sans sortie. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Négocies une clause de sortie et des engagements équilibrés.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Négocies une clause de sortie et des engagements équilibrés.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La laisses passer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La laisses passer.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'La caches au client.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'La caches au client.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'L''autre partie refuse toute modification. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques les risques à ton client et cherches un compromis.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques les risques à ton client et cherches un compromis.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Forces la signature.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Forces la signature.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Romps sans prévenir ton client.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Romps sans prévenir ton client.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le client veut signer malgré les risques. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Consignes tes conseils par écrit et respectes sa décision éclairée.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Consignes tes conseils par écrit et respectes sa décision éclairée.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Signes à sa place.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Signes à sa place.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses de lui parler.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses de lui parler.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après signature, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un suivi des échéances et obligations du contrat.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un suivi des échéances et obligations du contrat.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, le dossier est clos.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, le dossier est clos.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tu jettes le contrat.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tu jettes le contrat.');

-- Conformité d'une entreprise
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 14, 'Conformité d''une entreprise', 'Simulation : tu es juriste fictif, l''entreprise lance une application qui collecte des données.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Conformité d''une entreprise');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Conformité d''une entreprise');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'L''appli fictive collecte géolocalisation et contacts. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies la base légale, l''information des utilisateurs et le consentement.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies la base légale, l''information des utilisateurs et le consentement.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Valides sans regarder.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Valides sans regarder.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis que le RGPD ne s''applique pas aux applis.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis que le RGPD ne s''applique pas aux applis.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Le marketing veut vendre les données. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Expliques les limites légales et proposes des alternatives conformes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Expliques les limites légales et proposes des alternatives conformes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Acceptes si c''est rentable.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Acceptes si c''est rentable.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores la demande.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores la demande.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Un utilisateur fictif demande la suppression de ses données. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Organises la réponse dans les délais légaux.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Organises la réponse dans les délais légaux.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ignores l''e-mail.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ignores l''e-mail.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lui demandes de payer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lui demandes de payer.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un prestataire fictif héberge les données hors UE. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vérifies les garanties et le contrat de sous-traitance.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vérifies les garanties et le contrat de sous-traitance.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ne poses aucune question.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ne poses aucune question.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Valides parce qu''il est moins cher.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Valides parce qu''il est moins cher.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour ancrer la conformité, tu mets en place…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Registre des traitements, formation et revue régulière.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Registre des traitements, formation et revue régulière.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Un classeur que personne n''ouvre.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Un classeur que personne n''ouvre.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien après le lancement.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien après le lancement.');

-- Litige avec un fournisseur
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 14, 'Litige avec un fournisseur', 'Simulation : un fournisseur fictif livre en retard et réclame quand même le paiement.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Litige avec un fournisseur');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Litige avec un fournisseur');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Le fournisseur fictif est en retard de 3 semaines. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Relis le contrat : délais, pénalités, mise en demeure.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Relis le contrat : délais, pénalités, mise en demeure.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Paies tout sans discuter.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Paies tout sans discuter.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Romps oralement sans trace.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Romps oralement sans trace.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Il menace d''arrêter les livraisons. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Sécurises une alternative tout en négociant par écrit.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Sécurises une alternative tout en négociant par écrit.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cèdes à toutes ses demandes.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cèdes à toutes ses demandes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le menaces en retour.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le menaces en retour.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Le contrat fictif prévoit une médiation avant procès. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Proposes la médiation en préparant ton dossier chiffré.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Proposes la médiation en préparant ton dossier chiffré.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Vas directement au procès en ignorant la clause.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Vas directement au procès en ignorant la clause.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Abandonnes les sommes dues.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Abandonnes les sommes dues.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un accord est trouvé. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le formalises par écrit avec engagements et délais précis.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le formalises par écrit avec engagements et délais précis.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Te contentes d''une poignée de main.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Te contentes d''une poignée de main.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Oublies de le signer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Oublies de le signer.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Pour les prochains contrats, tu renforces…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Délais, pénalités et clause de sortie en cas de retard répété.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Délais, pénalités et clause de sortie en cas de retard répété.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien, la confiance suffit.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien, la confiance suffit.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Des clauses illisibles.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Des clauses illisibles.');

-- Réorganiser les dossiers
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 15, 'Réorganiser les dossiers', 'Simulation : tu es gestionnaire administratif fictif, les dossiers s''entassent et les délais explosent.', 'Débutant'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Réorganiser les dossiers');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Réorganiser les dossiers');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'Les dossiers fictifs arrivent de partout. Ta première action ?'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Trier par urgence et échéance, puis créer un suivi visible.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Trier par urgence et échéance, puis créer un suivi visible.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Traiter dans l''ordre d''arrivée sans priorité.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Traiter dans l''ordre d''arrivée sans priorité.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Tout mettre dans un tiroir.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Tout mettre dans un tiroir.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Un dossier urgent fictif est incomplet. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Relances pour les pièces manquantes avec une liste claire.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Relances pour les pièces manquantes avec une liste claire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Le valides incomplet.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Le valides incomplet.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'L''oublies au fond de la pile.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'L''oublies au fond de la pile.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Les mêmes erreurs reviennent dans les formulaires. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Crées un modèle guidé et une checklist pour les usagers.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Crées un modèle guidé et une checklist pour les usagers.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Corriges en silence à chaque fois.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Corriges en silence à chaque fois.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses tous les dossiers.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses tous les dossiers.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Un usager fictif est en colère au téléphone. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Écoutes, reformules et donnes une réponse concrète avec délai.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Écoutes, reformules et donnes une réponse concrète avec délai.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Raccroches.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Raccroches.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Promets l''impossible.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Promets l''impossible.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'Après un mois, les délais baissent. Tu présentes…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Les chiffres avant/après et les améliorations restantes.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Les chiffres avant/après et les améliorations restantes.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ton impression.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ton impression.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Rien.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Rien.');

-- Préparer un audit administratif
INSERT INTO scenarios (profession_id, title, description, difficulty)
SELECT 15, 'Préparer un audit administratif', 'Simulation : un audit fictif arrive dans 2 semaines. Tout doit être en ordre.', 'Intermédiaire'
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE title = 'Préparer un audit administratif');
SET @sid = (SELECT id FROM scenarios WHERE title = 'Préparer un audit administratif');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 1, 'L''audit fictif est annoncé. Tu commences par…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 1);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Lister les documents demandés et vérifier où ils sont.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Lister les documents demandés et vérifier où ils sont.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Paniquer et tout imprimer.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Paniquer et tout imprimer.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cacher les dossiers gênants.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cacher les dossiers gênants.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 2, 'Il manque des justificatifs fictifs anciens. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 2);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Cherches dans les archives et documentes ce qui est introuvable.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Cherches dans les archives et documentes ce qui est introuvable.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fabriques de faux justificatifs.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fabriques de faux justificatifs.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Dis qu''ils n''ont jamais existé.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Dis qu''ils n''ont jamais existé.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 3, 'Les procédures écrites ne correspondent plus à la pratique. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 3);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Mets à jour les procédures avec les équipes avant l''audit.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Mets à jour les procédures avec les équipes avant l''audit.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Laisses les anciens documents.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Laisses les anciens documents.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Interdis d''en parler.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Interdis d''en parler.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 4, 'Le jour de l''audit, l''auditeur pose une question délicate. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 4);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Réponds honnêtement avec les preuves disponibles.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Réponds honnêtement avec les preuves disponibles.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Inventes une réponse.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Inventes une réponse.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Refuses de répondre.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Refuses de répondre.');
INSERT INTO simulation_steps (scenario_id, step_order, content)
SELECT @sid, 5, 'L''audit révèle 3 points à corriger. Tu…'
WHERE NOT EXISTS (SELECT 1 FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
SET @step = (SELECT id FROM simulation_steps WHERE scenario_id = @sid AND step_order = 5);
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Fais un plan d''action daté avec responsables.', 'Bonne décision ! C''est l''approche d''un pro : tu avances avec méthode et tu limites les risques.', 1
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Fais un plan d''action daté avec responsables.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Ranges le rapport sans le lire.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Ranges le rapport sans le lire.');
INSERT INTO step_options (step_id, option_text, consequence, is_correct)
SELECT @step, 'Accuses les collègues.', 'Mauvaise décision. Réfléchis aux conséquences : un pro vérifie avant d''agir.', 0
WHERE NOT EXISTS (SELECT 1 FROM step_options WHERE step_id = @step AND option_text = 'Accuses les collègues.');
