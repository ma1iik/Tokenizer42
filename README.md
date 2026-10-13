# Tokenizer: Token42 (42)

Token42 is an ERC-20 token on the Sepolia testnet. It's built on OpenZeppelin's ERC20 contract, with one extra function to burn tokens.

| | |
|---|---|
| Name | Token42 |
| Symbol | 42 |
| Initial supply | 1,000,000 tokens, minted at deployment |
| Standard | ERC-20 |
| Network | Sepolia |
| Deployed with | Remix IDE |

Contract address: `0xa68D7dCd1a10604E9D84cac79F3ebCA7f96cEC57`  
Etherscan: https://sepolia.etherscan.io/token/0xa68D7dCd1a10604E9D84cac79F3ebCA7f96cEC57

## Why these choices
- **Ethereum / ERC-20**: it's the most battle-tested token standard there is, and every wallet and explorer already understands it. The subject's partner chain is BNB Chain (BEP-20), which is EVM-compatible and uses the same interface, so this exact contract would deploy there unchanged. I went with Ethereum because its testnet, explorer and tooling have the most documentation, and Solana or other non-EVM chains would have meant a different language and toolchain for the same result.
- **Solidity**: it's the language EVM chains run, OpenZeppelin is written in it, and Remix and Etherscan verification are built around it. Vyper exists, but then I'd be writing ERC-20 from scratch instead of inheriting an audited one.
- **OpenZeppelin**: no point rewriting code that's been audited a thousand times. I inherit their ERC20 and only add what I need.
- **Sepolia**: it's a testnet, so the ETH comes free from faucets (although I had to mine it) and no real money is involved, which is what the subject asks for.
- **Remix**: I can deploy straight from the browser without setting up a local toolchain for a single contract.
- **No owner, no admin**: the whole supply is minted once at deployment. Nobody, me included, can mint more or touch anyone's balance, so there's no privileged key to steal or abuse.

## Quick demonstration
1. On Etherscan, check your balance and the total supply.
2. Transfer 42 tokens to another address.
3. Call `burn(amount)` to destroy tokens from your balance. For example, burn 1 token from Contract > Write Contract > burn, then check that the total supply went down.

## Bonus: multisig
`MultiSig42` is a 2-of-3 multisignature vault that holds Token42. Tokens in it can only be sent out once two of the three owners confirm the transfer.

MultiSig42 address: `0x58912b6366d7436148A88F9aAd9335a47F363B59` (Sepolia)  
Etherscan: https://sepolia.etherscan.io/address/0x58912b6366d7436148A88F9aAd9335a47F363B59

- **A vault instead of an owner on the token**: Token42 stays ownerless. The multisig is just an address that holds tokens, so the "no privileged key" choice above still holds.
- **Token-only**: the contract can do exactly one thing, send Token42, which keeps it short and easy to review.

Details and demo steps are in `documentation/MULTISIG.md`.

## Project structure
- `/code`: the Solidity source (`Token42.sol`, plus `MultiSig42.sol` for the bonus).
- `/deployment`: how the contracts were deployed and verified, the network, and the addresses.
- `/documentation`: how the token works, its tokenomics, and how to use it.
