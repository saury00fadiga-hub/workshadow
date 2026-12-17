<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Publier un post (280 caractères max, comme un tweet)
    if (isset($_POST['content'])) {
        $content = trim($_POST['content']);

        if ($content !== '') {
            $stmt = $pdo->prepare(
                "INSERT INTO posts (user_id, content) VALUES (?, ?)"
            );
            $stmt->execute([$currentUserId, mb_substr($content, 0, 280)]);
        }
    }

    // Aimer / ne plus aimer
    if (isset($_POST['like_post_id'])) {
        $postId = (int) $_POST['like_post_id'];

        $stmt = $pdo->prepare(
            "SELECT 1 FROM post_likes WHERE post_id = ? AND user_id = ?"
        );
        $stmt->execute([$postId, $currentUserId]);

        if ($stmt->fetchColumn()) {
            $stmt = $pdo->prepare(
                "DELETE FROM post_likes WHERE post_id = ? AND user_id = ?"
            );
        } else {
            $stmt = $pdo->prepare(
                "INSERT INTO post_likes (post_id, user_id) VALUES (?, ?)"
            );
        }
        $stmt->execute([$postId, $currentUserId]);
    }

    // Republier / annuler la republication
    if (isset($_POST['repost_post_id'])) {
        $postId = (int) $_POST['repost_post_id'];

        $stmt = $pdo->prepare(
            "SELECT 1 FROM post_reposts WHERE post_id = ? AND user_id = ?"
        );
        $stmt->execute([$postId, $currentUserId]);

        if ($stmt->fetchColumn()) {
            $stmt = $pdo->prepare(
                "DELETE FROM post_reposts WHERE post_id = ? AND user_id = ?"
            );
        } else {
            $stmt = $pdo->prepare(
                "INSERT INTO post_reposts (post_id, user_id) VALUES (?, ?)"
            );
        }
        $stmt->execute([$postId, $currentUserId]);
    }

    // Commenter un post
    if (isset($_POST['comment_post_id'], $_POST['comment_content'])) {
        $postId = (int) $_POST['comment_post_id'];
        $content = trim($_POST['comment_content']);

        if ($content !== '') {
            $stmt = $pdo->prepare(
                "INSERT INTO post_comments (post_id, user_id, content) VALUES (?, ?, ?)"
            );
            $stmt->execute([$postId, $currentUserId, mb_substr($content, 0, 280)]);
        }
    }

    // Supprimer son propre commentaire
    if (isset($_POST['delete_comment_id'])) {
        $stmt = $pdo->prepare(
            "DELETE FROM post_comments WHERE id = ? AND user_id = ?"
        );
        $stmt->execute([(int) $_POST['delete_comment_id'], $currentUserId]);
    }

    // Supprimer son propre post (on vérifie d'abord que c'est bien le sien)
    if (isset($_POST['delete_post_id'])) {
        $postId = (int) $_POST['delete_post_id'];

        $stmt = $pdo->prepare(
            "SELECT 1 FROM posts WHERE id = ? AND user_id = ?"
        );
        $stmt->execute([$postId, $currentUserId]);

        if ($stmt->fetchColumn()) {
            $stmt = $pdo->prepare(
                "DELETE FROM post_likes WHERE post_id = ?"
            );
            $stmt->execute([$postId]);

            $stmt = $pdo->prepare(
                "DELETE FROM post_comments WHERE post_id = ?"
            );
            $stmt->execute([$postId]);

            $stmt = $pdo->prepare(
                "DELETE FROM post_reposts WHERE post_id = ?"
            );
            $stmt->execute([$postId]);

            $stmt = $pdo->prepare(
                "DELETE FROM posts WHERE id = ? AND user_id = ?"
            );
            $stmt->execute([$postId, $currentUserId]);
        }
    }

    header("Location: fil.php");
    exit;
}

