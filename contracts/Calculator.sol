// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 4: Використання calldata =====
contract Calculator {

    // calldata — масив приходить ззовні, не копіюється в пам'ять
    // pure — не читає і не змінює стан контракту
    // external — викликається лише ззовні (+ calldata тут обов'язковий)
    function sumArray(uint[] calldata arr) external pure returns (uint) {
        uint total = 0;
        for (uint i = 0; i < arr.length; i++) {
            total += arr[i];
        }
        return total;
    }
}
