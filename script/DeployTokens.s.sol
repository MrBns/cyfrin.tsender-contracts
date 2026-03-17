// SPDX-License-Identifier: UNKNOWN
pragma solidity ^0.8.25;
import {Script} from "forge-std/Script.sol";
import {USDT, BNSD} from "../src/contracts/tokens/USDT.sol";

contract DeployTokens is Script {
    address constant INITIAL_SUPPLY_1 = 0x70997970C51812dc3A010C7d01b50e0d17dc79C8;
    address constant INITIAL_SUPPLY_2 = 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC;
    address constant INITIAL_SUPPLY_3 = 0x90F79bf6EB2c4f870365E785982E1f101E93b906;
    address constant INITIAL_SUPPLY_4 = 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65;

    function run() external {
        address[4] memory allIninitalSupply = [INITIAL_SUPPLY_1, INITIAL_SUPPLY_2, INITIAL_SUPPLY_3, INITIAL_SUPPLY_4];

        vm.startBroadcast();
        USDT usdt = new USDT();
        BNSD bnsd = new BNSD();

        for (uint256 i; i < allIninitalSupply.length; i++) {
            address to = allIninitalSupply[i];
            usdt.transfer(to, 1_000e18);
            bnsd.transfer(to, 1_000e18);
        }

        vm.stopBroadcast();
    }
}
