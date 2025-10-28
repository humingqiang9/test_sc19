// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值的函数，会触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        
        // 触发其他事件作为示例
        emit LogMessage("Value updated", block.timestamp);
    }

    // 转账函数，触发Transfer事件
    function transferValue(address to, uint256 amount) public {
        emit Transfer(msg.sender, to, amount);
    }

    // 辅助函数：获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}