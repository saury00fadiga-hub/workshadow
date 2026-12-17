
<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

// Récupérer les utilisateurs et leurs points
$sql = "
    SELECT
        u.id,
        u.username,
        u.profile_photo,
        COALESCE(SUM(sa.score * 10), 0) AS points
    FROM users u
    LEFT JOIN simulation_attempts sa
        ON sa.user_id = u.id
        AND sa.completed_at IS NOT NULL
    GROUP BY u.id, u.username, u.profile_photo
    ORDER BY points DESC, u.username ASC
";

$stmt = $pdo->query($sql);
$users = $stmt->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Classement | WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="ranking-page">

    <a href="../index.php" class="back-link">
        ← Retour à l'accueil
    </a>

    <header class="ranking-header">
        <p>WORKSHADOW / COMMUNAUTÉ</p>
        <h1>Classement général</h1>
        <p>
            Découvre les utilisateurs les plus performants
            de la communauté.
        </p>
    </header>

    <section class="ranking-list">

        <div class="ranking-title">
            <h2>Les meilleurs performeurs</h2>
            <span><?= count($users) ?> utilisateurs</span>
        </div>

        <?php if (empty($users)): ?>

            <p>Aucun utilisateur pour le moment.</p>

        <?php else: ?>

            <?php foreach ($users as $index => $user): ?>

                <article class="ranking-user">

                    <div class="ranking-position">
                        #<?= $index + 1 ?>
                    </div>

                    <div class="ranking-avatar">

                        <?php if (!empty($user['profile_photo'])): ?>

                            <img
                                src="../uploads/profiles/<?= htmlspecialchars($user['profile_photo']) ?>"
                                alt="Photo de profil"
                            >

                        <?php else: ?>

                            <?= htmlspecialchars(strtoupper(substr($user['username'], 0, 1))) ?>

                        <?php endif; ?>

                    </div>

                    <div class="ranking-identity">
                        <strong>
    <a href="profil_public.php?user_id=<?= (int) $user['id'] ?>">
        <?= htmlspecialchars($user['username']) ?>
    </a>
</strong>

                        <span>Utilisateur WORKSHADOW</span>
                    </div>

                    <div class="ranking-points">
                        <strong>
                            <?= (int) $user['points'] ?>
                        </strong>
                        <span>points</span>
                    </div>

                </article>

            <?php endforeach; ?>

        <?php endif; ?>

    </section>

</main>

</body>
</html>
