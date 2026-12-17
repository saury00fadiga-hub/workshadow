
<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];

$profileId = isset($_GET['user_id']) ? (int) $_GET['user_id'] : 0;

if ($profileId <= 0) {
    die("Profil invalide.");
}

// Récupérer le profil et ses statistiques
$sql = "
    SELECT
        u.id,
        u.username,
        u.profile_photo,
        COALESCE(SUM(sa.score * 10), 0) AS points,
        COUNT(sa.id) AS simulations
    FROM users u
    LEFT JOIN simulation_attempts sa
        ON sa.user_id = u.id
        AND sa.completed_at IS NOT NULL
    WHERE u.id = :user_id
    GROUP BY u.id, u.username, u.profile_photo
";

$stmt = $pdo->prepare($sql);
$stmt->execute(['user_id' => $profileId]);
$profile = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$profile) {
    die("Cet utilisateur n'existe pas.");
}

$message = "";
$isOwnProfile = ($profileId === $currentUserId);

// Envoyer une demande d'ami (jamais à soi-même)
if ($_SERVER['REQUEST_METHOD'] === 'POST'
    && isset($_POST['add_friend'])
    && !$isOwnProfile) {

    $check = $pdo->prepare("
        SELECT id, status
        FROM friendships
        WHERE
            (requester_id = ? AND addressee_id = ?)
            OR
            (requester_id = ? AND addressee_id = ?)
        LIMIT 1
    ");

    $check->execute([
        $currentUserId,
        $profileId,
        $profileId,
        $currentUserId
    ]);

    $friendship = $check->fetch(PDO::FETCH_ASSOC);

    if (!$friendship) {

        $insert = $pdo->prepare("
            INSERT INTO friendships
            (requester_id, addressee_id, status)
            VALUES (?, ?, 'pending')
        ");

        $insert->execute([$currentUserId, $profileId]);

        $message = "Demande d'ami envoyée.";

    } elseif ($friendship['status'] === 'accepted') {

        $message = "Vous êtes déjà amis.";

    } else {

        $message = "Une demande d'amitié existe déjà.";
    }
}

// Vérifier la relation actuelle
$stmt = $pdo->prepare("
    SELECT requester_id, addressee_id, status
    FROM friendships
    WHERE
        (requester_id = ? AND addressee_id = ?)
        OR
        (requester_id = ? AND addressee_id = ?)
    LIMIT 1
");

$stmt->execute([
    $currentUserId,
    $profileId,
    $profileId,
    $currentUserId
]);

$friendship = $stmt->fetch(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Profil de <?= htmlspecialchars($profile['username']) ?> | WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page">

    <a href="classement.php" class="back-link">
        ← Retour au classement
    </a>

    <header class="profile-heading">
        <p>WORKSHADOW / COMMUNAUTÉ</p>
        <h1>Profil utilisateur</h1>
    </header>

    <section class="profile-card">

        <div class="profile-photo-container">

            <?php if (!empty($profile['profile_photo'])): ?>

                <img
                    src="../uploads/profiles/<?= htmlspecialchars($profile['profile_photo']) ?>"
                    alt="Photo de profil"
                    class="profile-photo"
                >

            <?php else: ?>

                <div class="profile-photo-placeholder">
                    <?= htmlspecialchars(strtoupper(substr($profile['username'], 0, 1))) ?>
                </div>

            <?php endif; ?>

        </div>

        <h2><?= htmlspecialchars($profile['username']) ?></h2>

        <p>Utilisateur WORKSHADOW</p>

        <div class="profile-stats">

            <div>
                <strong><?= (int) $profile['points'] ?></strong>
                <span>Points</span>
            </div>

            <div>
                <strong><?= (int) $profile['simulations'] ?></strong>
                <span>Simulations terminées</span>
            </div>

        </div>

      

        <?php if ($message !== ""): ?>
            <p class="profile-message success"><?= htmlspecialchars($message) ?></p>
        <?php endif; ?>

        <?php if ($isOwnProfile): ?>

            <p>C'est ton profil.</p>
            <p><a href="profil.php">Modifier mon profil →</a></p>

        <?php elseif (!$friendship): ?>

            <form method="POST">
                <button type="submit"
                        name="add_friend"
                        class="profile-save-button">
                    + Ajouter en ami
                </button>
            </form>

        <?php elseif ($friendship['status'] === 'accepted'): ?>

            <p>✓ Vous êtes amis</p>

        <?php elseif ((int) $friendship['requester_id'] === $currentUserId): ?>

            <p>Demande d'ami envoyée</p>

        <?php else: ?>

            <p>Cette personne t'a envoyé une demande d'ami.</p>

        <?php endif; ?>

    </section>

</main>

</body>
</html>
