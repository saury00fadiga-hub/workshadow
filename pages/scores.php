<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];

// Statistiques de l'utilisateur connecté
// Rappel : simulation_attempts.score = nombre de bonnes réponses,
// donc les points affichés = score * 10 (même convention que classement.php).
$sqlStats = "
    SELECT
        COUNT(id) AS simulations,
        COALESCE(SUM(score * 10), 0) AS points,
        COALESCE(MAX(score * 10), 0) AS meilleur_score,
        COALESCE(AVG(score * 10), 0) AS score_moyen
    FROM simulation_attempts
    WHERE user_id = :user_id
      AND completed_at IS NOT NULL
";

$stmtStats = $pdo->prepare($sqlStats);
$stmtStats->execute(['user_id' => $currentUserId]);
$stats = $stmtStats->fetch(PDO::FETCH_ASSOC);

// Historique des simulations terminées, de la plus récente à la plus ancienne
$sqlHistory = "
    SELECT
        sa.score,
        sa.completed_at,
        s.title AS scenario_title,
        p.name AS profession_name
    FROM simulation_attempts sa
    JOIN scenarios s ON s.id = sa.scenario_id
    JOIN professions p ON p.id = s.profession_id
    WHERE sa.user_id = :user_id
      AND sa.completed_at IS NOT NULL
    ORDER BY sa.completed_at DESC
";

$stmtHistory = $pdo->prepare($sqlHistory);
$stmtHistory->execute(['user_id' => $currentUserId]);
$history = $stmtHistory->fetchAll(PDO::FETCH_ASSOC);

// Niveau et progression
$xp = (int) $stats['points'];
$niveau = intdiv($xp, 100) + 1;
$xpDansNiveau = $xp % 100;
$xpRestant = 100 - $xpDansNiveau;

// Métiers différents explorés
$metiersExplores = count(array_unique(array_column($history, 'profession_name')));

// Badges débloqués ou non
$badges = [
    ['emoji' => '🌱', 'nom' => 'Premier pas', 'desc' => 'Terminer 1 simulation', 'ok' => (int) $stats['simulations'] >= 1],
    ['emoji' => '🎯', 'nom' => 'Sans faute', 'desc' => 'Score parfait sur une simulation', 'ok' => (int) $stats['meilleur_score'] >= 50],
    ['emoji' => '⭐', 'nom' => '100 XP', 'desc' => 'Atteindre 100 XP', 'ok' => $xp >= 100],
    ['emoji' => '💪', 'nom' => 'Assidu', 'desc' => 'Terminer 5 simulations', 'ok' => (int) $stats['simulations'] >= 5],
    ['emoji' => '🧭', 'nom' => 'Explorateur', 'desc' => 'Tester 3 métiers différents', 'ok' => $metiersExplores >= 3],
    ['emoji' => '👑', 'nom' => 'Tu es fort deh !', 'desc' => 'Atteindre le niveau 5', 'ok' => $niveau >= 5],
];

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Mes scores | WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page">

    <a href="../index.php" class="back-link">
        ← Retour à l'accueil
    </a>

    <header class="profile-heading">
        <p>WORKSHADOW / PROGRESSION</p>
        <h1>Mes scores</h1>
        <p>Retrouve tes points et l'historique de tes simulations terminées.</p>
    </header>

    <section class="profile-card">
        <h2>Vue d'ensemble</h2>

        <div class="profile-information">
            <span>Points au total</span>
            <strong><?= (int) $stats['points'] ?></strong>
        </div>

        <div class="profile-information">
            <span>Simulations terminées</span>
            <strong><?= (int) $stats['simulations'] ?></strong>
        </div>

        <div class="profile-information">
            <span>Meilleur score</span>
            <strong><?= (int) $stats['meilleur_score'] ?> points</strong>
        </div>

        <div class="profile-information">
            <span>Score moyen</span>
            <strong><?= number_format((float) $stats['score_moyen'], 0, ',', ' ') ?> points</strong>
        </div>
    </section>

    <section class="profile-card">
        <h2>Niveau <?= $niveau ?></h2>
        <div class="level-progress-track">
            <div class="level-progress-bar" style="width: <?= $xpDansNiveau ?>%"></div>
        </div>
        <p class="profile-hint">
            <?= $xpDansNiveau ?> / 100 XP — encore <?= $xpRestant ?> XP pour le niveau <?= $niveau + 1 ?> !
        </p>
    </section>

    <section class="profile-card">
        <h2>Mes badges</h2>
        <div class="badge-grid">
            <?php foreach ($badges as $badge): ?>
                <div class="badge-card <?= $badge['ok'] ? 'unlocked' : 'locked' ?>">
                    <span class="badge-emoji"><?= $badge['emoji'] ?></span>
                    <strong><?= htmlspecialchars($badge['nom']) ?></strong>
                    <span><?= htmlspecialchars($badge['desc']) ?></span>
                    <span class="badge-state"><?= $badge['ok'] ? '✅ Débloqué' : '🔒 À débloquer' ?></span>
                </div>
            <?php endforeach; ?>
        </div>
    </section>

    <section class="profile-card">
        <h2>Historique</h2>

        <?php if (empty($history)): ?>

            <p>Tu n'as pas encore terminé de simulation.</p>
            <p>
                <a href="explorer.php">Découvrir les métiers et commencer →</a>
            </p>

        <?php else: ?>

            <?php foreach ($history as $attempt): ?>

                <div class="profile-information">
                    <span>
                        <?= htmlspecialchars($attempt['scenario_title']) ?>
                        · <?= htmlspecialchars($attempt['profession_name']) ?>
                        · <?= htmlspecialchars(date('d/m/Y', strtotime($attempt['completed_at']))) ?>
                    </span>
                    <strong><?= (int) $attempt['score'] * 10 ?> points</strong>
                </div>

            <?php endforeach; ?>

        <?php endif; ?>
    </section>

</main>

</body>
</html>
