// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "@openzeppelin/contracts-upgradeable@5.4.0/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable@5.4.0/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable@5.4.0/access/OwnableUpgradeable.sol";

contract CounterV1 is
    Initializable,
    UUPSUpgradeable,
    OwnableUpgradeable
{
    uint256 public number;

    constructor() {
        _disableInitializers();
    }

    function initialize(uint256 _number)
        public initializer
    {
        __Ownable_init(msg.sender);
        __UUPSUpgradeable_init();

        number = _number;
    }

    function setNumber(uint256 _number) public {
        number = _number;
    }

    function increment() public {
        number += 1;
    }

    function version()
        public pure virtual returns (string memory)
    {
        return "Version 1";
    }

    function _authorizeUpgrade(address newImplementation)
        internal override onlyOwner
    {}
}
