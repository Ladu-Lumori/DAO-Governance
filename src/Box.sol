// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {MyGovernor} from "./MyGovernor.sol";

contract Box is Ownable {
    constructor() Ownable(msg.sender) {}

    uint256 public s_number;

    event NumberChanged(uint256);

    function store(uint256 newNumber) public onlyOwner {
        s_number = newNumber;
        emit NumberChanged(s_number);
    }

    function getNumber() external view returns (uint256) {
        return s_number;
    }
}
