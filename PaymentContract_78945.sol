// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract {
    address payable public owner;
    uint256 public totalBalance;

    event PaymentReceived(address indexed from, uint256 amount);
    event FundsWithdrawn(address indexed to, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function pay() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Fallback function to receive Ether
    fallback() external payable {
        pay();
    }

    // Receive function to receive Ether
    receive() external payable {
        pay();
    }

    // Function to withdraw funds
    function withdraw(uint256 amount) public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(amount <= totalBalance, "Insufficient balance");
        
        totalBalance -= amount;
        owner.transfer(amount);
        
        emit FundsWithdrawn(owner, amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}