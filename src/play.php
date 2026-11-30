<?php
session_start();
require_once __DIR__ . '/db.php';

if (empty($_SESSION['csrf'])) {
    $_SESSION['csrf'] = bin2hex(random_bytes(32));
}

$quizToken = $_GET['visa'] ?? $_POST['visa'] ?? '';
$questions = [];
$quizName = '';
$categoryName = '';
$message = '';
$result = null;
$submittedAnswers = [];

if (!is_string($quizToken) || preg_match('/^[a-f0-9]{32}$/', $quizToken) !== 1) {
    http_response_code(404);
    $message = 'Visa ei löytynyt. Valitse visa pelivalikosta.';
} else {
    try {
        $conn = connectDatabase();
        $stmt = $conn->prepare(
            'SELECT t.visaID, t.VisaNimi, t.Kysymys, t.kategoriaID, t.Vastaus1, t.Vastaus2,
                    t.Vastaus3, t.Vastaus4, t.OikeaVastaus, k.aihe AS kategoria
             FROM Tietovisat t
             JOIN Kategoriat k ON k.kategoriaID = t.kategoriaID
             WHERE t.VisaTunniste = :visa_tunniste
             ORDER BY t.visaID'
        );
        $stmt->execute(['visa_tunniste' => $quizToken]);
        $questions = $stmt->fetchAll(PDO::FETCH_ASSOC);

        if ($questions === [] || count(array_filter($questions, static fn ($question) => $question['OikeaVastaus'] === null)) > 0) {
            http_response_code(404);
            $message = 'Tätä visaa ei löytynyt tai sitä ei voi pelata.';
            $questions = [];
        } else {
            $quizName = $questions[0]['VisaNimi'];
            $categoryName = $questions[0]['kategoria'];
        }

        if ($_SERVER['REQUEST_METHOD'] === 'POST' && $questions !== []) {
            $csrf = $_POST['csrf'] ?? '';
            $postedToken = $_POST['visa'] ?? '';
            $postedAnswers = $_POST['vastaukset'] ?? [];

            if (!is_string($csrf) || !hash_equals($_SESSION['csrf'], $csrf)
                || !is_string($postedToken) || !hash_equals($quizToken, $postedToken)) {
                $message = 'Istunto vanhentui. Päivitä sivu ja yritä uudelleen.';
            } elseif (!is_array($postedAnswers)) {
                $message = 'Valitse vastaus jokaiseen kysymykseen.';
            } else {
                $validAnswers = true;
                $correctCount = 0;
                foreach ($questions as $question) {
                    $questionId = (string) $question['visaID'];
                    $answer = filter_var($postedAnswers[$questionId] ?? null, FILTER_VALIDATE_INT);
                    if (!in_array($answer, [1, 2, 3, 4], true)) {
                        $validAnswers = false;
                        break;
                    }
                    $submittedAnswers[$questionId] = $answer;
                    if ($answer === (int) $question['OikeaVastaus']) {
                        $correctCount++;
                    }
                }

                if (!$validAnswers) {
                    $message = 'Valitse vastaus jokaiseen kysymykseen ennen tuloksen tarkistamista.';
                } else {
                    $result = ['correct' => $correctCount, 'total' => count($questions)];
                    if (isset($_SESSION['kayttajanimi'])) {
                        $userStmt = $conn->prepare('SELECT UserID FROM kayttajat WHERE Nimi = :nimi');
                        $userStmt->execute(['nimi' => $_SESSION['kayttajanimi']]);
                        $userId = $userStmt->fetchColumn();
                        if ($userId !== false) {
                            $saveResult = $conn->prepare(
                                'INSERT INTO VisaTulokset (UserID, VisaTunniste, Oikeita, Kysymyksia)
                                 VALUES (:user_id, :visa_tunniste, :oikeita, :kysymyksia)'
                            );
                            $saveResult->execute([
                                'user_id' => $userId,
                                'visa_tunniste' => $quizToken,
                                'oikeita' => $correctCount,
                                'kysymyksia' => count($questions),
                            ]);
                        }
                    }
                }
            }
        }
    } catch (PDOException $e) {
        error_log('Visan lataus tai tuloksen tallennus epäonnistui: ' . $e->getMessage());
        $message = 'Peliä ei voitu ladata. Yritä myöhemmin uudelleen.';
        $questions = [];
        $result = null;
    }
}
?>
<!DOCTYPE html>
<html lang="fi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $quizName !== '' ? htmlspecialchars($quizName, ENT_QUOTES, 'UTF-8') : 'Tietovisa' ?> | Taitaja TietoTesti</title>
    <link rel="stylesheet" href="site.css">
