<?php
// Barre de navigation commune aux pages du dossier pages/
// Même header partout : logo violet, mêmes liens, même menu profil.
// Affiche aussi les XP, le niveau et la flamme de série.

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$navEstConnecte = isset($_SESSION['user_id']);
$navUsername = $_SESSION['username'] ?? '';
$navInitiale = $navEstConnecte
    ? strtoupper(substr($navUsername, 0, 1))
    : 'U';
$navPhoto = null;
// Préfixe des liens : '' depuis pages/, 'pages/' depuis index.php
$navPrefix = $navPrefix ?? '';
$navHome = $navPrefix === '' ? '../index.php' : 'index.php';
$navUploads = $navPrefix === '' ? '../uploads/profiles/' : 'uploads/profiles/';

$navXp = 0;
$navNiveau = 1;
$navFlamme = 0;
$navNonLus = 0;
$navTitre = 'Élément rampant';

if ($navEstConnecte && isset($pdo)) {
    $stmtNavPhoto = $pdo->prepare(
        "SELECT profile_photo FROM users WHERE id = ?"
    );
    $stmtNavPhoto->execute([$_SESSION['user_id']]);
    $navPhoto = $stmtNavPhoto->fetchColumn();

    // XP : 10 XP par bonne réponse, sur toutes les simulations terminées
    $stmtNavXp = $pdo->prepare(
        "SELECT COALESCE(SUM(score * 10), 0)
         FROM simulation_attempts
         WHERE user_id = ? AND completed_at IS NOT NULL"
    );
    $stmtNavXp->execute([$_SESSION['user_id']]);
    $navXp = (int) $stmtNavXp->fetchColumn();

    // Messages non lus (la table peut ne pas exister encore)
    try {
        $stmtNavNonLus = $pdo->prepare(
            "SELECT COUNT(*) FROM messages WHERE receiver_id = ? AND is_read = 0"
        );
        $stmtNavNonLus->execute([$_SESSION['user_id']]);
        $navNonLus = (int) $stmtNavNonLus->fetchColumn();
    } catch (PDOException $e) {
        $navNonLus = 0;
$navTitre = 'Élément rampant';
    }

    // Niveau : 100 XP par niveau
    $navNiveau = intdiv($navXp, 100) + 1;

    // Métier le plus joué (pour le titre « Futur ... »)
    $stmtNavMetier = $pdo->prepare(
        "SELECT p.name
         FROM simulation_attempts sa
         JOIN scenarios s ON s.id = sa.scenario_id
         JOIN professions p ON p.id = s.profession_id
         WHERE sa.user_id = ? AND sa.completed_at IS NOT NULL
         GROUP BY p.id, p.name
         ORDER BY COUNT(*) DESC
         LIMIT 1"
    );
    $stmtNavMetier->execute([$_SESSION['user_id']]);
    $navMetier = $stmtNavMetier->fetchColumn() ?: 'pro';

    // Titre selon le niveau
    $navTitres = [
        1 => 'Élément rampant',
        2 => 'Apprenti motivé',
        3 => 'Élément sérieux',
        4 => 'Ça commence à maîtriser',
        5 => 'Tu es fort deh !',
        6 => 'Futur ' . $navMetier,
        7 => 'La maîtrise',
        8 => 'Élément confirmé',
        9 => $navMetier . ' confirmé',
    ];
    $navTitre = $navTitres[$navNiveau] ?? 'Légende WorkShadow';

    // Flamme : jours d'affilée avec au moins une simulation terminée
    $stmtNavJours = $pdo->prepare(
        "SELECT DISTINCT DATE(completed_at) AS jour
         FROM simulation_attempts
         WHERE user_id = ? AND completed_at IS NOT NULL
         ORDER BY jour DESC"
    );
    $stmtNavJours->execute([$_SESSION['user_id']]);
    $navJours = $stmtNavJours->fetchAll(PDO::FETCH_COLUMN);

    $navAujourdhui = new DateTime('today');
    $navHier = new DateTime('yesterday');

    if (!empty($navJours)) {
        $navDernierJour = new DateTime($navJours[0]);

        // La série compte si la dernière simulation date d'aujourd'hui ou d'hier
        if ($navDernierJour == $navAujourdhui || $navDernierJour == $navHier) {
            $navJourAttendu = $navDernierJour;

            foreach ($navJours as $navJour) {
                if (new DateTime($navJour) == $navJourAttendu) {
                    $navFlamme++;
                    $navJourAttendu = (clone $navJourAttendu)->modify('-1 day');
                } else {
                    break;
                }
            }
        }
    }
}
?>

