// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Escrow {
    address public payer;
    address public payee;
    address public arbiter;
    uint256 public amount;
    bool public released;

    constructor(address _payee, address _arbiter) payable {
        payer = msg.sender;
        payee = _payee;
        arbiter = _arbiter;
        amount = msg.value;
    }

    function releaseFunds() external {
        require(msg.sender == arbiter, "Only arbiter can release");
        require(!released, "Already released");

        released = true;
        (bool success, ) = payable(payee).call{value: amount}("");
require(success, "Transfer failed");
    }
}