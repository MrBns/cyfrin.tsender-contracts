// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract USDT is ERC20 {
    uint256 constant INITIAL_SUPPLY = 100_000_000e18;

    constructor() ERC20("USD Thether", "USDT") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}

contract BNSD is ERC20 {
    uint256 constant INITIAL_SUPPLY = 100_000_000e18;

    constructor() ERC20("Binary Sniper Dollar", "BNSD") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}
