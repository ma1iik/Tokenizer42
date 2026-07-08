// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Token42 is ERC20 {
    // mint 1M tokens to whoever deploys, that's the whole supply
    // no owner, no admin, nobody can mint more later
    constructor() ERC20("Token42", "42") {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    // burn your own tokens, gone forever, total supply drops
    function burn(uint256 amount) public {
        _burn(msg.sender, amount);
    }
}