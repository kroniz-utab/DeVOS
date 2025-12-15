// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {DeVOS} from "../src/DeVOS.sol";

contract DeployDeVOS is Script {
  function run() external {
    uint256 deployPrivateKey = vm.envUint("METAMASK_PRIVATE_KEY");

    vm.startBroadcast(deployPrivateKey);

    DeVOS devos = new DeVOS();

    vm.stopBroadcast();

    console.log("DeVOS deployed at:", address(devos));
  }
}