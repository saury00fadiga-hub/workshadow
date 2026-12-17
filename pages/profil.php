
<?php

session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: connexion.php");
    exit;
}

require_once __DIR__ . '/../config/database.php';

$userId = $_SESSION['user_id'];
$message = "";
$typeMessage = "";

$stmt = $pdo->prepare(
    "SELECT username, email, profile_photo, created_at
     FROM users WHERE id = ?"
);
$stmt->execute([$userId]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user) {
    die("Utilisateur introuvable.");
}

// Modifier le nom d'utilisateur
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["update_username"])) {

    $username = trim($_POST["username"] ?? "");

    if ($username === "") {
        $message = "Le nom d'utilisateur est obligatoire.";
        $typeMessage = "error";
    } elseif (strlen($username) > 50) {
        $message = "Le nom d'utilisateur est trop long.";
        $typeMessage = "error";
    } else {
        $stmt = $pdo->prepare(
            "UPDATE users SET username = ? WHERE id = ?"
        );
        $stmt->execute([$username, $userId]);

        $_SESSION["username"] = $username;

        $message = "Nom d'utilisateur modifié avec succès.";
        $typeMessage = "success";
    }
}

// Ajouter ou changer la photo
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["update_photo"])) {

    if (
        isset($_FILES["profile_photo"]) &&
        $_FILES["profile_photo"]["error"] === UPLOAD_ERR_OK
    ) {

        $file = $_FILES["profile_photo"];

        if ($file["size"] > 2 * 1024 * 1024) {
            $message = "La photo ne doit pas dépasser 2 Mo.";
            $typeMessage = "error";
        } else {

            $finfo = new finfo(FILEINFO_MIME_TYPE);
            $mime = $finfo->file($file["tmp_name"]);

            $typesAutorises = [
                "image/jpeg" => "jpg",
                "image/png" => "png",
                "image/webp" => "webp"
            ];

            if (!isset($typesAutorises[$mime])) {
                $message = "Format non accepté. Utilise JPG, PNG ou WEBP.";
                $typeMessage = "error";
            } else {

                $dossier = __DIR__ . "/../uploads/profiles/";

                if (!is_dir($dossier)) {
                    mkdir($dossier, 0755, true);
                }

                $nomFichier = bin2hex(random_bytes(16)) . "." . $typesAutorises[$mime];
                $chemin = $dossier . $nomFichier;

                if (move_uploaded_file($file["tmp_name"], $chemin)) {

                    if (!empty($user["profile_photo"])) {
                        $anciennePhoto = $dossier . basename($user["profile_photo"]);

                        if (is_file($anciennePhoto)) {
                            unlink($anciennePhoto);
                        }
                    }

                    $stmt = $pdo->prepare(
                        "UPDATE users SET profile_photo = ? WHERE id = ?"
                    );
                    $stmt->execute([$nomFichier, $userId]);

                    $message = "Photo de profil mise à jour.";
                    $typeMessage = "success";

                } else {
                    $message = "Impossible d'enregistrer la photo.";
                    $typeMessage = "error";
                }
            }
        }

    } else {
        $message = "Sélectionne une photo valide.";
        $typeMessage = "error";
    }
}

// Actualiser les informations
$stmt = $pdo->prepare(
    "SELECT username, email, profile_photo, created_at
     FROM users WHERE id = ?"
);
$stmt->execute([$userId]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon profil | WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>

<body>

<?php include __DIR__ . '/_nav.php'; ?>

<main class="profile-page">

    <a href="../index.php" class="back-link">← Retour à l'accueil</a>

    <header class="profile-heading">
        <p>WORKSHADOW / MON ESPACE</p>
        <h1>Mon profil</h1>
        <p>Gère tes informations personnelles.</p>
    </header>

    <?php if ($message !== ""): ?>
        <p class="profile-message <?= $typeMessage ?>">
            <?= htmlspecialchars($message) ?>
        </p>
    <?php endif; ?>

    <section class="profile-card" id="photo">

        <h2>Photo de profil</h2>

        <div class="profile-photo-container">

            <?php if (!empty($user["profile_photo"])): ?>

                <img
                    src="../uploads/profiles/<?= htmlspecialchars($user["profile_photo"]) ?>"
                    alt="Photo de profil"
                    class="profile-photo"
                >

            <?php else: ?>

                <div class="profile-photo-placeholder">
                    <?= htmlspecialchars(strtoupper(substr($user["username"], 0, 1))) ?>
                </div>

            <?php endif; ?>

        </div>

        <form method="POST" enctype="multipart/form-data">

            <input
                type="file"
                name="profile_photo"
                accept="image/jpeg,image/png,image/webp"
                required
            >

            <button type="submit" name="update_photo" class="profile-save-button">
                Changer ma photo
            </button>

        </form>

        <p class="profile-hint">JPG, PNG ou WEBP · 2 Mo maximum.</p>

    </section>

    <section class="profile-card" id="identite">

        <h2>Informations personnelles</h2>

        <form method="POST">

            <label>Nom d'utilisateur</label>

            <input
                type="text"
                name="username"
                value="<?= htmlspecialchars($user["username"]) ?>"
                maxlength="50"
                required
            >

            <button type="submit" name="update_username" class="profile-save-button">
                Enregistrer les modifications
            </button>

        </form>

        <div class="profile-information">
            <span>Adresse email</span>
            <strong><?= htmlspecialchars($user["email"]) ?></strong>
        </div>

        <div class="profile-information">
            <span>Membre depuis</span>
            <strong><?= date("d/m/Y", strtotime($user["created_at"])) ?></strong>
        </div>

    </section>

</main>

</body>
</html>
