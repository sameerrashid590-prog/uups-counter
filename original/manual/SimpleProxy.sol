// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleProxy {

    bytes32 private constant IMPLEMENTATION_SLOT =
        bytes32(uint256(keccak256("eip1967.proxy.implementation")) - 1);

    bytes32 private constant ADMIN_SLOT =
        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1);

    constructor(address _implementation) {
        require(_implementation.code.length > 0, "Invalid implementation");

        bytes32 implSlot = IMPLEMENTATION_SLOT;
        bytes32 adminSlot = ADMIN_SLOT;

        assembly {
            sstore(implSlot, _implementation)
            sstore(adminSlot, caller())
        }
    }

    function implementation() public view returns (address impl) {
        bytes32 slot = IMPLEMENTATION_SLOT;

        assembly {
            impl := sload(slot)
        }
    }

    function admin() public view returns (address owner) {
        bytes32 slot = ADMIN_SLOT;

        assembly {
            owner := sload(slot)
        }
    }

    function upgradeTo(address _newImplementation) external {
        require(msg.sender == admin(), "Not authorized");
        require(_newImplementation.code.length > 0, "Invalid implementation");

        bytes32 slot = IMPLEMENTATION_SLOT;

        assembly {
            sstore(slot, _newImplementation)
        }
    }

    fallback() external payable {
        address impl = implementation();

        assembly {
            calldatacopy(0, 0, calldatasize())

            let success := delegatecall(
                gas(),
                impl,
                0,
                calldatasize(),
                0,
                0
            )

            returndatacopy(0, 0, returndatasize())

            switch success
            case 0 {
                revert(0, returndatasize())
            }
            default {
                return(0, returndatasize())
            }
        }
    }
}