</head>
<body>
    <header class="site-header">
        <a class="brand" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <nav class="site-nav" aria-label="Päänavigaatio">
            <a href="index.php">Etusivu</a>
            <a href="categories.php">Pelaa</a>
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
    <main class="play-main">
        <?php if ($quizName !== ''): ?>
            <p class="section-kicker"><?= htmlspecialchars($categoryName, ENT_QUOTES, 'UTF-8') ?> / Tietovisa</p>
            <h1><?= htmlspecialchars($quizName, ENT_QUOTES, 'UTF-8') ?></h1>
            <p class="game-menu-intro"><?= count($questions) ?> kysymystä. Valitse yksi vastaus jokaiseen.</p>
        <?php endif; ?>

        <?php if ($message !== ''): ?>
            <p class="form-message" role="alert"><?= htmlspecialchars($message, ENT_QUOTES, 'UTF-8') ?></p>
        <?php endif; ?>

        <?php if ($result !== null): ?>
            <section class="game-result" aria-labelledby="result-title">
                <p class="section-kicker">Kierros valmis</p>
                <h2 id="result-title">Sait <?= (int) $result['correct'] ?> / <?= (int) $result['total'] ?> oikein</h2>
                <p><?= $result['correct'] === $result['total'] ? 'Hienosti tehty, kaikki oikein!' : 'Tarkista vastaukset ja kertaa tarvittaessa.' ?></p>
            </section>
            <section class="answer-review" aria-labelledby="review-title">
                <h2 id="review-title">Oikeat vastaukset</h2>
                <ol>
                    <?php foreach ($questions as $question): ?>
                        <li class="review-question">
                            <h3><?= htmlspecialchars($question['Kysymys'], ENT_QUOTES, 'UTF-8') ?></h3>
                            <p class="review-answer">
                                Oikea vastaus: <strong><?= htmlspecialchars($question['Vastaus' . (int) $question['OikeaVastaus']], ENT_QUOTES, 'UTF-8') ?></strong>
                            </p>
                            <?php if (($submittedAnswers[(string) $question['visaID']] ?? null) !== (int) $question['OikeaVastaus']): ?>
                                <p class="review-your-answer">Sinun vastauksesi: <?= htmlspecialchars($question['Vastaus' . (int) ($submittedAnswers[(string) $question['visaID']] ?? 1)], ENT_QUOTES, 'UTF-8') ?></p>
                            <?php endif; ?>
                        </li>
                    <?php endforeach; ?>
                </ol>
            </section>
            <div class="game-actions">
                <a class="button button-primary" href="quizzes.php?kategoria=<?= (int) $questions[0]['kategoriaID'] ?>">Valitse toinen visa <span aria-hidden="true">↗</span></a>
                <a class="button button-quiet" href="categories.php">Kaikki kategoriat</a>
            </div>
        <?php elseif ($questions !== []): ?>
            <form method="post" class="play-form">
                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf'], ENT_QUOTES, 'UTF-8') ?>">
                <input type="hidden" name="visa" value="<?= htmlspecialchars($quizToken, ENT_QUOTES, 'UTF-8') ?>">
                <?php foreach ($questions as $index => $question): ?>
                    <fieldset class="play-question">
                        <legend><span class="play-question-number"><?= $index + 1 ?></span><?= htmlspecialchars($question['Kysymys'], ENT_QUOTES, 'UTF-8') ?></legend>
                        <div class="play-answers">
                            <?php foreach ([1, 2, 3, 4] as $answerNumber): ?>
                                <?php $answerText = $question['Vastaus' . $answerNumber]; ?>
                                <label class="play-answer <?= ($submittedAnswers[(string) $question['visaID']] ?? null) === $answerNumber ? 'answer-selected' : '' ?>">
                                    <input type="radio" name="vastaukset[<?= (int) $question['visaID'] ?>]" value="<?= $answerNumber ?>" <?= ($submittedAnswers[(string) $question['visaID']] ?? null) === $answerNumber ? 'checked' : '' ?> required>
                                    <span><?= htmlspecialchars($answerText, ENT_QUOTES, 'UTF-8') ?></span>
                                </label>
                            <?php endforeach; ?>
                        </div>
                    </fieldset>
                <?php endforeach; ?>
                <button class="button button-primary" type="submit">Tarkista tulos <span aria-hidden="true">↗</span></button>
            </form>
        <?php endif; ?>
    </main>
    <footer class="site-footer">
        <a class="brand brand-footer" href="index.php"><span class="brand-mark" aria-hidden="true">T</span><span>Taitaja TietoTesti</span></a>
        <p>Yksi kysymys kerrallaan.</p>
        <a href="categories.php">Pelivalikkoon ↑</a>
    </footer>
</body>
</html>