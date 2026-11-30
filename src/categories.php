<?php
session_start();
require_once __DIR__ . '/db.php';

$kategoriat = [];
$error = '';

try {
    $conn = connectDatabase();
    $stmt = $conn->query(
        'SELECT k.kategoriaID, k.aihe, COUNT(v.VisaTunniste) AS visaMaara
         FROM Kategoriat k
         LEFT JOIN (
            SELECT VisaTunniste, MIN(kategoriaID) AS kategoriaID
            FROM Tietovisat
            WHERE VisaTunniste IS NOT NULL AND OikeaVastaus BETWEEN 1 AND 4
            GROUP BY VisaTunniste
         ) v ON v.kategoriaID = k.kategoriaID
         GROUP BY k.kategoriaID, k.aihe
         ORDER BY k.aihe'
    );
    $kategoriat = $stmt->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    error_log('Kategorioiden lataus epäonnistui: ' . $e->getMessage());
    $error = 'Kategorioita ei voitu ladata. Yritä myöhemmin uudelleen.';
}
?>
<!DOCTYPE html>
<html lang="fi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Valitse kategoria | Taitaja TietoTesti</title>
    <link rel="stylesheet" href="site.css">
</head>
<body>
    <header class="site-header">
        <a class="brand" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <nav class="site-nav" aria-label="Päänavigaatio">
            <a href="index.php">Etusivu</a>
            <?php if (isset($_SESSION['kayttajanimi'], $_SESSION['rooli'])): ?>
                <a href="account.php">Oma tili</a>
                <?php if ($_SESSION['rooli'] === 'admin'): ?><a href="admin.php">Admin-paneeli</a><?php endif; ?>
                <a class="nav-action" href="logout.php">Kirjaudu ulos</a>
            <?php else: ?>
                <a href="login.php">Kirjaudu</a>
                <a class="nav-action" href="signup.php">Luo tili</a>
            <?php endif; ?>
        </nav>
    </header>
    <main class="game-menu-main">
        <p class="section-kicker">Pelikierros / 01</p>
        <h1>Valitse kerrattava aine</h1>
        <p class="game-menu-intro">Aloita valitsemalla aihe. Seuraavaksi näet kaikki sen valmiit tietovisat.</p>
        <?php if ($error !== ''): ?>
            <p class="form-message" role="alert"><?= htmlspecialchars($error, ENT_QUOTES, 'UTF-8') ?></p>
        <?php elseif ($kategoriat === []): ?>
            <p class="empty-state">Kategorioita ei ole vielä lisätty.</p>
        <?php else: ?>
            <div class="game-category-list">
                <?php foreach ($kategoriat as $index => $kategoria): ?>
                    <a class="game-category-link" href="quizzes.php?kategoria=<?= (int) $kategoria['kategoriaID'] ?>">
                        <span class="game-category-index"><?= str_pad((string) ($index + 1), 2, '0', STR_PAD_LEFT) ?></span>
                        <span class="game-category-name"><?= htmlspecialchars($kategoria['aihe'], ENT_QUOTES, 'UTF-8') ?></span>
                        <span class="game-category-count"><?= (int) $kategoria['visaMaara'] ?> <?= (int) $kategoria['visaMaara'] === 1 ? 'visa' : 'visaa' ?></span>
                        <span class="game-category-arrow" aria-hidden="true">↗</span>
                    </a>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </main>
    <footer class="site-footer">
        <a class="brand brand-footer" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <p>Valitse aine ja testaa osaamisesi.</p>
        <a href="index.php">Etusivulle ↑</a>
    </footer>
</body>
</html>