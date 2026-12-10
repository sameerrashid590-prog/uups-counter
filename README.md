# UUPS upgradeable counter

Deploy CounterV1. Deploy CounterProxy with the V1 address and your admin address. At the proxy address use the V1 ABI to increment once. Deploy CounterV2 and call upgradeToAndCall(v2, 0x) through the proxy as admin. Switch to the V2 ABI at the same proxy address. doubleCount() should change 1 to 2.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