<header class="navbar">

    <a href="<?= $navHome ?>" class="logo">
        <svg class="logo-mark" viewBox="0 0 90 60">
            <path d="M12 10 L31 48 L45 21"
                  fill="none" stroke="#3C3C3C"
                  stroke-width="13" stroke-linecap="round"
                  stroke-linejoin="round"/>

            <path d="M38 21 L51 48 L76 10"
                  fill="none" stroke="#6C4CF1"
                  stroke-width="13" stroke-linecap="round"
                  stroke-linejoin="round"/>
        </svg>

        <span>WORKSHADOW</span>
    </a>

    <nav>
        <a href="<?= $navHome ?>">Accueil</a>
        <a href="<?= $navPrefix ?>explorer.php">Explorer</a>
        <a href="<?= $navPrefix ?>classement.php">Classement</a>
        <a href="<?= $navPrefix ?>scores.php">Mes scores</a>
        <a href="<?= $navPrefix ?>fil.php">Fil</a>
        <a href="<?= $navPrefix ?>mes_amis.php">Amis</a>
        <a href="<?= $navPrefix ?>messages.php">Messages<?php if ($navNonLus > 0): ?> <span class="unread-badge"><?= $navNonLus ?></span><?php endif; ?></a>
    </nav>

    <div class="nav-icons">

        <?php if ($navEstConnecte): ?>

            <div class="nav-stats">
                <span class="stat-pill stat-flamme" title="Jours d'affilée">🔥 <?= $navFlamme ?></span>
                <span class="stat-pill stat-xp" title="Points d'expérience">⭐ <?= $navXp ?> XP</span>
                <span class="stat-pill stat-niveau" title="<?= htmlspecialchars($navTitre) ?>">Niv. <?= $navNiveau ?></span>
            </div>

            <details class="profile-menu">

                <summary class="profile-trigger">
                    <span class="profile-icon">

                        <?php if (!empty($navPhoto)): ?>

                            <img
                                src="<?= $navUploads ?><?= htmlspecialchars($navPhoto) ?>"
                                alt="Photo de profil"
                            >

                        <?php else: ?>

                            <?= htmlspecialchars($navInitiale) ?>

                        <?php endif; ?>

                    </span>
                </summary>

                <div class="profile-dropdown">

                    <div class="dropdown-header">
                        <strong><?= htmlspecialchars($navUsername) ?></strong>
                        <span>Niv. <?= $navNiveau ?> · <?= htmlspecialchars($navTitre) ?></span>
                    </div>

                    <a href="<?= $navPrefix ?>profil.php">
                        <span>👤</span> Mon profil
                    </a>

                    <a href="<?= $navPrefix ?>scores.php">
                        <span>🏆</span> Mes scores
                    </a>

                    <div class="dropdown-divider"></div>

                    <a href="<?= $navPrefix ?>logout.php" class="logout-link">
                        <span>↪</span> Déconnexion
                    </a>

                </div>

            </details>

        <?php else: ?>

            <a href="<?= $navPrefix ?>connexion.php" class="nav-auth-link">Connexion</a>
            <a href="<?= $navPrefix ?>inscription.php" class="nav-auth-link">Inscription</a>

        <?php endif; ?>

    </div>

</header>
