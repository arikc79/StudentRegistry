// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 3: Використання memory =====
contract ArrayOperations {

    uint[] public numbers;

    function fillNumbers() external {
        numbers.push(1);
        numbers.push(2);
        numbers.push(3);
        numbers.push(4);
        numbers.push(5);
    }

    // Копіює numbers у memory, змінює копію, повертає її.
    // Оригінальний масив numbers НЕ змінюється — memory це локальна копія.
    function modifiedCopy() external view returns (uint[] memory) {
        uint[] memory copy = numbers; // копія в пам'яті (не посилання)
        for (uint i = 0; i < copy.length; i++) {
            copy[i] = copy[i] * 10;  // змінюємо тільки копію
        }
        return copy;
    }

    // Повертає оригінальний масив — він лишається незмінним
    function getOriginal() external view returns (uint[] memory) {
        return numbers;
    }
}
