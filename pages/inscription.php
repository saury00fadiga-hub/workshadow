
<?php
session_start();
require_once __DIR__ . '/../config/database.php';

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $username = trim($_POST["username"] ?? "");
    $email = trim($_POST["email"] ?? "");
    $password = $_POST["password"] ?? "";

    if ($username === "" || $email === "" || $password === "") {
        $message = "Tous les champs sont obligatoires.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = "Adresse email invalide.";
    } elseif (strlen($password) < 8) {
        $message = "Le mot de passe doit contenir au moins 8 caractères.";
    } else {
        $check = $pdo->prepare(
            "SELECT id FROM users WHERE email = ?"
        );
        $check->execute([$email]);

        if ($check->fetch()) {
            $message = "Cette adresse email est déjà utilisée.";
        } else {
            $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

            $sql = "INSERT INTO users (username, email, password)
                    VALUES (?, ?, ?)";

            $stmt = $pdo->prepare($sql);
            $stmt->execute([
                $username,
                $email,
                $hashedPassword
            ]);

            // Connexion automatique + redirection vers l'accueil
            session_regenerate_id(true);
            $_SESSION['user_id'] = (int) $pdo->lastInsertId();
            $_SESSION['username'] = $username;

            header("Location: ../index.php");
            exit;
        }
    }
}
?>


<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

    <main class="auth-page">

        <div class="auth-card">

            <a href="../index.php" class="auth-logo">WORK<span>SHADOW</span></a>

            <p class="auth-tagline">SIMULATE. DECIDE. LEARN.</p>

            <h1>Créer un compte</h1>
            <p class="auth-description">
                Rejoins WORKSHADOW et commence ton parcours.
            </p>

            <?php if ($message !== ""): ?>
                <p class="auth-message">
                    <?= htmlspecialchars($message) ?>
                </p>
            <?php endif; ?>

            <form method="POST" class="auth-form">

                <div class="auth-field">
                    <label>Nom d'utilisateur</label>
                    <input type="text" name="username"
                           placeholder="Ton nom d'utilisateur" required>
                </div>

                <div class="auth-field">
                    <label>Adresse email</label>
                    <input type="email" name="email"
                           placeholder="exemple@email.com" required>
                </div>

                <div class="auth-field">
                    <label>Mot de passe</label>
                    <input type="password" name="password"
                           placeholder="8 caractères minimum"
                           minlength="8" required>
                </div>

                <button type="submit" class="auth-button">
                    Créer mon compte →
                </button>

            </form>

        </div>

    </main>

</body>
</html>
