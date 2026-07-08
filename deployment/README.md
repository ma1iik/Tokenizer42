# Deploying Token42 with Remix

A quick guide to deploy and verify Token42 on Sepolia.

## Prerequisites
- MetaMask configured on the Sepolia network.
- Test ETH (via a Sepolia faucet).

## Deployment
1. **Remix IDE**: https://remix.ethereum.org/.
2. **Create**: Create `Token42.sol` with the code from the `code/` folder.
3. **Compile**: Use compiler version 0.8.34 (or matching your pragma).
4. **Deploy**: Set Environment to "Injected Provider - MetaMask".
5. **Note**: Copy the address of the deployed contract.

## Verification on Etherscan
1. Go to https://sepolia.etherscan.io/address/0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C.
2. Select "Verify and Publish".
3. Parameters:
   - Compiler: Solidity (Single file).
   - Version: 0.8.34 (or matching your pragma).
   - License: MIT.
4. Paste the complete source code (flattened if issues appear).
5. Click "Submit".

Alternatively, you can use the "Contract Verification - Etherscan" plugin directly in Remix.

## Quick Tests
- `transfer()` → Transfer 42 tokens to another address.
- `burn()` → Destroy 42 tokens from your balance.

**Contract Address**: 0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C.