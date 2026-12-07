// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {console2} from "forge-std/console2.sol";
import {PoolManager} from "../src/PoolManager.sol";

/// @notice Deploys the Uniswap v4 PoolManager with an explicit protocol fee owner.
/// @dev Upstream v4-periphery's `01_PoolManager.s.sol` passes `address(this)` as the owner. Under
/// `vm.startBroadcast()` that is the script contract, not the deployer, so nobody could ever set the
/// protocol fee controller. This script takes the owner from the `OWNER_ADDRESS` env var instead.
///
/// forge script script/DeployPoolManager.s.sol:DeployPoolManager --rpc-url <RPC_URL> --private-key <KEY> --broadcast
contract DeployPoolManager is Script {
    function run() public returns (PoolManager manager) {
        address owner = vm.envAddress("OWNER_ADDRESS");
        require(owner != address(0), "OWNER_ADDRESS is the zero address");

        vm.startBroadcast();
        manager = new PoolManager(owner);
        vm.stopBroadcast();

        require(manager.owner() == owner, "PoolManager owner mismatch");
        console2.log("PoolManager", address(manager));
        console2.log("Owner", owner);
    }
}
