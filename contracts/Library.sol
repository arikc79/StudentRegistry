// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 7: Комплексне завдання =====
contract Library {

    struct Book {
        string title;
        string author;
        uint year;
        bool available;
    }

    Book[] public books;

    // calldata — рядки тільки читаються, не копіюються — дешевше по газу
    function addBook(
        string calldata title,
        string calldata author,
        uint year
    ) external {
        books.push(Book(title, author, year, true));
    }

    // view — читає стан; повертає memory-копію структури зі storage
    function getBook(uint index) external view returns (Book memory) {
        require(index < books.length, "Index out of range");
        return books[index];
    }

    // storage-посилання — пряма зміна поля year в блокчейні
    function updateYear(uint index, uint newYear) external {
        require(index < books.length, "Index out of range");
        Book storage ref = books[index];
        ref.year = newYear;
    }

    // storage-посилання — перемикаємо available на протилежне
    function toggleAvailability(uint index) external {
        require(index < books.length, "Index out of range");
        Book storage ref = books[index];
        ref.available = !ref.available;
    }

    // view + pure-like — не змінює стан
    function booksCount() external view returns (uint) {
        return books.length;
    }

    // повертає весь масив через memory
    function getAllBooks() external view returns (Book[] memory) {
        return books;
    }
}
