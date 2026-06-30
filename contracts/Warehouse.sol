// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 5: Порівняння memory і storage =====
contract Warehouse {

    struct Product {
        string name;
        uint quantity;
    }

    Product[] public products;

    function addProduct(string calldata name, uint quantity) external {
        products.push(Product(name, quantity));
    }

    // storage — ref це пряме посилання на products[index]
    // зміна ref.quantity змінює реальний запис у блокчейні
    function updateWithStorage(uint index, uint newQuantity) external {
        require(index < products.length, "Index out of range");
        Product storage ref = products[index];
        ref.quantity = newQuantity; // РЕАЛЬНО змінює products[index]
    }

    // memory — copy це копія структури, зміна copy НЕ змінює products[index]
    // функція демонструє: зміни в memory не зберігаються в storage
    function updateWithMemory(uint index, uint newQuantity) external view returns (uint) {
        require(index < products.length, "Index out of range");
        Product memory copy = products[index]; // копія
        copy.quantity = newQuantity;           // змінюємо копію
        // products[index].quantity — лишається незмінним!
        return copy.quantity; // повертаємо значення копії для демонстрації
    }

    function getProduct(uint index) external view returns (Product memory) {
        require(index < products.length, "Index out of range");
        return products[index];
    }
}
