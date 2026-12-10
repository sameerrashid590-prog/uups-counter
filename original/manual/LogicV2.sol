// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LogicV2 {

    uint256 public number;

    function setNumber(uint256 _number) public {
        number = _number;
    }

    function increment() public {
        number += 1;
    }

    function decrement() public {
        number -= 1;
    }

    function double() public {
        number *= 2;
    }

    function version() public pure returns (string memory) {
        return "Version 2";
    }
}
