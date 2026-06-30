// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 6: Типи функцій =====
contract Rectangle {

    // pure — не читає і не змінює стан; всі обчислення лише на параметрах
    // public — доступна і ззовні, і зсередини контракту
    function area(uint width, uint height) public pure returns (uint) {
        return width * height;
    }

    function perimeter(uint width, uint height) public pure returns (uint) {
        return 2 * (width + height);
    }

    function isSquare(uint width, uint height) public pure returns (bool) {
        return width == height;
    }

    // Демонстрація internal — викликається лише з цього контракту або дочірніх
    function _validate(uint width, uint height) internal pure returns (bool) {
        return width > 0 && height > 0;
    }

    // public, використовує internal-функцію
    function describe(uint width, uint height) public pure returns (
        uint _area,
        uint _perimeter,
        bool _isSquare,
        bool _isValid
    ) {
        _isValid    = _validate(width, height);
        _area       = area(width, height);
        _perimeter  = perimeter(width, height);
        _isSquare   = isSquare(width, height);
    }
}
