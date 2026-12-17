
<?php

require_once __DIR__ . '/../config/database.php';

$profession_id = filter_input(INPUT_GET, 'profession_id', FILTER_VALIDATE_INT);

if (!$profession_id) {
    die("Métier invalide.");
}

$sql = "
    SELECT
        p.id,
        p.name,
        p.description,
        d.name AS domain_name,
        pd.missions,
        pd.skills,
        pd.tools,
        pd.work_environment
    FROM professions p
    JOIN domains d ON p.domain_id = d.id
    LEFT JOIN profession_details pd ON pd.profession_id = p.id
    WHERE p.id = :id
";

$stmt = $pdo->prepare($sql);
$stmt->execute(['id' => $profession_id]);

$profession = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$profession) {
    die("Ce métier n'existe pas.");
}

function afficherListe($texte) {
    if (empty($texte)) {
        echo "<p>Informations à venir.</p>";
        return;
    }

    echo "<p>" . htmlspecialchars($texte) . "</p>";
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($profession['name']) ?> | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>
<?php include __DIR__ . '/_nav.php'; ?>


<main class="fiche-page">

    <a class="back-link" href="javascript:history.back()">
        ← Retour aux métiers
    </a>

    <header class="fiche-heading">
        <p><?= htmlspecialchars($profession['domain_name']) ?></p>

        <h1><?= htmlspecialchars($profession['name']) ?></h1>

        <p><?= htmlspecialchars($profession['description']) ?></p>
    </header>

    <section class="fiche-grid">

        <article class="fiche-card">
            <h2>Missions principales</h2>
            <?php afficherListe($profession['missions']); ?>
        </article>

        <article class="fiche-card">
            <h2>Compétences requises</h2>
            <?php afficherListe($profession['skills']); ?>
        </article>

        <article class="fiche-card">
            <h2>Outils utilisés</h2>
            <?php afficherListe($profession['tools']); ?>
        </article>

        <article class="fiche-card">
            <h2>Environnement de travail</h2>
            <?php afficherListe($profession['work_environment']); ?>
        </article>

    </section>

<div class="fiche-scenarios-link">
    <h2>Envie de passer à la pratique ?</h2>

    <p>
        Découvrez les situations professionnelles
        et testez vos compétences à travers des simulations.
    </p>

    <a href="scenarios.php?profession_id=<?= (int) $profession['id'] ?>">
        Explorer les simulations →
    </a>
</div>

</main>

</body>
</html>
