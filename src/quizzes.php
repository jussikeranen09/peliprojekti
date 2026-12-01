<?php
session_start();
require_once __DIR__ . '/db.php';

$categoryInput = $_GET['kategoria'] ?? null;
$categoryId = is_string($categoryInput) || is_int($categoryInput)
    ? filter_var($categoryInput, FILTER_VALIDATE_INT)
    : false;
$showCompleted = ($_GET['tehdyt'] ?? '') === '1';
$category = null;
$quizzes = [];
$error = '';
$userId = null;

try {
    $conn = connectDatabase();
    if (isset($_SESSION['kayttajanimi'])) {
        $userStmt = $conn->prepare('SELECT UserID FROM kayttajat WHERE Nimi = :nimi');
        $userStmt->execute(['nimi' => $_SESSION['kayttajanimi']]);
        $userId = $userStmt->fetchColumn();
        if ($userId === false) {
            $userId = null;
        }
    }

    if ($categoryId) {
        $categoryStmt = $conn->prepare('SELECT kategoriaID, aihe FROM Kategoriat WHERE kategoriaID = :id');
        $categoryStmt->execute(['id' => $categoryId]);
        $category = $categoryStmt->fetch(PDO::FETCH_ASSOC) ?: null;
    }

    if ($category) {
        $completedFilter = $showCompleted && $userId !== null
            ? ' AND EXISTS (SELECT 1 FROM VisaTulokset rf WHERE rf.UserID = :filter_user_id AND rf.VisaTunniste = v.VisaTunniste)'
            : '';
        $quizSql =
            'SELECT v.VisaTunniste, v.VisaNimi, v.kysymysMaara,
                    COALESCE(u.Nimi, :unknown_author) AS tekija,
                    ' . ($userId !== null
                ? 'EXISTS (SELECT 1 FROM VisaTulokset r WHERE r.UserID = :user_id AND r.VisaTunniste = v.VisaTunniste)'
                : '0') . ' AS tehty,
                    ' . ($userId !== null
                ? '(SELECT MAX(r.Oikeita) FROM VisaTulokset r WHERE r.UserID = :result_user_id AND r.VisaTunniste = v.VisaTunniste) AS parhaat_oikeat,
                    (SELECT r.Kysymyksia FROM VisaTulokset r WHERE r.UserID = :result_user_id AND r.VisaTunniste = v.VisaTunniste ORDER BY r.Oikeita DESC, r.Tehty DESC LIMIT 1) AS tulos_kysymyksia'
                : 'NULL AS parhaat_oikeat, NULL AS tulos_kysymyksia') . '
             FROM (
                SELECT VisaTunniste, MAX(VisaNimi) AS VisaNimi,
                       MIN(kategoriaID) AS kategoriaID, MIN(OmistajaID) AS OmistajaID,
                       COUNT(*) AS kysymysMaara
                FROM Tietovisat
                WHERE VisaTunniste IS NOT NULL AND OikeaVastaus BETWEEN 1 AND 4
                GROUP BY VisaTunniste
             ) v
             LEFT JOIN kayttajat u ON u.UserID = v.OmistajaID
             WHERE v.kategoriaID = :category_id' . $completedFilter . '
             ORDER BY v.VisaNimi';
        $quizStmt = $conn->prepare($quizSql);
        $params = [
            'unknown_author' => 'Tuntematon tekijä',
            'category_id' => $categoryId,
        ];
        if ($userId !== null) {
            $params['user_id'] = $userId;
            $params['result_user_id'] = $userId;
        }
        if ($completedFilter !== '') {
            $params['filter_user_id'] = $userId;
        }
        $quizStmt->execute($params);
        $quizzes = $quizStmt->fetchAll(PDO::FETCH_ASSOC);
    }
} catch (PDOException $e) {
    error_log('Visojen lataus epäonnistui: ' . $e->getMessage());
    $error = 'Visoja ei voitu ladata. Yritä myöhemmin uudelleen.';
}
?>
<!DOCTYPE html>
<html lang="fi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $category ? htmlspecialchars($category['aihe'], ENT_QUOTES, 'UTF-8') . ' | Tietovisat' : 'Visat | Taitaja TietoTesti' ?></title>
    <link rel="stylesheet" href="site.css">
</head>
<body>
    <header class="site-header">
        <a class="brand" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <nav class="site-nav" aria-label="Päänavigaatio">
            <a href="index.php">Etusivu</a>
            <a class="nav-current" href="categories.php">Pelaa</a>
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
        <p class="section-kicker">Pelikierros / 02</p>
        <?php if (!$category): ?>
            <h1>Kategoriaa ei löytynyt</h1>
            <p class="game-menu-intro">Valitse ensin kategoria pelivalikosta.</p>
            <a class="button button-primary" href="categories.php">Valitse kategoria</a>
        <?php else: ?>
            <a class="back-link" href="categories.php">← Kaikki kategoriat</a>
            <h1><?= htmlspecialchars($category['aihe'], ENT_QUOTES, 'UTF-8') ?>: valitse visa</h1>
            <p class="game-menu-intro">Valitse visa ja vastaa kaikkiin sen kysymyksiin.</p>

            <?php if ($userId !== null): ?>
                <nav class="quiz-filter" aria-label="Visojen suodatus">
                    <a class="<?= !$showCompleted ? 'filter-current' : '' ?>" href="quizzes.php?kategoria=<?= (int) $categoryId ?>">Kaikki visat</a>
                    <a class="<?= $showCompleted ? 'filter-current' : '' ?>" href="quizzes.php?kategoria=<?= (int) $categoryId ?>&tehdyt=1">Olen pelannut</a>
                </nav>
            <?php endif; ?>

            <?php if ($error !== ''): ?>
                <p class="form-message" role="alert"><?= htmlspecialchars($error, ENT_QUOTES, 'UTF-8') ?></p>
            <?php elseif ($quizzes === []): ?>
                <p class="empty-state">
                    <?= $showCompleted ? 'Et ole vielä pelannut tämän kategorian visoja.' : 'Tässä kategoriassa ei ole vielä pelattavia visoja.' ?>
                </p>
            <?php else: ?>
                <div class="quiz-list">
                    <?php foreach ($quizzes as $quiz): ?>
                        <a class="quiz-card" href="play.php?visa=<?= urlencode($quiz['VisaTunniste']) ?>">
                            <span class="quiz-card-main">
                                <span class="quiz-card-title"><?= htmlspecialchars($quiz['VisaNimi'], ENT_QUOTES, 'UTF-8') ?></span>
                                <span class="quiz-card-meta">
                                    <span>Tekijä: <?= htmlspecialchars($quiz['tekija'], ENT_QUOTES, 'UTF-8') ?></span>
                                    <span><?= (int) $quiz['kysymysMaara'] ?> <?= (int) $quiz['kysymysMaara'] === 1 ? 'kysymys' : 'kysymystä' ?></span>
                                </span>
                            </span>
                            <span class="quiz-card-status">
                                <?php if ((int) $quiz['tehty'] === 1): ?>
                                    <span class="quiz-score"><?= (int) $quiz['parhaat_oikeat'] ?> / <?= (int) $quiz['tulos_kysymyksia'] ?> oikein</span>
                                <?php else: ?>
                                    Aloita
                                <?php endif; ?>
                                <span aria-hidden="true">↗</span>
                            </span>
                        </a>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        <?php endif; ?>
    </main>
    <footer class="site-footer">
        <a class="brand brand-footer" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <p>Valitse visa ja testaa osaamisesi.</p>
        <a href="categories.php">Kategoriavalikkoon ↑</a>
    </footer>
</body>
</html>