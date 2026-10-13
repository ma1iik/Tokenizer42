# Token42 documentation

How Token42 works, what its supply looks like, and how to use it.

## Implementation
Token42 is an ERC-20 token. It inherits OpenZeppelin's audited `ERC20` contract, so the standard functions (`transfer`, `approve`, `transferFrom`, `balanceOf`, `allowance`, `totalSupply`) behave exactly as the standard expects. The source is in `code/Token42.sol`.

The contract adds a single function, `burn(uint256 amount)`. It destroys tokens from the caller's own balance and lowers the total supply. Nobody can burn someone else's tokens.

Like most ERC-20 tokens, it uses 18 decimals.

On security, arithmetic is checked: an overflow or an insufficient balance makes the transaction revert instead of wrapping around. Only the holder, or someone the holder approved with `approve`, can move tokens out of an address. There is no owner or admin role.

## Tokenomics
The supply is fixed at 1,000,000 tokens, all minted to the deployer's address when the contract was created. No function can mint more.

The supply can only go down. Any holder can burn their own tokens, and each burn reduces the total supply permanently.

## Using the token
The contract is verified on Sepolia Etherscan, so anyone can use it from the browser. Read Contract shows balances and the total supply without a wallet. Write Contract needs MetaMask connected on Sepolia, plus a little test ETH for gas. The main write functions are:

1. `approve(spender, amount)`: lets another address spend up to `amount` of your tokens.
2. `transfer(to, amount)`: sends tokens to another address.
3. `burn(amount)`: destroys tokens from your own balance.

Etherscan expects amounts in the token's smallest unit, so you have to add the 18 decimals yourself. To burn exactly 1 token, enter `1000000000000000000` (a 1 followed by 18 zeros).

## What happens on bad input
Every invalid call reverts: the transaction is cancelled, nothing in the contract changes, and only the gas is spent. MetaMask simulates the call before you sign and warns "This transaction is likely to fail", and Etherscan shows the decoded error on the failed transaction's page.

| Bad call | Error |
|---|---|
| `transfer` or `burn` for more than you hold | `ERC20InsufficientBalance` |
| `transfer` to the zero address `0x000…000` | `ERC20InvalidReceiver` |
| `transferFrom` for more than the owner approved | `ERC20InsufficientAllowance` |
| Burning someone else's tokens | Not possible: `burn` only takes an amount and always acts on the caller's balance |
| Minting new tokens | Not possible: there is no mint function after the constructor |

These errors come from OpenZeppelin's ERC20 and are the same ones every token built on it uses.

## Deploying your own copy
`deployment/README.md` walks through compiling, deploying and verifying the contract from Remix.
