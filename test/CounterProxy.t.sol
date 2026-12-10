// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {CounterV1,CounterV2,CounterProxy} from "../src/CounterProxy.sol";

contract UpgradeTest {
    function testUpgradeRetainsState() public {
        CounterProxy proxy = new CounterProxy(address(new CounterV1()),address(this));
        CounterV1 counter = CounterV1(address(proxy));
        counter.increment();
        counter.upgradeToAndCall(address(new CounterV2()), "");
        CounterV2 upgraded = CounterV2(address(proxy));
        require(upgraded.count() == 1);
        upgraded.doubleCount();
        require(upgraded.count() == 2);
    }
}