// Le fil : posts originaux + republications, du plus récent au plus ancien
$stmt = $pdo->prepare(
    "SELECT * FROM (
        SELECT p.id, p.content, p.created_at AS date_fil, p.created_at,
               u.id AS author_id, u.username, u.profile_photo,
               NULL AS reposter_name,
               (SELECT COUNT(*) FROM post_likes pl WHERE pl.post_id = p.id) AS likes,
               (SELECT COUNT(*) FROM post_likes pl
                WHERE pl.post_id = p.id AND pl.user_id = ?) AS je_aime,
               (SELECT COUNT(*) FROM post_reposts pr WHERE pr.post_id = p.id) AS reposts,
               (SELECT COUNT(*) FROM post_comments pc WHERE pc.post_id = p.id) AS commentaires,
               (SELECT COUNT(*) FROM post_reposts pr
                WHERE pr.post_id = p.id AND pr.user_id = ?) AS je_republie
        FROM posts p
        JOIN users u ON u.id = p.user_id

        UNION ALL

        SELECT p.id, p.content, pr.created_at AS date_fil, p.created_at,
               u.id AS author_id, u.username, u.profile_photo,
               ru.username AS reposter_name,
               (SELECT COUNT(*) FROM post_likes pl WHERE pl.post_id = p.id) AS likes,
               (SELECT COUNT(*) FROM post_likes pl
                WHERE pl.post_id = p.id AND pl.user_id = ?) AS je_aime,
               (SELECT COUNT(*) FROM post_reposts pr2 WHERE pr2.post_id = p.id) AS reposts,
               (SELECT COUNT(*) FROM post_comments pc2 WHERE pc2.post_id = p.id) AS commentaires,
               (SELECT COUNT(*) FROM post_reposts pr3
                WHERE pr3.post_id = p.id AND pr3.user_id = ?) AS je_republie
        FROM post_reposts pr
        JOIN posts p ON p.id = pr.post_id
        JOIN users u ON u.id = p.user_id
        JOIN users ru ON ru.id = pr.user_id
    ) AS fil
    ORDER BY date_fil DESC, id DESC
    LIMIT 100"
);
$stmt->execute([$currentUserId, $currentUserId, $currentUserId, $currentUserId]);
$posts = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Commentaires de chaque post affiché
$commentairesParPost = [];
$postIds = array_unique(array_column($posts, 'id'));

if (!empty($postIds)) {
    $placeholders = implode(',', array_fill(0, count($postIds), '?'));
    $stmt = $pdo->prepare(
        "SELECT c.id, c.post_id, c.content, c.created_at,
                u.id AS author_id, u.username, u.profile_photo
         FROM post_comments c
         JOIN users u ON u.id = c.user_id
         WHERE c.post_id IN ($placeholders)
         ORDER BY c.created_at ASC, c.id ASC"
    );
    $stmt->execute(array_values($postIds));

    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $commentaire) {
        $commentairesParPost[(int) $commentaire['post_id']][] = $commentaire;
    }
}

// Icônes SVG propres (pas d'emoji)
$iconeCoeur = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M19.5 12.6 12 20l-7.5-7.4A5 5 0 1 1 12 6.2a5 5 0 1 1 7.5 6.4Z"/></svg>';
$iconeCoeurPlein = '<svg viewBox="0 0 24 24" fill="currentColor" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M19.5 12.6 12 20l-7.5-7.4A5 5 0 1 1 12 6.2a5 5 0 1 1 7.5 6.4Z"/></svg>';
$iconeRepost = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="m17 2 3 3-3 3"/><path d="M20 5H8a4 4 0 0 0-4 4v2"/><path d="m7 22-3-3 3-3"/><path d="M4 19h12a4 4 0 0 0 4-4v-2"/></svg>';
$iconeCommentaire = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.5 8.5 0 0 1-12.4 7.5L3 21l2-5.6A8.5 8.5 0 1 1 21 11.5Z"/></svg>';

