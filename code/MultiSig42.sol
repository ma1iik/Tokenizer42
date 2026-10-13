// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

// bonus: a multisig vault for Token42
// tokens held by this contract can only leave if enough owners agree
contract MultiSig42 {
    // the token this vault guards, fixed at deployment
    IERC20 public immutable token;

    // the addresses allowed to sign, fixed at deployment
    address[] public owners;
    mapping(address => bool) public isOwner;

    // how many owners must confirm before a transfer can go out
    uint256 public requiredConfirmations;

    // one proposed payment out of the vault
    struct TransferRequest {
        address recipient;
        uint256 amount;
        uint256 confirmationCount;
        bool executed;
    }

    // every request ever submitted, its index is its id
    TransferRequest[] public transferRequests;

    // request id => owner => did this owner confirm it
    mapping(uint256 => mapping(address => bool)) public hasConfirmed;

    event TransferSubmitted(uint256 indexed requestId, address indexed submitter, address indexed recipient, uint256 amount);
    event TransferConfirmed(uint256 indexed requestId, address indexed owner);
    event ConfirmationRevoked(uint256 indexed requestId, address indexed owner);
    event TransferExecuted(uint256 indexed requestId, address indexed recipient, uint256 amount);

    modifier onlyOwner() {
        require(isOwner[msg.sender], "not an owner");
        _;
    }

    modifier requestExists(uint256 requestId) {
        require(requestId < transferRequests.length, "request does not exist");
        _;
    }

    modifier notExecuted(uint256 requestId) {
        require(!transferRequests[requestId].executed, "request already executed");
        _;
    }

    // tokenAddress: the deployed Token42
    // initialOwners: the signers, e.g. ["0xabc...", "0xdef...", "0x123..."]
    // confirmationsNeeded: the threshold, e.g. 2 for a 2-of-3
    constructor(address tokenAddress, address[] memory initialOwners, uint256 confirmationsNeeded) {
        require(tokenAddress != address(0), "token is the zero address");
        require(initialOwners.length > 0, "owners required");
        require(
            confirmationsNeeded > 0 && confirmationsNeeded <= initialOwners.length,
            "invalid number of confirmations"
        );

        for (uint256 i = 0; i < initialOwners.length; i++) {
            address owner = initialOwners[i];
            require(owner != address(0), "owner is the zero address");
            require(!isOwner[owner], "owner listed twice");

            isOwner[owner] = true;
            owners.push(owner);
        }

        token = IERC20(tokenAddress);
        requiredConfirmations = confirmationsNeeded;
    }

    // propose sending `amount` tokens to `recipient`
    // the submitter's own confirmation is counted right away
    function submitTransfer(address recipient, uint256 amount) public onlyOwner returns (uint256 requestId) {
        require(recipient != address(0), "recipient is the zero address");
        require(amount > 0, "amount is zero");

        requestId = transferRequests.length;
        transferRequests.push(TransferRequest({
            recipient: recipient,
            amount: amount,
            confirmationCount: 1,
            executed: false
        }));
        hasConfirmed[requestId][msg.sender] = true;

        emit TransferSubmitted(requestId, msg.sender, recipient, amount);
        emit TransferConfirmed(requestId, msg.sender);
    }

    // approve a pending request, one confirmation per owner
    function confirmTransfer(uint256 requestId) public onlyOwner requestExists(requestId) notExecuted(requestId) {
        require(!hasConfirmed[requestId][msg.sender], "already confirmed");

        hasConfirmed[requestId][msg.sender] = true;
        transferRequests[requestId].confirmationCount += 1;

        emit TransferConfirmed(requestId, msg.sender);
    }

    // change your mind before the request is executed
    function revokeConfirmation(uint256 requestId) public onlyOwner requestExists(requestId) notExecuted(requestId) {
        require(hasConfirmed[requestId][msg.sender], "not confirmed yet");

        hasConfirmed[requestId][msg.sender] = false;
        transferRequests[requestId].confirmationCount -= 1;

        emit ConfirmationRevoked(requestId, msg.sender);
    }

    // send the tokens, only works once the threshold is reached
    function executeTransfer(uint256 requestId) public onlyOwner requestExists(requestId) notExecuted(requestId) {
        TransferRequest storage request = transferRequests[requestId];
        require(request.confirmationCount >= requiredConfirmations, "not enough confirmations");

        // mark as executed before the external call so it can never run twice
        request.executed = true;
        require(token.transfer(request.recipient, request.amount), "token transfer failed");

        emit TransferExecuted(requestId, request.recipient, request.amount);
    }

    // full list of signers
    function getOwners() public view returns (address[] memory) {
        return owners;
    }

    // how many requests were submitted so far
    function getTransferRequestCount() public view returns (uint256) {
        return transferRequests.length;
    }

    // how many tokens the vault currently holds
    function getVaultBalance() public view returns (uint256) {
        return token.balanceOf(address(this));
    }
}
