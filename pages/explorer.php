
<?php

require_once __DIR__ . '/../config/database.php';

// Récupérer les domaines depuis MySQL
$sql = "SELECT id, name, description FROM domains ORDER BY id ASC";
$stmt = $pdo->query($sql);

$domains = $stmt->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Explorer - WORKSHADOW</title>

    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="explorer-page">

    <section class="explorer-heading">

        <span class="section-label">DÉCOUVERTE</span>

        <h1>
            Explore les domaines
            <span>professionnels.</span>
        </h1>

        <p>
            Découvre différents secteurs, explore leurs métiers
            et trouve celui qui correspond à tes ambitions.
        </p>

    </section>

    <section class="domain-grid">

        <?php foreach ($domains as $domain): ?>

            <article class="domain-card">

                <div class="domain-icon">
                    <?= htmlspecialchars(str_pad($domain['id'], 2, '0', STR_PAD_LEFT)) ?>
                </div>

                <h2>
                    <?= htmlspecialchars($domain['name']) ?>
                </h2>

                <p>
                    <?= htmlspecialchars($domain['description']) ?>
                </p>

                <a href="professions.php?domain_id=<?= (int) $domain['id'] ?>">
                    Découvrir les métiers
                    <span>→</span>
                </a>

            </article>

        <?php endforeach; ?>

    </section>

</main>

</body>
</html>
