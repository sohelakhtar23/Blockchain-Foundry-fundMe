// SPDX-License-Identifier: MIT

// Fund, Withdraw
pragma solidity ^0.8.19;
import {Test, console} from 'forge-std/Test.sol';
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
    address alice = makeAddr("alice");
    uint256 public constant STARTING_USER_BALANCE = 10 ether;
    uint256 public constant SEND_VALUE = 0.1 ether;

    FundMe public fundMe;
    DeployFundMe deployFundMe;

    function setUp() public {
        deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(alice, STARTING_USER_BALANCE);
    }

    function testUserCanFundAndOwnerWithdraw() public {
        uint256 userPreBalance = alice.balance;
        uint256 ownerPreBalance = address(fundMe.getOwner()).balance;

        vm.prank(alice);
        fundMe.fund{value: SEND_VALUE}();

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        uint256 userAfterBalance = alice.balance;
        // console.log(alice);
        // console.log(address(alice));
        uint256 ownerAfterBalance = address(fundMe.getOwner()).balance;

        assert(address(fundMe).balance == 0);
        assertEq(userAfterBalance + SEND_VALUE, userPreBalance);
        assertEq(ownerPreBalance + SEND_VALUE, ownerAfterBalance);
    }
}