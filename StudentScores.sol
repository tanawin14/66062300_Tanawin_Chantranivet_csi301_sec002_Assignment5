
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract StudentScores {

    struct Student {
        string name;
        uint256 score;
    }

    mapping(address => Student) public students;

    function addStudent(
        address _studentAddress,
        string memory _name,
        uint256 _score
    ) public {
        students[_studentAddress] = Student(_name, _score);
    }

    function getStudent(address _studentAddress)
        public
        view
        returns (string memory, uint256)
    {
        Student memory student = students[_studentAddress];

        return (student.name, student.score);
    }
}
