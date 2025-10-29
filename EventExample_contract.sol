// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewOwner(address indexed oldOwner, address indexed newOwner);

    address public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
        balances[owner] = 1000;
        // 触发事件
        emit NewOwner(address(0), owner);
        emit LogMessage("Contract deployed", block.timestamp);
    }

    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
        emit LogMessage("Transfer executed", block.timestamp);
    }

    function updateOwner(address _newOwner) public {
        require(msg.sender == owner, "Only owner can update owner");
        address oldOwner = owner;
        owner = _newOwner;
        
        // 触发NewOwner事件
        emit NewOwner(oldOwner, _newOwner);
    }

    function deposit(uint256 _amount) public {
        balances[msg.sender] += _amount;
        emit LogMessage("Deposit made", block.timestamp);
    }
}