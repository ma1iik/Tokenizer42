# Deploying Token42 with Remix

How Token42 was deployed and verified on Sepolia, entirely from the browser.

## Prerequisites
- MetaMask set to the Sepolia network, with some test ETH from a faucet.

## Deployment
1. Open Remix at https://remix.ethereum.org/.
2. Create `Token42.sol` and paste the code from the `code/` folder. Remix fetches `@openzeppelin/contracts` on its own.
3. In the Solidity Compiler tab, pick a version matching the pragma (`^0.8.20`) and compile. Note the exact version shown in the dropdown, including the commit hash, you need it for verification.
4. In the Deploy & Run tab, set Environment to "Injected Provider - MetaMask" and check that it shows chain id 11155111 (Sepolia). Select `Token42` in the contract dropdown, not `ERC20`.
5. Click Deploy and confirm in MetaMask. The contract appears under Deployed Contracts. Copy its address.

## Verification on Etherscan
Etherscan needs the whole source in one file, so flatten it first: in the Remix File Explorer, right-click `Token42.sol` > Flatten. Remix writes `Token42_flattened.sol` next to it, with the OpenZeppelin code inlined.

1. Open the contract on https://sepolia.etherscan.io, Contract tab, "Verify and Publish".
2. Compiler type: Solidity (Single file). Compiler version: the exact one from the Remix dropdown. License: MIT.
3. Paste the contents of `Token42_flattened.sol`. Optimization: No (the Remix default).
4. Submit. After a few seconds the Contract tab shows a green check and the source code.

Do not recompile with different settings between deploying and verifying, or the bytecode will not match.

## Quick tests
In the Deployed Contracts panel of Remix, or in the Write Contract tab on Etherscan:
- `transfer(to, 42000000000000000000)`: send 42 tokens to another address.
- `burn(1000000000000000000)`: destroy 1 token from your balance, then check `totalSupply`.

Contract address: `0xa68D7dCd1a10604E9D84cac79F3ebCA7f96cEC57`

## Bonus: deploying MultiSig42
1. Create three accounts in MetaMask and give each one a little Sepolia ETH.
2. In Remix, create `MultiSig42.sol` with the code from the `code/` folder and compile it with the same compiler version as Token42.
3. Deploy with "Injected Provider - MetaMask" and these constructor arguments:
   - `tokenAddress`: `0xa68D7dCd1a10604E9D84cac79F3ebCA7f96cEC57`
   - `initialOwners`: `["0xD6Aa0585615a5495E29C75345784A6f2744155b7", "0xfda07092F696B1AFE2f463c5F8Ebfaea9B5764c2", "0x86726D288B6111f83F09ed756A3a21BBc97e68c3"]`
   - `confirmationsNeeded`: `2`
4. Verify the same way as Token42, with the flattened `MultiSig42_flattened.sol`. Etherscan reads the ABI-encoded constructor arguments from the deployment transaction and fills them in; check that the field is not empty before submitting.
5. From the account holding the supply, call `transfer` on Token42 to send tokens to the multisig address.

MultiSig42 address: `0x58912b6366d7436148A88F9aAd9335a47F363B59`
