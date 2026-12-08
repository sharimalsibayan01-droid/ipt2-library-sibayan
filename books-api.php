<?php
header('Content-Type: application/json');

$data = json_decode(file_get_contents('books.json'), true);
$books = $data['books'];

if (isset($_GET['genre']) && $_GET['genre'] !== '') {
    $genre = strtolower($_GET['genre']);
    $books = array_filter($books, function ($b) use ($genre) {
        return in_array($genre, array_map('strtolower', $b['genres']));
    });
}

if (isset($_GET['available'])) {
    $want = ($_GET['available'] === 'true'); // "true" is text, not boolean
    $books = array_filter($books, function ($b) use ($want) {
        return $b['available'] === $want;
    });
}

$books = array_values($books); // keep "books" a JSON array

echo json_encode([
    'count' => count($books),
    'books' => $books
], JSON_PRETTY_PRINT);