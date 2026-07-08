# Tokenizer — Token42 (42)

Token42 is an ERC-20 token deployed on the Sepolia testnet. It complies with the standard, leverages OpenZeppelin libraries, and includes a burn function.

- **Name**: Token42
- **Symbol**: 42
- **Initial Supply**: 1,000,000 42 (minted at deployment)
- **Standard**: ERC-20
- **Deployment**: Remix IDE

**Contract Address**: `0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C`  
**Etherscan Link**: https://sepolia.etherscan.io/token/0x71Bff6fFD1d60D91B163Fbd36530Be9C3aF5906C

## Why These Choices
- **Ethereum / ERC-20**: is the most battle tested token standard out there
- **OpenZeppelin**: no point rewriting math that's been audited a thousand times, simply inherit their ERC20 and only add what I need.
- **Sepolia**: it's a testnet, so free ETH from faucets (although i had to mine it) and zero real money involved, exactly what the subject asks for.
- **Remix**: deploy straight from the browser, no local toolchain to set up for a single contract.
- **No owner / no admin**: the whole supply is minted once at deployment and nobody (me included) can mint more or touch anyone's balance, so there's no privileged key to steal or abuse.

## Quick Demonstration
- Check the balance and total supply on Etherscan.
- Transfer 42 tokens to another address.
- Use the `burn(amount)` function to destroy tokens from your balance.

## Example Usage
- Burn 1 42 via Etherscan > Contract > Write Contract > burn.
- Verify the reduction in the total supply.

## Project Structure
- `/code`: Contains the Solidity source code (`Token42.sol`).
- `/deployment`: Contains information regarding the blockchain network and deployed contract address.
- `/documentation`: Provides a brief overview of the token economics and technical implementation.

For more details, please refer to the documentation and the deployment guide.