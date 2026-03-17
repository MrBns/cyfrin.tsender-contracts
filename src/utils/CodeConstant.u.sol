// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;
import {CommonBase} from "forge-std/Base.sol";

contract CodeConstant is CommonBase {
    uint256 public constant LOCAL_CHAIN_ID = 31337; // anvil chain
}

