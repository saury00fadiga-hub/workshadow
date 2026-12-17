<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];
$friendId = isset($_GET['user_id']) ? (int) $_GET['user_id'] : 0;

// Mes amis acceptés, avec le dernier message et les non-lus
$stmt = $pdo->prepare(
    "SELECT u.id, u.username, u.profile_photo,
            (SELECT COUNT(*) FROM messages m
             WHERE m.sender_id = u.id AND m.receiver_id = ? AND m.is_read = 0) AS non_lus,
            (SELECT m.content FROM messages m
             WHERE (m.sender_id = u.id AND m.receiver_id = ?)
                OR (m.sender_id = ? AND m.receiver_id = u.id)
             ORDER BY m.created_at DESC, m.id DESC LIMIT 1) AS dernier_message
     FROM friendships f
     JOIN users u ON u.id = CASE
         WHEN f.requester_id = ? THEN f.addressee_id
         ELSE f.requester_id
     END
     WHERE (f.requester_id = ? OR f.addressee_id = ?)
       AND f.status = 'accepted'
     ORDER BY u.username"
);
$stmt->execute([$currentUserId, $currentUserId, $currentUserId,
                $currentUserId, $currentUserId, $currentUserId]);
$amis = $stmt->fetchAll(PDO::FETCH_ASSOC);

$amiChoisi = null;
$conversation = [];

if ($friendId > 0) {
    // On ne discute qu'avec un ami accepté
    foreach ($amis as $ami) {
        if ((int) $ami['id'] === $friendId) {
            $amiChoisi = $ami;
            break;
        }
    }

    if ($amiChoisi === null) {
        die("Tu ne peux discuter qu'avec tes amis acceptés.");
    }

    // Envoyer un message
    if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['content'])) {
        $content = trim($_POST['content']);

        if ($content !== '') {
            $stmt = $pdo->prepare(
                "INSERT INTO messages (sender_id, receiver_id, content)
                 VALUES (?, ?, ?)"
            );
            $stmt->execute([$currentUserId, $friendId, $content]);
        }

        header("Location: messages.php?user_id=" . $friendId);
        exit;
    }

    // Marquer les messages reçus comme lus
    $stmt = $pdo->prepare(
        "UPDATE messages SET is_read = 1
         WHERE sender_id = ? AND receiver_id = ? AND is_read = 0"
    );
    $stmt->execute([$friendId, $currentUserId]);

    // Historique de la conversation
    $stmt = $pdo->prepare(
        "SELECT sender_id, content, created_at
         FROM messages
         WHERE (sender_id = ? AND receiver_id = ?)
            OR (sender_id = ? AND receiver_id = ?)
         ORDER BY created_at ASC, id ASC"
    );
    $stmt->execute([$currentUserId, $friendId, $friendId, $currentUserId]);
    $conversation = $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function avatarMsg($user) {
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
    <title>Messages | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page">

    <header class="profile-heading">
        <p class="section-label">WORKSHADOW / COMMUNAUTÉ</p>
        <h1>Messages</h1>
        <p>Discute avec tes amis. Seuls tes amis acceptés peuvent t'écrire.</p>
    </header>

    <?php if ($amiChoisi === null): ?>

        <section class="profile-card">
            <?php if (empty($amis)): ?>
                <p class="profile-hint">
                    Tu n'as pas encore d'amis avec qui discuter.
                    Va dans <a href="mes_amis.php">Mes amis</a> pour commencer !
                </p>
            <?php else: ?>
                <?php foreach ($amis as $ami): ?>
                    <a class="friend-row conversation-row" href="messages.php?user_id=<?= (int) $ami['id'] ?>">
                        <span class="ranking-avatar"><?= avatarMsg($ami) ?></span>
                        <span class="ranking-identity">
                            <strong><?= htmlspecialchars($ami['username']) ?></strong>
                            <span>
                                <?= $ami['dernier_message'] !== null
                                    ? htmlspecialchars(mb_strimwidth($ami['dernier_message'], 0, 60, '…'))
                                    : 'Commence la discussion !' ?>
                            </span>
                        </span>
                        <?php if ((int) $ami['non_lus'] > 0): ?>
                            <span class="unread-badge"><?= (int) $ami['non_lus'] ?></span>
                        <?php endif; ?>
                    </a>
                <?php endforeach; ?>
            <?php endif; ?>
        </section>

    <?php else: ?>

        <a href="messages.php" class="back-link">← Toutes les conversations</a>

        <section class="profile-card chat-card">
            <div class="friend-row chat-header">
                <span class="ranking-avatar"><?= avatarMsg($amiChoisi) ?></span>
                <div class="ranking-identity">
                    <a href="profil_public.php?user_id=<?= (int) $amiChoisi['id'] ?>">
                        <?= htmlspecialchars($amiChoisi['username']) ?>
                    </a>
                    <span>Ton ami</span>
                </div>
            </div>

            <div class="chat-messages">
                <?php if (empty($conversation)): ?>
                    <p class="profile-hint">Aucun message pour l'instant. Dis bonjour ! 👋</p>
                <?php else: ?>
                    <?php foreach ($conversation as $msg): ?>
                        <div class="chat-bubble <?= (int) $msg['sender_id'] === $currentUserId ? 'mine' : 'theirs' ?>">
                            <p><?= nl2br(htmlspecialchars($msg['content'])) ?></p>
                            <span><?= date('d/m/Y à H:i', strtotime($msg['created_at'])) ?></span>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>

            <form method="POST" class="chat-form">
                <input type="text" name="content" placeholder="Écris ton message…" maxlength="1000" required autofocus>
                <button type="submit" class="btn-accept">Envoyer</button>
            </form>
        </section>

    <?php endif; ?>

</main>

</body>
</html>
