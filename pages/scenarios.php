<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];
$profession_id = filter_input(INPUT_GET, 'profession_id', FILTER_VALIDATE_INT);

if (!$profession_id) {
    die("Métier invalide.");
}

$stmt = $pdo->prepare("SELECT id, name FROM professions WHERE id = ?");
$stmt->execute([$profession_id]);
$profession = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$profession) {
    die("Ce métier n'existe pas.");
}

// Scénarios du métier, du plus facile au plus dur,
// avec le meilleur score de l'utilisateur sur chacun
$stmt = $pdo->prepare(
    "SELECT s.id, s.title, s.description, s.difficulty,
            (SELECT MAX(a.score) FROM simulation_attempts a
             WHERE a.scenario_id = s.id
               AND a.user_id = ?
               AND a.completed_at IS NOT NULL) AS meilleur_score
     FROM scenarios s
     WHERE s.profession_id = ?
     ORDER BY FIELD(s.difficulty, 'Débutant', 'Intermédiaire', 'Avancé'), s.id ASC"
);
$stmt->execute([$currentUserId, $profession_id]);
$scenarios = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Parcours : terminé = vert coché, suivant = violet qui pulse, reste = verrouillé
$precedentTermine = true;
foreach ($scenarios as &$scenario) {
    if ($scenario['meilleur_score'] !== null) {
        $scenario['etat'] = 'termine';
    } elseif ($precedentTermine) {
        $scenario['etat'] = 'actuel';
    } else {
        $scenario['etat'] = 'verrouille';
    }
    $precedentTermine = $scenario['meilleur_score'] !== null;
}
unset($scenario);

$nbTermines = count(array_filter($scenarios, fn($s) => $s['etat'] === 'termine'));
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Parcours <?= htmlspecialchars($profession['name']) ?> | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
<?php include __DIR__ . '/_nav.php'; ?>

<main class="scenarios-page">

    <a href="fiche_metier.php?profession_id=<?= (int) $profession['id'] ?>" class="back-link">
        ← Retour à la fiche métier
    </a>

    <header class="scenarios-heading">
        <p>WORKSHADOW / PARCOURS</p>
        <h1><?= htmlspecialchars($profession['name']) ?></h1>
        <p>
            Avance étape par étape : termine un scénario pour débloquer le suivant.
            <?php if (!empty($scenarios)): ?>
                <strong><?= $nbTermines ?> / <?= count($scenarios) ?> terminés</strong>
            <?php endif; ?>
        </p>
    </header>

    <?php if (empty($scenarios)): ?>
        <section class="scenario-grid">
            <article class="scenario-card">
                <span class="scenario-level">Bientôt disponible</span>
                <h2>Les simulations arrivent</h2>
                <p>Aucun scénario n'est encore disponible pour ce métier.</p>
                <a href="explorer.php">Explorer les autres métiers →</a>
            </article>
        </section>
    <?php else: ?>
        <section class="path">
            <?php foreach ($scenarios as $i => $scenario): ?>
                <div class="path-step path-offset-<?= $i % 4 ?>">
                    <?php if ($scenario['etat'] === 'verrouille'): ?>
                        <span class="path-node path-locked" title="Termine le scénario précédent pour débloquer">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg>
                        </span>
                    <?php else: ?>
                        <a class="path-node <?= $scenario['etat'] === 'termine' ? 'path-done' : 'path-current' ?>"
                           href="simulation.php?scenario_id=<?= (int) $scenario['id'] ?>">
                            <?php if ($scenario['etat'] === 'termine'): ?>
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"><path d="m4 12.5 5 5L20 6.5"/></svg>
                            <?php else: ?>
                                <?= $i + 1 ?>
                            <?php endif; ?>
                        </a>
                    <?php endif; ?>

                    <article class="path-card <?= $scenario['etat'] === 'verrouille' ? 'path-card-locked' : '' ?>">
                        <span class="scenario-level"><?= htmlspecialchars($scenario['difficulty']) ?></span>
                        <h2><?= htmlspecialchars($scenario['title']) ?></h2>
                        <p><?= htmlspecialchars($scenario['description']) ?></p>
                        <?php if ($scenario['etat'] === 'termine'): ?>
                            <p class="path-score">Meilleur score : <?= (int) $scenario['meilleur_score'] * 10 ?> points</p>
                            <a href="simulation.php?scenario_id=<?= (int) $scenario['id'] ?>">Rejouer →</a>
                        <?php elseif ($scenario['etat'] === 'actuel'): ?>
                            <a href="simulation.php?scenario_id=<?= (int) $scenario['id'] ?>">Commencer →</a>
                        <?php else: ?>
                            <p class="path-score">Termine le scénario précédent pour débloquer celui-ci.</p>
                        <?php endif; ?>
                    </article>
                </div>
            <?php endforeach; ?>
        </section>
    <?php endif; ?>

</main>

</body>
</html>
