// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract CounterV1 is UUPSUpgradeable, OwnableUpgradeable {
    uint256 public count;

    constructor() { _disableInitializers(); }
    function initialize(address admin) external initializer {
        __Ownable_init(admin);
        __UUPSUpgradeable_init();
    }
    function increment() external { ++count; }
    function _authorizeUpgrade(address) internal override onlyOwner {}
}
contract CounterV2 is CounterV1 {
    function doubleCount() external { count *= 2; }
}
contract CounterProxy is ERC1967Proxy {
    constructor(address implementation, address admin)
        ERC1967Proxy(implementation, abi.encodeCall(CounterV1.initialize, (admin))) {}
}
