// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

import {Script} from "forge-std/Script.sol";
import {CodeConstant} from "../src/utils/CodeConstant.u.sol";
import {MockUSDT} from "../src/contracts/mocks/MockUSDT.sol";

contract HelperConfig is Script, CodeConstant {
    /// @dev Network based config. inclueded properties may vary per network.
    struct NetwrokConfig {
        address usdtToken;
    }

    NetwrokConfig public localNetworkConfig;

    mapping(uint256 networkId => NetwrokConfig config) public networkConfigs;

    constructor() {
        networkConfigs[LOCAL_CHAIN_ID] = getOrCreateAnvilEthConfig();
    }

    function getOrCreateAnvilEthConfig() public returns (NetwrokConfig memory) {
        vm.startBroadcast();
        MockUSDT usdtToken = new MockUSDT();
        vm.stopBroadcast();

        return NetwrokConfig({usdtToken: address(usdtToken)});
    }
}

