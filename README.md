# IPT 2 Week 2 Take-Home Lab: Library Catalog in JSON

**Name:** SIBAYAN SHARIMAL C.
**Section:** BSIT-3B

## Part 1: Error Table

| Line | Error | Fix |
|------|-------|-----|
| 3 | Key uses single quotes | `"location"` |
| 9 | `True` is capitalized (JSON booleans are lowercase) | `true` |
| 10 | Leading zero in number `03` | `3` |
| 11 | Trailing comma inside the genres array `"Classic",]` | `["Novel", "Classic"]` |
| 11 | Trailing comma after the last property in the object | Removed the comma after `]` |
| 14 | Key `isbn` has no quotes | `"isbn"` |
| 16 | Comments (`//`) are not allowed in JSON | Removed the comment |
| 18 | Missing comma after `"copies": 2` | `"copies": 2,` |

## Screenshots

### jsonlint result (fixed.json and books.json)
![jsonlint fixed](screenshots/jsonlint-fixed.png)
![jsonlint books](screenshots/jsonlint-books.png)

### catalog.php working
![catalog working](screenshots/catalog-working.png)


### catalog.php working message (after deleting a comma)
![catalog error](screenshots/catalog-error.png)

### Postman: Part 4 (4 requests, with status code and Content-Type)
1. `books-api.php`
2. `books-api.php?genre=Poetry`
3. `books-api.php?available=true`
4. `books-api.php?genre=Classic&available=true`

![postman 1](screenshots/postman-1-all.png)
![postman 2](screenshots/postman-2-poetry.png)
![postman 3](screenshots/postman-3-available.png)
![postman 4](screenshots/postman-4-classic-available.png)

### Postman: books-db.php working
![db working](screenshots/postman-5-db.png)

### Postman: books-db.php 500 response (MySQL stopped)
![db 500](screenshots/postman-6-500.png)

## Reflection Questions

1. **Why does `books-api.php` send a `Content-Type: application/json` header, but `catalog.php` does not?**
   `books-api.php` is read by other programs, so the header tells them the response is JSON and should be parsed that way. `catalog.php` returns an HTML page for a browser, and PHP sends `text/html` by default, so no extra header is needed.

2. **In Part 5, why did you have to convert `"1"` to `true` and `"Poetry,Classic"` to an array?**
   MySQL returns every value as a flat string, but the Part 2 data types need a boolean and an array. Without converting, the JSON would have the wrong types, and programs reading it would not be able to treat it the same as the `books-api.php` output.

3. **What would happen to another program reading your API if you forgot `array_values()` after filtering?**
   `array_filter()` keeps the original keys, so gaps appear (for example keys 0 and 3). `json_encode` then outputs `books` as an object with numbered keys instead of an array, which breaks programs that expect a list.
