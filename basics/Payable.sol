// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

// All about Payables: How to send and receive Ether in a contract.
contract Payable {
    // The address is declared payable, which enables it to send Ether.
    address payable public owner;

    // Declaring the constructor as payable will enable the contract to receive Ether on deploy.
    // This Eth will be holded by the contract itself.
    constructor() payable {
        // The deployer of the contract is made the owner by default.
        // We assign the owner as payable, since it is declared as a payable address.
        // If the address wa not payable, we could have assigned as: 
        // `owner = msg.sender;`
        owner = payable(msg.sender);
    }

    // Function to deposit Ether into this contract.
    // Call this function along with some Ether.
    // The balance of this contract will be automatically updated.
    // 
    // Note: While this function updates the contract balance, for plain Eth transfer receiver() is more optimized.
    function deposit() public payable {}

    // Function to withdraw all Ether from this contract.
    function withdraw() public  {
        // gets the amount of Ether stored in this contract.
        // address(this) is the address of this contract.
        uint256 amount = address(this).balance;

        // This will send all the Ether to owner as we declared owner as payable.
        (bool success,) = owner.call{value: amount}("");
        require(success, "Failed to send Ether");
    }

    /* Methods for sending and receiving Ether */

    /* Sending */

    // Function to transfer Ether from this contract to address from input
    function sendViaCall(address payable _to, uint256 _amount) public {
        // Note that "to" is declared as payable.
        // Call returns a boolean value indicating success or failure.
        // This is the current recommended method to use.
        //
        // In this _amount must be less than or equal to the balance of the contract.
        (bool success, bytes memory data) = _to.call{value: _amount}("");
        require(success, "Failed to send Ether");
    }

    // payable function receives Ether, and msg.value is gives the received Ether.
    // In this the contract is not storing any received Ether, but sending directly to the _to address.
    function sendViaTransfer(address payable _to) public payable {
        // This function is no longer recommended for sending Ether.
        _to.transfer(msg.value);
    }

    function sendViaSend(address payable _to) public payable {
        // Send returns a boolean value indicating success or failure.
        // This function is not recommended for sending Ether.
        bool sent = _to.send(msg.value);
        require(sent, "Failed to send Ether");
    }

    /* Receiving */

    // Function to receive Ether. msg.data must be empty.
    // Used for plain Eth transfer to the contract.
    //
    // This helps in tranfering Eth to the contract without any explicit function calls.
    receive() external payable {}

    // Fallback function is called when msg.data is not empty
    fallback() external payable {}
}