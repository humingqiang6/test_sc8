// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义一个事件，用于记录数值变化
    event ValueChanged(
        address indexed changer,
        uint256 oldValue,
        uint256 newValue,
        string reason
    );
    
    // 定义另一个事件，用于记录账户操作
    event AccountOperation(
        address indexed account,
        string operation,
        uint256 amount,
        uint256 timestamp
    );
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
    }
    
    // 修改值的函数，会触发ValueChanged事件
    function setValue(uint256 newValue, string memory reason) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue, reason);
    }
    
    // 存款函数，会触发AccountOperation事件
    function deposit(uint256 amount) public {
        uint256 newValue = value + amount;
        uint256 oldValue = value;
        value = newValue;
        
        // 触发AccountOperation事件
        emit AccountOperation(msg.sender, "deposit", amount, block.timestamp);
    }
    
    // 取款函数，会触发AccountOperation事件
    function withdraw(uint256 amount) public {
        require(value >= amount, "Insufficient balance");
        uint256 newValue = value - amount;
        uint256 oldValue = value;
        value = newValue;
        
        // 触发AccountOperation事件
        emit AccountOperation(msg.sender, "withdraw", amount, block.timestamp);
    }
}