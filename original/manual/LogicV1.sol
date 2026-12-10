// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LogicV1 {

    uint256 public number;

    function setNumber(uint256 _number) public {
        number = _number;
    }

    function increment() public {
        number += 1;
    }

    function version() public pure returns (string memory) {
        return "Version 1";
    }
}
