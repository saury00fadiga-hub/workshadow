
<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}


require_once __DIR__ . '/../config/database.php';

// Récupérer l'identifiant du scénario
$scenario_id = filter_input(INPUT_GET, 'scenario_id', FILTER_VALIDATE_INT);

if (!$scenario_id && isset($_POST['scenario_id'])) {
    $scenario_id = filter_var($_POST['scenario_id'], FILTER_VALIDATE_INT);
}

if (!$scenario_id) {
    die("Scénario invalide.");
}

// Récupérer le scénario
$sql = "SELECT * FROM scenarios WHERE id = :id";
$stmt = $pdo->prepare($sql);
$stmt->execute(['id' => $scenario_id]);
$scenario = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$scenario) {
    die("Ce scénario n'existe pas.");
}

// Parcours verrouillé : un scénario ne se joue que si tous les précédents
// du même métier sont terminés (même ordre que scenarios.php).
// Sans ce contrôle, le cadenas du parcours ne serait que décoratif :
// un lien direct (ou le Défi du jour) permettrait de sauter les étapes.
$stmtParcours = $pdo->prepare(
    "SELECT s.id,
            EXISTS(SELECT 1 FROM simulation_attempts a
                   WHERE a.scenario_id = s.id
                     AND a.user_id = ?
                     AND a.completed_at IS NOT NULL) AS termine
     FROM scenarios s
     WHERE s.profession_id = ?
     ORDER BY FIELD(s.difficulty, 'Débutant', 'Intermédiaire', 'Avancé'), s.id ASC"
);
$stmtParcours->execute([(int) $_SESSION['user_id'], (int) $scenario['profession_id']]);

$precedentsTermines = true;
foreach ($stmtParcours->fetchAll(PDO::FETCH_ASSOC) as $etapeParcours) {
    if ((int) $etapeParcours['id'] === $scenario_id) {
        if (!$precedentsTermines && !(int) $etapeParcours['termine']) {
            header("Location: scenarios.php?profession_id=" . (int) $scenario['profession_id']);
            exit;
        }
        break;
    }
    $precedentsTermines = $precedentsTermines && (int) $etapeParcours['termine'] === 1;
}

// Récupérer les étapes
$sql = "
    SELECT *
    FROM simulation_steps
    WHERE scenario_id = :id
    ORDER BY step_order ASC
";

$stmt = $pdo->prepare($sql);
$stmt->execute(['id' => $scenario_id]);
$steps = $stmt->fetchAll(PDO::FETCH_ASSOC);

if (empty($steps)) {
    die("Aucune étape disponible.");
}

// Récupérer les choix de chaque étape
foreach ($steps as &$step) {

    $sql = "
        SELECT id, option_text, consequence, is_correct
        FROM step_options
        WHERE step_id = :step_id
        ORDER BY id ASC
    ";

    $stmt = $pdo->prepare($sql);
    $stmt->execute(['step_id' => $step['id']]);

    $step['options'] = $stmt->fetchAll(PDO::FETCH_ASSOC);
}

unset($step);

// Initialiser la simulation
// Initialiser la simulation
$session_key = 'simulation_' . $scenario_id;

