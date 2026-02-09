<?php
$user = null;
$objectUser = null;
$you = null;
$yourObject = null;
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des échanges</title>
</head>
<body>
    <?php foreach ($echanges as $echange) { 
        if ($echange['idProprietaire1'] != 1) {
                $user = $echange['proprietaire1'];
                $objectUser = $echange['nomObjet1'];
                $you = $echange['proprietaire2'];
                $yourObject = $echange['nomObjet2'];
            } else {
                $user = $echange['proprietaire2'];
                $objectUser = $echange['nomObjet2'];
                $you = $echange['proprietaire1'];
                $yourObject = $echange['nomObjet1'];
            } ?>
        <div>
            <h3>Echange avec  : <?= htmlspecialchars($user) ?></h3>
            <p>Echangez votre <?= htmlspecialchars($yourObject) ?> contre son <?= htmlspecialchars($objectUser) ?></p>
            <button>
                <a href="#">Accepter</a>
            </button>
            <button>
                <a href="#">Refuser</a>
            </button>
        </div>
    <?php } ?>
</body>
</html>