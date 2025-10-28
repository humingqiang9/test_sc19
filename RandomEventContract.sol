// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义各种类型的事件
    event SimpleEvent();
    event NumberEvent(uint256 indexed number);
    event AddressEvent(address indexed addr);
    event ComplexEvent(
        address indexed user,
        uint256 value,
        string message,
        bool status
    );
    event MultipleIndexed(
        uint256 indexed id,
        address indexed sender,
        address indexed receiver
    );

    uint256 public counter = 0;

    // 触发简单事件
    function triggerSimpleEvent() public {
        emit SimpleEvent();
    }

    // 触发带参数的事件
    function triggerNumberEvent(uint256 num) public {
        emit NumberEvent(num);
    }

    // 触发地址事件
    function triggerAddressEvent() public {
        emit AddressEvent(msg.sender);
    }

    // 触发复杂事件
    function triggerComplexEvent(uint256 value, string memory message, bool status) public {
        emit ComplexEvent(msg.sender, value, message, status);
    }

    // 触发多索引事件
    function triggerMultipleIndexed(address receiver) public {
        counter++;
        emit MultipleIndexed(counter, msg.sender, receiver);
    }

    // 一个综合示例，同时触发多个事件
    function performAction(uint256 value, string memory message) public {
        // 更新计数器
        counter += value;

        // 触发多个事件
        emit SimpleEvent();
        emit NumberEvent(counter);
        emit AddressEvent(msg.sender);
        emit ComplexEvent(msg.sender, value, message, true);
        emit MultipleIndexed(counter, msg.sender, address(0));

        // 额外触发一个日志事件
        emit ComplexEvent(msg.sender, 0, "Action performed", false);
    }
}