function avatarFil($user) {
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
    <title>Fil d'actualité | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page feed-page">

    <header class="profile-heading">
        <p class="section-label">WORKSHADOW / COMMUNAUTÉ</p>
        <h1>Fil d'actualité</h1>
        <p>Partage tes victoires, tes questions, tes objectifs. Tout le monde peut poster !</p>
    </header>

    <section class="profile-card">
        <form method="POST" class="post-form">
            <textarea name="content" maxlength="280" rows="3"
                placeholder="Quoi de neuf, futur pro ?" required></textarea>
            <div class="post-form-footer">
                <span class="profile-hint">280 caractères max</span>
                <button type="submit" class="btn-accept">Publier</button>
            </div>
        </form>
    </section>

    <?php if (empty($posts)): ?>
        <section class="profile-card">
            <p class="profile-hint">Aucun post pour l'instant. Sois le premier à publier ! 🚀</p>
        </section>
    <?php else: ?>
        <?php foreach ($posts as $post): ?>
            <article class="profile-card post-card">
                <?php if (!empty($post['reposter_name'])): ?>
                    <p class="repost-label"><?= htmlspecialchars($post['reposter_name']) ?> a republié</p>
                <?php endif; ?>
                <div class="friend-row post-header">
                    <span class="ranking-avatar"><?= avatarFil($post) ?></span>
                    <div class="ranking-identity">
                        <a href="profil_public.php?user_id=<?= (int) $post['author_id'] ?>">
                            <?= htmlspecialchars($post['username']) ?>
                        </a>
                        <span><?= date('d/m/Y à H:i', strtotime($post['created_at'])) ?></span>
                    </div>
                    <?php if ((int) $post['author_id'] === $currentUserId): ?>
                        <form method="POST" class="friend-actions">
                            <input type="hidden" name="delete_post_id" value="<?= (int) $post['id'] ?>">
                            <button type="submit" class="btn-refuse">Supprimer</button>
                        </form>
                    <?php endif; ?>
                </div>

                <p class="post-content"><?= nl2br(htmlspecialchars($post['content'])) ?></p>

                <div class="post-actions">
                    <form method="POST">
                        <input type="hidden" name="like_post_id" value="<?= (int) $post['id'] ?>">
                        <button type="submit" class="btn-like <?= (int) $post['je_aime'] > 0 ? 'liked' : '' ?>" title="J'aime">
                            <?= (int) $post['je_aime'] > 0 ? $iconeCoeurPlein : $iconeCoeur ?>
                            <?= (int) $post['likes'] ?>
                        </button>
                    </form>
                    <form method="POST">
                        <input type="hidden" name="repost_post_id" value="<?= (int) $post['id'] ?>">
                        <button type="submit" class="btn-like btn-repost <?= (int) $post['je_republie'] > 0 ? 'reposted' : '' ?>" title="Republier">
                            <?= $iconeRepost ?>
                            <?= (int) $post['reposts'] ?>
                        </button>
                    </form>
                    <span class="btn-like btn-comment-count" title="Commentaires">
                        <?= $iconeCommentaire ?>
                        <?= (int) $post['commentaires'] ?>
                    </span>
                </div>

                <?php $commentaires = $commentairesParPost[(int) $post['id']] ?? []; ?>
                <?php if (!empty($commentaires)): ?>
                    <div class="post-comments">
                        <?php foreach ($commentaires as $commentaire): ?>
                            <div class="comment-row">
                                <span class="ranking-avatar comment-avatar"><?= avatarFil($commentaire) ?></span>
                                <div class="comment-body">
                                    <a href="profil_public.php?user_id=<?= (int) $commentaire['author_id'] ?>">
                                        <?= htmlspecialchars($commentaire['username']) ?>
                                    </a>
                                    <span class="comment-date"><?= date('d/m à H:i', strtotime($commentaire['created_at'])) ?></span>
                                    <p><?= nl2br(htmlspecialchars($commentaire['content'])) ?></p>
                                </div>
                                <?php if ((int) $commentaire['author_id'] === $currentUserId): ?>
                                    <form method="POST">
                                        <input type="hidden" name="delete_comment_id" value="<?= (int) $commentaire['id'] ?>">
                                        <button type="submit" class="btn-refuse btn-comment-delete" title="Supprimer">×</button>
                                    </form>
                                <?php endif; ?>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>

                <form method="POST" class="comment-form">
                    <input type="hidden" name="comment_post_id" value="<?= (int) $post['id'] ?>">
                    <input type="text" name="comment_content" maxlength="280"
                        placeholder="Écrire un commentaire..." required>
                    <button type="submit" class="btn-accept">Commenter</button>
                </form>
            </article>
        <?php endforeach; ?>
    <?php endif; ?>

</main>

</body>
</html>
