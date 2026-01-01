// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract TodoList {
    struct Task {
        uint256 id;
        string content;
        bool completed;
        uint256 timestamp;
    }
    
    mapping(address => Task[]) private userTasks;
    mapping(address => uint256) private taskCount;
    
    event TaskCreated(address indexed user, uint256 id, string content, uint256 timestamp);
    event TaskCompleted(address indexed user, uint256 id);
    event TaskDeleted(address indexed user, uint256 id);
    
    function createTask(string memory _content) public {
        require(bytes(_content).length > 0, "Task content cannot be empty");
        
        uint256 taskId = taskCount[msg.sender];
        
        userTasks[msg.sender].push(Task({
            id: taskId,
            content: _content,
            completed: false,
            timestamp: block.timestamp
        }));
        
        taskCount[msg.sender]++;
        
        emit TaskCreated(msg.sender, taskId, _content, block.timestamp);
    }
    
    function toggleTask(uint256 _taskId) public {
        require(_taskId < userTasks[msg.sender].length, "Task does not exist");
        
        userTasks[msg.sender][_taskId].completed = !userTasks[msg.sender][_taskId].completed;
        
        emit TaskCompleted(msg.sender, _taskId);
    }
    
    function deleteTask(uint256 _taskId) public {
        require(_taskId < userTasks[msg.sender].length, "Task does not exist");
        
        // Move the last element to the deleted position and pop
        uint256 lastIndex = userTasks[msg.sender].length - 1;
        
        if (_taskId != lastIndex) {
            userTasks[msg.sender][_taskId] = userTasks[msg.sender][lastIndex];
        }
        
        userTasks[msg.sender].pop();
        
        emit TaskDeleted(msg.sender, _taskId);
    }
    
    function getTasks() public view returns (Task[] memory) {
        return userTasks[msg.sender];
    }
    
    function getTaskCount() public view returns (uint256) {
        return userTasks[msg.sender].length;
    }
}