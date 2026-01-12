//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script, console} from "forge-std/Script.sol";
import {ERC20Token} from "../src/token.sol";

contract DeployScript is Script {
    function run() external {
        vm.startBroadcast();
        ERC20Token token = new ERC20Token("TestDeployToken", "TDT", 1000000);
        console.log("Deployed ERC20 Token at address:", address(token));
        console.log("Owner balance: ", token.balanceOf(msg.sender));
        console.log("Total Supply:", token.totalSupply());
        vm.stopBroadcast();
    }
}