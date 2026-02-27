// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Voting.sol";

contract VotingTest is Test {
    Voting public voting;

    // Addresses for simulating different users
    address public ALINA = makeAddr("alina");
    address public BOB = makeAddr("bob");

    // Initialize the contract before each test
    function setUp() public {
        voting = new Voting();
    }

    // 1. Test proposal creation (Covers: addProposal function)
    function test_AddProposal() public {
        // Check for correct event emission
        vm.expectEmit(true, false, false, true);
        emit Voting.ProposalCreated(0, "Improve UI", block.timestamp + 10 minutes);

        voting.addProposal("Improve UI", 10);

        // Verify stored data
        (string memory name, address creator, uint256 endTime, uint256 yes, uint256 no) = voting.proposals(0);
        assertEq(name, "Improve UI");
        assertEq(creator, address(this));
        assertEq(yes, 0);
        assertEq(no, 0);
    }

    // 2. Test "Yes" vote (Covers: 'if' branch in vote function)
    function test_VoteYes() public {
        voting.addProposal("Proposal 1", 10);

        vm.prank(ALINA); // Simulate call from ALINA
        voting.vote(0, true);

        (,,, uint256 yesVotes,) = voting.proposals(0);
        assertEq(yesVotes, 1);
        assertTrue(voting.hasVoted(0, ALINA));
    }

    // 3. Test "No" vote (Covers: 'else' branch in vote function)
    function test_VoteNo() public {
        voting.addProposal("Proposal 1", 10);

        vm.prank(BOB);
        voting.vote(0, false);

        (,,,, uint256 noVotes) = voting.proposals(0);
        assertEq(noVotes, 1);
        assertTrue(voting.hasVoted(0, BOB));
    }

    // 4. Test Error: Out of bounds index (Covers: 1st require statement)
    function test_RevertIfInvalidIndex() public {
        voting.addProposal("Test", 10);

        vm.expectRevert("Invalid ID");
        voting.vote(99, true); // Index 99 does not exist
    }

    // 5. Test Error: Double voting (Covers: 2nd require statement)
    function test_RevertIfAlreadyVoted() public {
        voting.addProposal("Test", 10);

        vm.startPrank(ALINA);
        voting.vote(0, true);

        vm.expectRevert("Already voted");
        voting.vote(0, true);
        vm.stopPrank();
    }

    // 6. Test Error: Voting after deadline (Covers: 3rd require statement)
    function test_RevertIfEnded() public {
        voting.addProposal("Limited Time", 5);

        // Time travel: warp 6 minutes into the future
        vm.warp(block.timestamp + 6 minutes);

        vm.expectRevert("Ended");
        voting.vote(0, true);
    }
}
