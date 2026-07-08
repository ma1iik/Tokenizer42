# Documentation — Token42 (42)

This document provides an overview of the Token42 technical implementation, including tokenomics and the functionality of our custom smart contract.

## Technical Implementation
Token42 is built on the Ethereum **ERC-20** standard, utilizing **OpenZeppelin's** security-audited libraries to ensure standard compliance and reliability.

### Key Specifications
* **Decimals**: The contract uses the standard 18 decimal places.
* **Burn Mechanism**: We have implemented a custom `burn(uint256 amount)` function that allows token holders to permanently remove tokens from the total supply.
* **Security**: By inheriting from `ERC20`, the contract benefits from built-in safe math operations and standardized access control for transfers.

## Tokenomics
* **Supply Model**: The token features a fixed initial supply of **1,000,000 42** minted at the moment of deployment to the contract creator's address.
* **Deflationary Capability**: Through the `burn` function, the circulating supply can be reduced over time, allowing for community-driven scarcity.

## Interacting with the Contract
Once the contract is verified on a block explorer, users can interact with the token using the following functions via the **"Write Contract"** tab:
1.  **approve**: Authorizes a third party to spend a specified amount of your tokens.
2.  **transfer**: Sends tokens to another address.
3.  **burn**: Destroys a specified amount of your own tokens.

> **Note on Decimals**: When calling the `burn` or `transfer` functions via Etherscan, remember that the input expects the value in Wei. To burn exactly 1 42, you must enter `1000000000000000000` (1 followed by 18 zeros).