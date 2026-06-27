// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {Reproduce} from "../src/EGDFinance_Reproduced.sol";

contract ReproduceTest is Test {

    function setUp() public {
        vm.createSelectFork("bsc", 20245521);
    }

    function testReproduce() public {
        Reproduce reproduce = new Reproduce();
        vm.deal(address(this), 0.6 ether);
        reproduce.stake{value: 0.6 ether}();
        vm.warp(1659914143);
        console.log("Current block number:", block.number);
        console.log("Current block timestamp:", block.timestamp);
        reproduce.harvest();
    }

    receive() external payable {}

}