<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];
$message = "";

// Accepter ou refuser une demande reçue
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['friendship_id'], $_POST['action'])) {
    $friendshipId = (int) $_POST['friendship_id'];

    if ($_POST['action'] === 'accept') {
        $stmt = $pdo->prepare(
            "UPDATE friendships SET status = 'accepted'
             WHERE id = ? AND addressee_id = ? AND status = 'pending'"
        );
        $stmt->execute([$friendshipId, $currentUserId]);
        $message = "Demande acceptée. Vous êtes maintenant amis !";
    } elseif ($_POST['action'] === 'refuse') {
        $stmt = $pdo->prepare(
            "DELETE FROM friendships
             WHERE id = ? AND addressee_id = ? AND status = 'pending'"
        );
        $stmt->execute([$friendshipId, $currentUserId]);
        $message = "Demande refusée.";
    } elseif ($_POST['action'] === 'remove') {
        $stmt = $pdo->prepare(
            "DELETE FROM friendships
             WHERE id = ? AND (requester_id = ? OR addressee_id = ?) AND status = 'accepted'"
        );
        $stmt->execute([$friendshipId, $currentUserId, $currentUserId]);
        $message = "Ami retiré de ta liste.";
    }
}

// Demandes reçues en attente
$stmt = $pdo->prepare(
    "SELECT f.id AS friendship_id, u.id, u.username, u.profile_photo
     FROM friendships f
     JOIN users u ON u.id = f.requester_id
     WHERE f.addressee_id = ? AND f.status = 'pending'
     ORDER BY f.id DESC"
);
$stmt->execute([$currentUserId]);
$demandesRecues = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Mes amis acceptés, avec leurs XP
$stmt = $pdo->prepare(
    "SELECT f.id AS friendship_id, u.id, u.username, u.profile_photo,
            COALESCE(SUM(sa.score * 10), 0) AS xp
     FROM friendships f
     JOIN users u ON u.id = CASE
         WHEN f.requester_id = ? THEN f.addressee_id
         ELSE f.requester_id
     END
     LEFT JOIN simulation_attempts sa
         ON sa.user_id = u.id AND sa.completed_at IS NOT NULL
     WHERE (f.requester_id = ? OR f.addressee_id = ?)
       AND f.status = 'accepted'
     GROUP BY f.id, u.id, u.username, u.profile_photo
     ORDER BY u.username"
);
$stmt->execute([$currentUserId, $currentUserId, $currentUserId]);
$amis = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Demandes que j'ai envoyées
$stmt = $pdo->prepare(
    "SELECT u.id, u.username, u.profile_photo
     FROM friendships f
     JOIN users u ON u.id = f.addressee_id
     WHERE f.requester_id = ? AND f.status = 'pending'
     ORDER BY f.id DESC"
);
$stmt->execute([$currentUserId]);
$demandesEnvoyees = $stmt->fetchAll(PDO::FETCH_ASSOC);

function avatarAmi($user) {
    if (!empty($user['profile_photo'])) {
        return '<img src="../uploads/profiles/' . htmlspecialchars($user['profile_photo']) . '" alt="">';
    }
    return htmlspecialchars(strtoupper(substr($user['username'], 0, 1)));
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes amis | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page">

    <header class="profile-heading">
        <p class="section-label">WORKSHADOW / COMMUNAUTÉ</p>
        <h1>Mes amis</h1>
        <p>Retrouve tes amis, réponds à leurs demandes et discute avec eux.</p>
    </header>

    <?php if ($message !== ""): ?>
        <div class="profile-message success"><?= htmlspecialchars($message) ?></div>
    <?php endif; ?>

    <?php if (!empty($demandesRecues)): ?>
        <section class="profile-card">
            <h2>Demandes reçues (<?= count($demandesRecues) ?>)</h2>

            <?php foreach ($demandesRecues as $demande): ?>
                <div class="friend-row">
                    <span class="ranking-avatar"><?= avatarAmi($demande) ?></span>
                    <div class="ranking-identity">
                        <a href="profil_public.php?user_id=<?= (int) $demande['id'] ?>">
                            <?= htmlspecialchars($demande['username']) ?>
                        </a>
                        <span>veut devenir ton ami</span>
                    </div>
                    <form method="POST" class="friend-actions">
                        <input type="hidden" name="friendship_id" value="<?= (int) $demande['friendship_id'] ?>">
                        <button type="submit" name="action" value="accept" class="btn-accept">Accepter</button>
                        <button type="submit" name="action" value="refuse" class="btn-refuse">Refuser</button>
                    </form>
                </div>
            <?php endforeach; ?>
        </section>
    <?php endif; ?>

    <section class="profile-card">
        <h2>Mes amis (<?= count($amis) ?>)</h2>

        <?php if (empty($amis)): ?>
            <p class="profile-hint">
                Tu n'as pas encore d'amis. Va dans le
                <a href="classement.php">classement</a>,
                clique sur un pseudo et envoie-lui une demande !
            </p>
        <?php else: ?>
            <?php foreach ($amis as $ami): ?>
                <div class="friend-row">
                    <span class="ranking-avatar"><?= avatarAmi($ami) ?></span>
                    <div class="ranking-identity">
                        <a href="profil_public.php?user_id=<?= (int) $ami['id'] ?>">
                            <?= htmlspecialchars($ami['username']) ?>
                        </a>
                        <span>⭐ <?= (int) $ami['xp'] ?> XP · Niv. <?= intdiv((int) $ami['xp'], 100) + 1 ?></span>
                    </div>
                    <div class="friend-actions">
                        <a class="btn-discuss" href="messages.php?user_id=<?= (int) $ami['id'] ?>">💬 Discuter</a>
                        <a class="btn-discuss btn-challenge" href="defis.php?ami=<?= (int) $ami['id'] ?>">⚔️ Défier</a>
                        <form method="POST">
                            <input type="hidden" name="friendship_id" value="<?= (int) $ami['friendship_id'] ?>">
                            <button type="submit" name="action" value="remove" class="btn-refuse">Retirer</button>
                        </form>
                    </div>
                </div>
            <?php endforeach; ?>
        <?php endif; ?>
    </section>

    <?php if (!empty($demandesEnvoyees)): ?>
        <section class="profile-card">
            <h2>Demandes envoyées</h2>

            <?php foreach ($demandesEnvoyees as $demande): ?>
                <div class="friend-row">
                    <span class="ranking-avatar"><?= avatarAmi($demande) ?></span>
                    <div class="ranking-identity">
                        <a href="profil_public.php?user_id=<?= (int) $demande['id'] ?>">
                            <?= htmlspecialchars($demande['username']) ?>
                        </a>
                        <span>En attente de réponse…</span>
                    </div>
                </div>
            <?php endforeach; ?>
        </section>
    <?php endif; ?>

</main>

</body>
</html>
