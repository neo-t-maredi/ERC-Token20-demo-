//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0; 

import {ERC20Token} from "../src/token.sol";
import {Test} from "forge-std/Test.sol";

contract TokenTest is Test {
    ERC20Token public token;
    address public owner = address(1);
    address public user = address(2);
    address public spender = address(3);

    function setUp() public {
        vm.prank(owner);
        token = new ERC20Token("TestToken", "TT", 1000);
}

    function test_Deployment() public view{
        assertEq(token.name(), "TestToken");
        assertEq(token.symbol(), "TT");
        assertEq(token.totalSupply(), 1000e18);
        assertEq(token.balanceOf(owner), 1000e18);
    } 

    function test_Transfer() public {
    vm.prank(owner);
    token.transfer(user, 100e18);
    
    assertEq(token.balanceOf(user), 100e18);
    assertEq(token.balanceOf(owner), 900e18);
}

function test_TransferInsufficientBalance() public {
    vm.prank(user);
    vm.expectRevert();
    token.transfer(owner, 100e18);
}

function test_Approve() public {
    vm.prank(owner);
    token.approve(spender, 500e18);
    
    assertEq(token.allowance(owner, spender), 500e18);
}

function test_TransferFrom() public {
    vm.prank(owner);
    token.approve(spender, 500e18);
    
    vm.prank(spender);
    token.transferFrom(owner, user, 200e18);
    
    assertEq(token.balanceOf(user), 200e18);
    assertEq(token.balanceOf(owner), 800e18);
    assertEq(token.allowance(owner, spender), 300e18);
}

function test_Mint() public {
    vm.prank(owner);
    token.mint(user, 500e18);
    
    assertEq(token.balanceOf(user), 500e18);
    assertEq(token.totalSupply(), 1000e18 + 500e18);
}

function test_Burn() public {
    vm.prank(owner);
    token.burn(100e18);
    
    assertEq(token.balanceOf(owner), 900e18);
    assertEq(token.totalSupply(), 900e18);
}

}