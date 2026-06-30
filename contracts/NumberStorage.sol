// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 2: Використання storage =====
contract NumberStorage {

    uint[] public numbers;

    // Заповнюємо масив кількома числами
    function fillNumbers() external {
        numbers.push(10);
        numbers.push(20);
        numbers.push(30);
        numbers.push(40);
        numbers.push(50);
    }

    // storage-посилання — ref це не копія, а пряме посилання на numbers
    // зміна ref[i] одразу змінює numbers[i] в блокчейні
    function doubleValues() external {
        uint[] storage ref = numbers;
        for (uint i = 0; i < ref.length; i++) {
            ref[i] = ref[i] * 2;
        }
    }

    // Повертає весь масив для перевірки
    function getAll() external view returns (uint[] memory) {
        return numbers;
    }
}
