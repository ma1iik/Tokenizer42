# Tokenizer42 (Sepolia ERC-20 Smart Contract)

A fixed-supply, immutable ERC-20 token smart contract deployed on the Ethereum Sepolia testnet. Built with Solidity 0.8.20 and OpenZeppelin contracts, featuring public burn capabilities and zero admin privileges.

![Solidity](https://img.shields.io/badge/Solidity-^0.8.20-blue?logo=solidity&logoColor=white)
![Standard](https://img.shields.io/badge/Standard-ERC--20%20%7C%20OpenZeppelin-orange)
![Network](https://img.shields.io/badge/Network-Sepolia%20Testnet-purple)
![License](https://img.shields.io/badge/License-MIT-green)

---

## Overview

`Token42` is a decentralized ERC-20 token built with a fixed supply of **1,000,000 $42$ tokens**. Upon deployment, the entire token supply is minted directly to the deployer address. The contract has no administrative functions, no owner privileges, and no minting capability post-deployment.

---

## Tokenomics & Technical Specifications

```text
Deployer Wallet ---> Initial Mint (1,000,000 $42) ---> ERC-20 Transfers / Public Burn (Total Supply Drops)
```

- **Token Name**: `Token42`
- **Token Symbol**: `42`
- **Decimals**: `18`
- **Initial Supply**: `1,000,000` tokens ($1,000,000 \times 10^{18}$ wei)
- **Deployed Contract Address**: [`0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C`](https://sepolia.etherscan.io/address/0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C)

### Key Features
1. **Trustless Fixed Supply**: All tokens are generated once during constructor execution. No additional tokens can ever be minted.
2. **Burn Mechanism**: Implements a public `burn(uint256 amount)` function allowing any token holder to permanently reduce their balance and decrease total supply.
3. **No Owner Keys**: Contains no `Ownable` modifier or administrative backdoors, guaranteeing immutability.

---

## Smart Contract Code (`code/Token42.sol`)

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Token42 is ERC20 {
    constructor() ERC20("Token42", "42") {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    function burn(uint256 amount) public {
        _burn(msg.sender, amount);
    }
}
```

---

## File Structure

```
.
├── code/
│   └── Token42.sol       # Solidity ERC-20 contract source code
├── deployment/
│   └── README.md         # Deployment & Remix Etherscan verification guide
└── documentation/        # Technical specifications & project notes
```

---

## Deployment & Verification Guide

### Prerequisites
- MetaMask configured for **Sepolia Test Network**.
- Sepolia testnet ETH (via Sepolia Faucet).

### 1. Compilation & Deployment via Remix
1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create `Token42.sol` and paste the source code.
3. Under **Solidity Compiler**, select compiler version `0.8.20` or higher.
4. Under **Deploy & Run Transactions**, select **Injected Provider - MetaMask**.
5. Deploy contract and sign transaction in MetaMask.

### 2. Etherscan Verification
1. Navigate to [Sepolia Etherscan](https://sepolia.etherscan.io/address/0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C#code).
2. Select **Verify and Publish**.
3. Compiler: `Solidity (Single file)`, License: `MIT`.
4. Submit flattened code or source file for verification.

---

## License

Distributed under the MIT License. See `LICENSE` for details.