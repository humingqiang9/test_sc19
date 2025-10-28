// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ContractWithEvents {
    // 定义多个事件
    event Deposit(address indexed user, uint256 amount, uint256 timestamp);
    event Withdrawal(address indexed user, uint256 amount, uint256 balance);
    event UserRegistered(address indexed user, string name, uint256 userId);
    event DataUpdated(uint256 indexed id, string newValue);

    mapping(address => uint256) public balances;
    mapping(address => bool) public registeredUsers;
    uint256 public userCounter = 0;

    // 存款事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // 触发存款事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }

    // 取款事件
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        
        // 触发取款事件
        emit Withdrawal(msg.sender, amount, balances[msg.sender]);
    }

    // 用户注册事件
    function registerUser(string memory name) public {
        require(!registeredUsers[msg.sender], "User already registered");
        
        userCounter++;
        registeredUsers[msg.sender] = true;
        
        // 触发用户注册事件
        emit UserRegistered(msg.sender, name, userCounter);
    }

    // 数据更新事件
    function updateData(uint256 id, string memory newValue) public {
        // 触发数据更新事件
        emit DataUpdated(id, newValue);
    }

    // 查询余额
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}