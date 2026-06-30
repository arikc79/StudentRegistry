// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ===== ЗАВДАННЯ 1: Робота з параметрами функцій =====
contract StudentRegistry {

    struct Student {
        string name;
        uint age;
    }

    Student[] public students;

    // calldata — рядок приходить ззовні, не копіюємо — економимо газ
    function addStudent(string calldata name, uint age) external {
        students.push(Student(name, age));
    }

    // returns memory — масиви і структури зі storage повертаються через memory
    function getStudent(uint index) external view returns (Student memory) {
        require(index < students.length, "Index out of range");
        return students[index];
    }

    function studentsCount() external view returns (uint) {
        return students.length;
    }
}
