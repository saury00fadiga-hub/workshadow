<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$currentUserId = (int) $_SESSION['user_id'];

// Amis acceptés
$stmt = $pdo->prepare(
    "SELECT u.id, u.username, u.profile_photo
     FROM friendships f
     JOIN users u ON u.id = IF(f.requester_id = ?, f.addressee_id, f.requester_id)
     WHERE (f.requester_id = ? OR f.addressee_id = ?)
       AND f.status = 'accepted'
     ORDER BY u.username"
);
$stmt->execute([$currentUserId, $currentUserId, $currentUserId]);
$amis = $stmt->fetchAll(PDO::FETCH_ASSOC);
$amiIds = array_map(fn($a) => (int) $a['id'], $amis);

// Créer un défi
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['ami_id'], $_POST['scenario_id'])) {
    $amiId = (int) $_POST['ami_id'];
    $scenarioId = (int) $_POST['scenario_id'];

    if (in_array($amiId, $amiIds, true)) {
        $stmt = $pdo->prepare("SELECT title FROM scenarios WHERE id = ?");
        $stmt->execute([$scenarioId]);
        $titre = $stmt->fetchColumn();

        if ($titre) {
            $stmt = $pdo->prepare(
                "INSERT INTO challenges (challenger_id, challenged_id, scenario_id)
                 VALUES (?, ?, ?)"
            );
            $stmt->execute([$currentUserId, $amiId, $scenarioId]);

            // Message automatique dans la discussion
            $stmt = $pdo->prepare(
                "INSERT INTO messages (sender_id, receiver_id, content) VALUES (?, ?, ?)"
            );
            $stmt->execute([
                $currentUserId,
                $amiId,
                "Je te défie sur le scénario « " . $titre . " » ! Va dans Amis → Défis pour relever le défi. Que le meilleur gagne !"
            ]);
        }
    }

    header("Location: defis.php");
    exit;
}

// Tous mes défis
$stmt = $pdo->prepare(
    "SELECT c.*, s.title AS scenario_title, p.name AS profession,
            uc.username AS challenger_name, ud.username AS challenged_name
     FROM challenges c
     JOIN scenarios s ON s.id = c.scenario_id
     JOIN professions p ON p.id = s.profession_id
     JOIN users uc ON uc.id = c.challenger_id
     JOIN users ud ON ud.id = c.challenged_id
     WHERE c.challenger_id = ? OR c.challenged_id = ?
     ORDER BY c.created_at DESC"
);
$stmt->execute([$currentUserId, $currentUserId]);
$defis = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Scénarios proposables (premier de chaque métier + ceux déjà débloqués par moi)
$stmt = $pdo->query(
    "SELECT s.id, s.title, s.difficulty, p.name AS profession
     FROM scenarios s
     JOIN professions p ON p.id = s.profession_id
     ORDER BY p.name, FIELD(s.difficulty, 'Débutant', 'Intermédiaire', 'Avancé'), s.id"
);
$scenarios = $stmt->fetchAll(PDO::FETCH_ASSOC);

$amiPreselectionne = filter_input(INPUT_GET, 'ami', FILTER_VALIDATE_INT);

function etatDefi($defi, $currentUserId) {
    $jeSuisChallenger = (int) $defi['challenger_id'] === $currentUserId;
    $monScore = $jeSuisChallenger ? $defi['challenger_score'] : $defi['challenged_score'];
    $sonScore = $jeSuisChallenger ? $defi['challenged_score'] : $defi['challenger_score'];

    if ($monScore !== null && $sonScore !== null) {
        if ((int) $monScore > (int) $sonScore) return ['termine', 'Victoire !'];
        if ((int) $monScore < (int) $sonScore) return ['termine', 'Défaite'];
        return ['termine', 'Égalité'];
    }
    if ($monScore === null) return ['a_jouer', 'À toi de jouer'];
    return ['attente', 'En attente de ton ami'];
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Défis | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page feed-page">

    <a href="mes_amis.php" class="back-link">← Mes amis</a>

    <header class="profile-heading">
        <p class="section-label">WORKSHADOW / DÉFIS</p>
        <h1>Défis entre amis</h1>
        <p>Choisis un ami et un scénario. Vous jouez tous les deux, le meilleur score gagne !</p>
    </header>

    <section class="profile-card">
        <h2>Lancer un défi</h2>
        <?php if (empty($amis)): ?>
            <p class="profile-hint">Ajoute d'abord des amis pour pouvoir les défier.</p>
        <?php else: ?>
            <form method="POST" class="challenge-form">
                <label>
                    Ami à défier
                    <select name="ami_id" required>
                        <?php foreach ($amis as $ami): ?>
                            <option value="<?= (int) $ami['id'] ?>"
                                <?= $amiPreselectionne === (int) $ami['id'] ? 'selected' : '' ?>>
                                <?= htmlspecialchars($ami['username']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </label>
                <label>
                    Scénario
                    <select name="scenario_id" required>
                        <?php foreach ($scenarios as $scenario): ?>
                            <option value="<?= (int) $scenario['id'] ?>">
                                <?= htmlspecialchars($scenario['profession']) ?> — <?= htmlspecialchars($scenario['title']) ?> (<?= htmlspecialchars($scenario['difficulty']) ?>)
                            </option>
                        <?php endforeach; ?>
                    </select>
                </label>
                <button type="submit" class="btn-accept">Envoyer le défi</button>
            </form>
        <?php endif; ?>
    </section>

    <?php if (empty($defis)): ?>
        <section class="profile-card">
            <p class="profile-hint">Aucun défi pour l'instant. Lance le premier !</p>
        </section>
    <?php else: ?>
        <?php foreach ($defis as $defi): ?>
            <?php [$etat, $libelle] = etatDefi($defi, $currentUserId); ?>
            <article class="profile-card challenge-card challenge-<?= $etat ?>">
                <span class="scenario-level"><?= htmlspecialchars($defi['profession']) ?></span>
                <h2><?= htmlspecialchars($defi['scenario_title']) ?></h2>
                <p class="challenge-versus">
                    <?= htmlspecialchars($defi['challenger_name']) ?>
                    <strong><?= $defi['challenger_score'] === null ? '?' : (int) $defi['challenger_score'] * 10 ?></strong>
                    —
                    <strong><?= $defi['challenged_score'] === null ? '?' : (int) $defi['challenged_score'] * 10 ?></strong>
                    <?= htmlspecialchars($defi['challenged_name']) ?>
                </p>
                <p class="challenge-state"><?= $libelle ?></p>
                <?php if ($etat === 'a_jouer'): ?>
                    <a class="btn-accept challenge-play"
                       href="simulation.php?scenario_id=<?= (int) $defi['scenario_id'] ?>">
                        Jouer le défi
                    </a>
                <?php endif; ?>
            </article>
        <?php endforeach; ?>
    <?php endif; ?>

</main>

</body>
</html>
