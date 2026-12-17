
<?php

require_once __DIR__ . '/../config/database.php';

// Vérifier que l'identifiant du domaine existe
$domain_id = filter_input(INPUT_GET, 'domain_id', FILTER_VALIDATE_INT);

if (!$domain_id) {
    die("Domaine invalide.");
}

// Récupérer le domaine sélectionné
$sqlDomain = "SELECT id, name, description FROM domains WHERE id = :id";
$stmtDomain = $pdo->prepare($sqlDomain);
$stmtDomain->execute(['id' => $domain_id]);

$domain = $stmtDomain->fetch(PDO::FETCH_ASSOC);

if (!$domain) {
    die("Ce domaine n'existe pas.");
}

// Récupérer les métiers de ce domaine
$sqlProfessions = "
    SELECT id, name, description
    FROM professions
    WHERE domain_id = :domain_id
    ORDER BY id ASC
";

$stmtProfessions = $pdo->prepare($sqlProfessions);
$stmtProfessions->execute(['domain_id' => $domain_id]);

$professions = $stmtProfessions->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Les métiers - WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="professions-page">

    <a href="explorer.php" class="back-link">
        ← Retour aux domaines
    </a>

    <section class="professions-heading">

        <span class="section-label">EXPLORATION DES MÉTIERS</span>

        <h1>
            <?= htmlspecialchars($domain['name']) ?>
        </h1>

        <p>
            <?= htmlspecialchars($domain['description'] ?? '') ?>
        </p>

    </section>

    <section class="profession-grid">

        <?php if (count($professions) > 0): ?>

            <?php foreach ($professions as $profession): ?>

                <article class="profession-card">

                    <div class="profession-number">
                        MÉTIER <?= htmlspecialchars(str_pad($profession['id'], 2, '0', STR_PAD_LEFT)) ?>
                    </div>

                    <h2>
                        <?= htmlspecialchars($profession['name']) ?>
                    </h2>

                    <p>
                        <?= htmlspecialchars($profession['description'] ?? 'Découvre ce métier et ses missions.') ?>
                    </p>

                    <a href="fiche_metier.php?profession_id=<?= (int) $profession['id'] ?>">
    Découvrir ce métier →
</a>

                </article>

            <?php endforeach; ?>

        <?php else: ?>

            <p>Aucun métier n'est encore enregistré dans ce domaine.</p>

        <?php endif; ?>

    </section>

</main>

</body>
</html>
