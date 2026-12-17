
<?php
session_start();
require_once __DIR__ . '/../config/database.php';

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $email = trim($_POST["email"] ?? "");
    $password = $_POST["password"] ?? "";

    $stmt = $pdo->prepare(
        "SELECT id, username, password FROM users WHERE email = ?"
    );
    $stmt->execute([$email]);

    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($user && password_verify($password, $user["password"])) {

        session_regenerate_id(true);

        $_SESSION["user_id"] = $user["id"];
        $_SESSION["username"] = $user["username"];

$destination = $_SESSION['redirect_after_login'] ?? 'explorer.php';

unset($_SESSION['redirect_after_login']);

header("Location: " . $destination);
exit;


    } else {
        $message = "Email ou mot de passe incorrect.";
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - WORKSHADOW</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>

    <main class="auth-page">
        <div class="auth-card">

            <a href="../index.php" class="auth-logo">
                WORK<span>SHADOW</span>
            </a>

            <p class="auth-tagline">SIMULATE. DECIDE. LEARN.</p>

            <h1>Bon retour !</h1>
            <p class="auth-description">
                Connecte-toi pour reprendre ton parcours.
            </p>

            <?php if ($message !== ""): ?>
                <p class="auth-message">
                    <?= htmlspecialchars($message) ?>
                </p>
            <?php endif; ?>

            <form method="POST" class="auth-form">

                <div class="auth-field">
                    <label>Adresse email</label>
                    <input type="email" name="email"
                           placeholder="exemple@email.com" required>
                </div>

                <div class="auth-field">
                    <label>Mot de passe</label>
                    <input type="password" name="password"
                           placeholder="Ton mot de passe" required>
                </div>

                <button type="submit" class="auth-button">
                    Se connecter →
                </button>

            </form>

        </div>
    </main>

</body>
</html>
