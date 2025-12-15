// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {DeVOS} from "../src/DeVOS.sol";

contract DeVOSTest is Test {
  DeVOS public devos;

  address public admin = address(1);
  address public voter1 = address(2);
  address public voter2 = address(3);
  address public unknownVoter = address(4);

  function setUp() public {
    vm.prank(admin);
    devos = new DeVOS();

    vm.prank(admin);
    devos.addCandidate("Calon A");

    vm.prank(admin);
    devos.addCandidate("Calon B");
  }

  function testVotingFlow() public {
    vm.prank(admin);
    devos.registerVoter(voter1);

    vm.prank(admin);
    devos.startVoting(10);

    vm.prank(voter1);
    devos.vote(0);

    (, string memory name, uint256 voteCount) = devos.candidates(0);
    assertEq(name, "Calon A");
    assertEq(voteCount, 1);

    (bool registered, bool voted, ) = devos.voters(voter1);
    assertEq(registered, true);
    assertEq(voted, true);
  }

  function testRevertDoubleVoting() public {
    vm.prank(admin);
    devos.registerVoter(voter2);

    vm.prank(admin);
    devos.startVoting(10);

    vm.startPrank(voter2);
    devos.vote(0);

    vm.expectRevert("You have already voted!");
    devos.vote(1);
    vm.stopPrank();
  }

  function testRevertUnknownVoter() public {
    vm.prank(admin);

    devos.startVoting(10);

    vm.prank(unknownVoter);
    vm.expectRevert("You are not registered to vote!");
    devos.vote(0);
  }

  function testRevertVotingTimeConstraint() public {
    // vm.prank(admin);
    // devos.registerVoter(voter1);

    vm.prank(admin);
    devos.startVoting(1);

    vm.warp(block.timestamp + 2 minutes);

    vm.prank(voter1);
    vm.expectRevert("Voting is not active!");
    devos.vote(0);
  }
}