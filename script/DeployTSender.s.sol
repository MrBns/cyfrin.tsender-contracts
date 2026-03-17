// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;
import {Script} from "forge-std/Script.sol";
import {TSender} from "../src/contracts/TSender.sol";

contract DeployTSender is Script {
    function run() external {
        vm.startBroadcast();
        new TSender();
        vm.stopBroadcast();
    }
}
