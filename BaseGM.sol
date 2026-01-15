// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract BaseGMCounter {
    uint256 public totalGMs;
    mapping(address => uint256) public userGMs;
    event GM(address indexed sender, uint256 totalCount);

    // The main function people will click
    function sayGM() public {
        totalGMs += 1;
        userGMs[msg.sender] += 1;
        emit GM(msg.sender, totalGMs);
    }
}
