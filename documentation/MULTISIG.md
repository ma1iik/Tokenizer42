# Bonus: MultiSig42

MultiSig42 is a multisignature vault for Token42. Tokens sent to it can only leave when several owners agree, so a single stolen or careless key is not enough to move them.

- **Source**: `code/MultiSig42.sol`
- **Network**: Sepolia
- **Token guarded**: Token42 at `0xa68D7dCd1a10604E9D84cac79F3ebCA7f96cEC57`
- **MultiSig42 address**: `0x58912b6366d7436148A88F9aAd9335a47F363B59`
- **Setup**: 2 confirmations out of 3 owners
- **Owners**:
  - A: `0xD6Aa0585615a5495E29C75345784A6f2744155b7`
  - B: `0xfda07092F696B1AFE2f463c5F8Ebfaea9B5764c2`
  - C: `0x86726D288B6111f83F09ed756A3a21BBc97e68c3`

## How it fits with the mandatory part
Token42 still has no owner and no admin. The multisig gets no special power over the token. It is an address that holds Token42, like a shared treasury, with its own rules about who can spend from it.

The vault is tied to one token address at deployment, and the only thing it can do is send that token. That is how the bonus is adapted to the mandatory part.

## How it works
A payment out of the vault goes through three steps.

1. **Submit**: an owner calls `submitTransfer(recipient, amount)`. This creates a request with an id (0, 1, 2, ...). The submitter's confirmation is counted immediately.
2. **Confirm**: other owners call `confirmTransfer(requestId)`. Each owner can confirm a request only once. An owner can take a confirmation back with `revokeConfirmation(requestId)` as long as the request has not been executed.
3. **Execute**: once the request has at least `requiredConfirmations`, any owner calls `executeTransfer(requestId)` and the vault sends the tokens.

With a 2-of-3 setup, owner A submits (1 confirmation), owner B confirms (2 confirmations), then A or B executes.

## Functions

| Function | Who can call | What it does |
|---|---|---|
| `submitTransfer(recipient, amount)` | owners | Creates a request and confirms it for the caller |
| `confirmTransfer(requestId)` | owners | Adds the caller's confirmation |
| `revokeConfirmation(requestId)` | owners | Removes the caller's confirmation |
| `executeTransfer(requestId)` | owners | Sends the tokens if the threshold is reached |
| `transferRequests(requestId)` | anyone | Shows recipient, amount, confirmation count and executed flag |
| `hasConfirmed(requestId, owner)` | anyone | Shows whether an owner confirmed a request |
| `getOwners()` | anyone | Lists the owners |
| `requiredConfirmations()` | anyone | Shows the threshold |
| `getVaultBalance()` | anyone | Shows how many Token42 the vault holds |
| `getTransferRequestCount()` | anyone | Shows how many requests exist |

## Design choices
- **Token-only vault**: the contract can only call `transfer` on Token42. A generic multisig that executes arbitrary calls is more flexible, but it is harder to read, harder to demo on Etherscan and has a bigger attack surface. For this project a small contract I can fully explain is the better choice.
- **Fixed owners and threshold**: both are set in the constructor and cannot be changed. There is no function to add or remove owners, so nobody can quietly lower the threshold later.
- **Submitting counts as confirming**: the owner who proposes a transfer agrees with it, so counting their confirmation right away saves one transaction.
- **Separate execute step**: the transfer does not fire automatically when the threshold is reached. This keeps each function doing one thing and leaves time to revoke.

## Security
- **Only owners** can submit, confirm, revoke and execute (`onlyOwner` modifier).
- **Constructor checks**: no zero address, no duplicate owner, and the threshold must be between 1 and the number of owners.
- **No double confirmation**: `hasConfirmed` stops one owner from counting twice.
- **No double execution**: `executed` is set to true before the token transfer, so a request can never be paid twice (checks, effects, interactions order).
- **Failed transfers revert**: if the vault does not hold enough tokens, the whole execution reverts and the request stays pending.
- **Limits**: if too many owners lose their keys and the threshold cannot be reached, the tokens in the vault are stuck. That is the trade-off of having no admin.

## What you need to use it
- MetaMask on Sepolia with a little test ETH for gas.
- To sign, you need to control one of the owner addresses.
- Anyone can read the state on Etherscan in the "Read Contract" tab.

## Demonstration
Amounts are in the token's smallest unit (18 decimals), so 100 tokens is `100000000000000000000`.

1. **Fund the vault**: on the Token42 page, call `transfer(0x58912b6366d7436148A88F9aAd9335a47F363B59, 100000000000000000000)` from the account holding the supply. Check `getVaultBalance()` on the multisig.
2. **Submit**: with owner A, call `submitTransfer(recipient, 42000000000000000000)`. The request id is 0.
3. **Try to execute too early**: with owner A, call `executeTransfer(0)`. It fails with "not enough confirmations".
4. **Try with a stranger**: with an account that is not an owner, call `confirmTransfer(0)`. It fails with "not an owner".
5. **Confirm**: switch MetaMask to owner B and call `confirmTransfer(0)`. `transferRequests(0)` now shows 2 confirmations.
6. **Execute**: call `executeTransfer(0)`. The recipient receives 42 tokens and the vault balance drops.
7. **Try to replay**: call `executeTransfer(0)` again. It fails with "request already executed".
