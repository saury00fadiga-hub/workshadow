
<?php

session_start();

require_once __DIR__ . '/config/database.php';

// Défi du jour : un scénario différent chaque jour, choisi automatiquement
// parmi ceux débloqués dans le parcours (terminés ou étape actuelle de
// chaque métier) — sinon le défi pointerait sur un scénario verrouillé.
$defiDuJour = null;
try {
    $stmt = $pdo->prepare(
        "SELECT s.id, s.title, s.description, s.difficulty, s.profession_id,
                p.name AS profession,
                EXISTS(SELECT 1 FROM simulation_attempts a
                       WHERE a.scenario_id = s.id
                         AND a.user_id = ?
                         AND a.completed_at IS NOT NULL) AS termine
         FROM scenarios s
         JOIN professions p ON p.id = s.profession_id
         ORDER BY s.profession_id,
                  FIELD(s.difficulty, 'Débutant', 'Intermédiaire', 'Avancé'),
                  s.id ASC"
    );
    $stmt->execute([(int) ($_SESSION['user_id'] ?? 0)]);

    $disponibles = [];
    $precedentTermineParMetier = [];
    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $scenarioDefi) {
        $metier = (int) $scenarioDefi['profession_id'];
        $precedentTermine = $precedentTermineParMetier[$metier] ?? true;
        if ((int) $scenarioDefi['termine'] === 1 || $precedentTermine) {
            $disponibles[] = $scenarioDefi;
        }
        $precedentTermineParMetier[$metier] =
            $precedentTermine && (int) $scenarioDefi['termine'] === 1;
    }

    if (!empty($disponibles)) {
        $offset = ((int) date('z') + (int) date('Y')) % count($disponibles);
        $defiDuJour = $disponibles[$offset];
    }
} catch (Throwable $e) {
    $defiDuJour = null;
}

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>WORKSHADOW - Exerce ton futur</title>

    <link rel="stylesheet" href="assets/style.css">
</head>

<body>

    <?php $navPrefix = 'pages/'; include __DIR__ . '/pages/_nav.php'; ?>

    <!-- SECTION PRINCIPALE -->
    <main class="hero">

        <div class="hero-content">
            <div class="shadow-mascot">
                <svg viewBox="0 0 120 110" class="shadow-svg" aria-hidden="true">
                    <ellipse cx="60" cy="102" rx="34" ry="6" fill="#E5E5E5"/>
                    <path d="M60 8 C86 8 100 30 100 58 C100 82 92 96 84 96 C78 96 76 88 70 88 C64 88 62 96 56 96 C50 96 48 88 42 88 C36 88 34 96 28 96 C20 96 20 80 20 58 C20 30 34 8 60 8 Z" fill="#6C4CF1"/>
                    <circle cx="46" cy="50" r="7" fill="#FFFFFF"/>
                    <circle cx="74" cy="50" r="7" fill="#FFFFFF"/>
                    <circle cx="48" cy="52" r="3.5" fill="#3C3C3C"/>
                    <circle cx="76" cy="52" r="3.5" fill="#3C3C3C"/>
                    <path d="M50 68 Q60 76 70 68" fill="none" stroke="#FFFFFF" stroke-width="4" stroke-linecap="round"/>
                    <circle cx="34" cy="64" r="5" fill="#FF6B9D" opacity="0.7"/>
                    <circle cx="86" cy="64" r="5" fill="#FF6B9D" opacity="0.7"/>
                </svg>
                <div class="shadow-bubble">
                    <?php if (isset($_SESSION['username'])): ?>
                        Salut <?= htmlspecialchars($_SESSION['username']) ?> ! Moi c'est <strong>Shadow</strong>. Prêt à exercer ton futur ?
                    <?php else: ?>
                        Salut ! Moi c'est <strong>Shadow</strong>. Choisis un métier, vis ses situations, deviens un pro !
                    <?php endif; ?>
                </div>
            </div>


            <h1>
                Exerce <span>ton futur.</span>
            </h1>

            <p>
                Découvre des métiers, vis des situations professionnelles
                réalistes et construis ton projet d'orientation en toute confiance.
            </p>

            <div class="hero-buttons">

                <a href="pages/explorer.php" class="btn-primary">
                    ▶ Commencer une simulation
                </a>

                <a href="pages/explorer.php" class="btn-secondary">
                    Explorer les métiers
                </a>

            </div>

            <?php if ($defiDuJour): ?>
                <a class="daily-challenge" href="pages/simulation.php?scenario_id=<?= (int) $defiDuJour['id'] ?>">
                    <span class="daily-challenge-label">Défi du jour</span>
                    <strong><?= htmlspecialchars($defiDuJour['title']) ?></strong>
                    <span class="daily-challenge-meta">
                        <?= htmlspecialchars($defiDuJour['profession']) ?> · <?= htmlspecialchars($defiDuJour['difficulty']) ?>
                    </span>
                    <span class="daily-challenge-desc"><?= htmlspecialchars($defiDuJour['description']) ?></span>
                    <span class="daily-challenge-cta">Relever le défi →</span>
                </a>
            <?php endif; ?>

        </div>

        <div class="abstract-shape"></div>

    </main>

    <!-- INFORMATIONS DU CONCEPTEUR -->
    <footer class="footer">

        <div class="footer-item">
            <div class="footer-icon">♙</div>
            <div>
                <span>Conçu par</span>
                <strong>Ibrahim Saury Fadiga</strong>
            </div>
        </div>

        <div class="footer-item">
            <div class="footer-icon">✉</div>
            <div>
                <span>Email</span>
                <strong>saury00fadiga@gmail.com</strong>
            </div>
        </div>

        <div class="footer-item">
            <div class="footer-icon">☎</div>
            <div>
                <span>Téléphone</span>
                <strong>github.com/saury00fadiga-hub</strong>
            </div>
        </div>

    </footer>

</body>
</html>
