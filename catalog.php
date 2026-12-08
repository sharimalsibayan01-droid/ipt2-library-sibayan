<?php
$json = file_get_contents('books.json');
$data = json_decode($json, true);

if ($data === null) {
    die('Invalid JSON: ' . htmlspecialchars(json_last_error_msg()));
}

$totalCopies = 0;
$availableBooks = 0;
?>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>SLCB Library Catalog</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #999; padding: 8px; text-align: left; }
    th { background: #1f4e79; color: #fff; }
    small { color: #666; }
  </style>
</head>
<body>
  <h1><?= htmlspecialchars($data['library']) ?> Catalog</h1>
  <table>
    <tr>
      <th>Title</th><th>Author</th><th>Year</th>
      <th>Genres</th><th>Shelf</th><th>Status</th>
    </tr>
    <?php foreach ($data['books'] as $b):
        $totalCopies += $b['copies'];
        if ($b['available']) { $availableBooks++; }
    ?>
    <tr>
      <td>
        <?= htmlspecialchars($b['title']) ?>
        <?php if ($b['subtitle'] !== null): ?>
          <br><small><?= htmlspecialchars($b['subtitle']) ?></small>
        <?php endif; ?>
      </td>
      <td><?= htmlspecialchars($b['author']) ?></td>
      <td><?= htmlspecialchars($b['year']) ?></td>
      <td><?= htmlspecialchars(implode(', ', $b['genres'])) ?></td>
      <td>Floor <?= htmlspecialchars($b['shelf']['floor']) ?> &middot; <?= htmlspecialchars($b['shelf']['section']) ?></td>
      <td><?= $b['available'] ? 'Available' : 'Borrowed' ?></td>
    </tr>
    <?php endforeach; ?>
  </table>
  <p><strong>Total copies:</strong> <?= $totalCopies ?></p>
  <p><strong>Available books:</strong> <?= $availableBooks ?></p>
</body>
</html>