if (
    isset($_GET['restart']) ||
    !isset($_SESSION[$session_key]) ||
    !isset($_SESSION[$session_key]['attempt_id'])
) {

    // Créer une nouvelle tentative dans la base de données
    $stmtAttempt = $pdo->prepare("
        INSERT INTO simulation_attempts
        (user_id, scenario_id, score, started_at)
        VALUES (?, ?, 0, NOW())
    ");

    $stmtAttempt->execute([
        $_SESSION['user_id'],
        $scenario_id
    ]);

    $attempt_id = $pdo->lastInsertId();

    $_SESSION[$session_key] = [
        'step_index' => 0,
        'score' => 0,
        'feedback' => null,
        'finished' => false,
        'attempt_id' => $attempt_id
    ];
}

$progress = &$_SESSION[$session_key];

// Mélanger l'ordre d'affichage des choix.
// Dans la base, la bonne réponse est toujours insérée en premier :
// sans mélange, il suffirait de cliquer la première option pour avoir 5/5.
// Le mélange est stable pendant une tentative (même ordre si on recharge
// la page), mais différent d'une tentative à l'autre.
foreach ($steps as &$step) {
    $attemptId = (int) $progress['attempt_id'];
    $stepId = (int) $step['id'];

    usort($step['options'], function ($a, $b) use ($attemptId, $stepId) {
        $hashA = hash('sha256', $attemptId . '-' . $stepId . '-' . (int) $a['id']);
        $hashB = hash('sha256', $attemptId . '-' . $stepId . '-' . (int) $b['id']);

        return strcmp($hashA, $hashB);
    });
}

unset($step);

// Traiter les actions du joueur
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $action = $_POST['action'] ?? '';

    if ($action === 'choose' && $progress['feedback'] === null) {

        $currentStep = $steps[$progress['step_index']];

        $option_id = filter_input(INPUT_POST, 'option_id', FILTER_VALIDATE_INT);

        $selectedOption = null;

        foreach ($currentStep['options'] as $option) {
            if ((int) $option['id'] === (int) $option_id) {
                $selectedOption = $option;
                break;
            }
        }

        if ($selectedOption) {

            $correct = (int) $selectedOption['is_correct'] === 1;
            // Enregistrer la réponse de l'utilisateur
$stmtAnswer = $pdo->prepare("
    INSERT INTO attempt_answers
    (attempt_id, step_id, option_id)
    VALUES (?, ?, ?)
");

$stmtAnswer->execute([
    $progress['attempt_id'],
    $currentStep['id'],
    $selectedOption['id']
]);

            if ($correct) {
                $progress['score']++;
            }

            $progress['feedback'] = [
                'consequence' => $selectedOption['consequence'],
                'correct' => $correct
            ];
        }
    }

    elseif ($action === 'next' && $progress['feedback'] !== null) {

        $progress['step_index']++;

        $progress['feedback'] = null;

        if ($progress['step_index'] >= count($steps)) {

    $progress['finished'] = true;

    // Enregistrer le score final et la date de fin
    $stmtUpdate = $pdo->prepare("
        UPDATE simulation_attempts
        SET score = ?, completed_at = NOW()
        WHERE id = ? AND user_id = ?
    ");

    $stmtUpdate->execute([
        $progress['score'],
        $progress['attempt_id'],
        $_SESSION['user_id']
    ]);

    // Si un défi entre amis attend ce score, l'enregistrer
    try {
        $stmtDefi = $pdo->prepare(
            "UPDATE challenges SET challenger_score = ?
             WHERE challenger_id = ? AND scenario_id = ? AND challenger_score IS NULL
             ORDER BY created_at ASC LIMIT 1"
        );
        $stmtDefi->execute([$progress['score'], $_SESSION['user_id'], $scenario_id]);

        $stmtDefi = $pdo->prepare(
            "UPDATE challenges SET challenged_score = ?
             WHERE challenged_id = ? AND scenario_id = ? AND challenged_score IS NULL
             ORDER BY created_at ASC LIMIT 1"
        );
        $stmtDefi->execute([$progress['score'], $_SESSION['user_id'], $scenario_id]);
    } catch (Throwable $e) {
        // Table challenges pas encore créée : on ignore
    }
}
    }

    header("Location: simulation.php?scenario_id=" . $scenario_id);
    exit;
}

// État actuel
$totalSteps = count($steps);
$currentIndex = $progress['step_index'];
$isFinished = $progress['finished'];

$currentStep = !$isFinished ? $steps[$currentIndex] : null;

$percentage = $isFinished
    ? 100
    : round(($currentIndex / $totalSteps) * 100);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><?= htmlspecialchars($scenario['title']) ?> | WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>
<?php include __DIR__ . '/_nav.php'; ?>

<main class="simulation-page">

    <a href="scenarios.php?profession_id=<?= (int) $scenario['profession_id'] ?>"
       class="back-link">
        ← Quitter la simulation
    </a>

    <header class="simulation-header">

        <p>WORKSHADOW / IMMERSION PROFESSIONNELLE</p>

        <h1><?= htmlspecialchars($scenario['title']) ?></h1>

        <p>
            <?= htmlspecialchars($scenario['description']) ?>
        </p>

    </header>

    <div class="simulation-progress">

        <div class="progress-info">
            <span>Progression</span>

            <span>
                <?= $isFinished ? $totalSteps : $currentIndex + 1 ?>
                / <?= $totalSteps ?>
            </span>
        </div>

        <div class="progress-track">
            <div class="progress-bar"
                 style="width: <?= $percentage ?>%;">
            </div>
        </div>

    </div>

    <?php if ($isFinished): ?>

        <section class="simulation-result">

            <p class="result-label">SIMULATION TERMINÉE</p>

            <h2>Mission accomplie !</h2>

            <p class="result-score">
                <?= $progress['score'] ?> / <?= $totalSteps ?>
            </p>

            <p>
                Tu as pris <?= $progress['score'] ?> bonnes décisions
                sur <?= $totalSteps ?> étapes.
            </p>

            <p class="result-xp">+<?= $progress['score'] * 10 ?> XP gagnés</p>

            <div class="result-actions">
                <a class="simulation-button"
                   href="scenarios.php?profession_id=<?= (int) $scenario['profession_id'] ?>">
                    Continuer le parcours
                </a>
                <a class="simulation-button result-button-secondary"
                   href="defis.php">
                    Voir mes défis
                </a>
                <a class="simulation-button result-button-secondary"
                   href="scores.php">
                    Mes scores
                </a>
                <a class="simulation-button result-button-secondary"
                   href="simulation.php?scenario_id=<?= $scenario_id ?>&restart=1">
                    Recommencer
                </a>
            </div>

        </section>

    <?php else: ?>

        <section class="simulation-content">

            <div class="step-label">
                ÉTAPE <?= $currentIndex + 1 ?>
            </div>

            <h2>Quelle décision prends-tu ?</h2>

            <p class="step-description">
                <?= htmlspecialchars($currentStep['content']) ?>
            </p>

            <?php if ($progress['feedback'] === null): ?>

                <p class="choice-instruction">
                    Sélectionne la décision qui te semble la plus adaptée.
                </p>

                <div class="simulation-options">

                    <?php foreach ($currentStep['options'] as $option): ?>

                        <form method="POST" class="option-form">

                            <input type="hidden"
                                   name="scenario_id"
                                   value="<?= $scenario_id ?>">

                            <input type="hidden"
                                   name="option_id"
                                   value="<?= (int) $option['id'] ?>">

                            <input type="hidden"
                                   name="action"
                                   value="choose">

                            <button type="submit" class="option-button">

                                <?= htmlspecialchars($option['option_text']) ?>

                                <span>→</span>

                            </button>

                        </form>

                    <?php endforeach; ?>

                </div>

            <?php else: ?>

                <div class="simulation-feedback <?= $progress['feedback']['correct'] ? 'feedback-correct' : 'feedback-wrong' ?>">

                    <p class="feedback-label">
                        <?= $progress['feedback']['correct']
                            ? 'Bonne décision'
                            : 'Décision à améliorer' ?>
                    </p>

                    <p>
                        <?= htmlspecialchars($progress['feedback']['consequence'] ?? 'Aucune conséquence renseignée.') ?>
                    </p>

                    <form method="POST">

                        <input type="hidden"
                               name="scenario_id"
                               value="<?= $scenario_id ?>">

                        <input type="hidden"
                               name="action"
                               value="next">

                        <button type="submit" class="simulation-button">

                            <?= $currentIndex + 1 === $totalSteps
                                ? 'Voir mon résultat'
                                : 'Étape suivante →' ?>

                        </button>

                    </form>

                </div>

            <?php endif; ?>

        </section>

    <?php endif; ?>

</main>

</body>
</html>
