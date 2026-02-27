// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    struct Proposal {
        string name;
        address creator;
        uint256 endTime;
        uint256 yesVotes;
        uint256 noVotes;
    }

    Proposal[] public proposals;

    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event ProposalCreated(uint256 indexed id, string name, uint256 endTime);
    event Voted(uint256 indexed id, address indexed voter, bool vote);

    function addProposal(string memory _name, uint256 _durationInMinutes) public {
        proposals.push(
            Proposal({
                name: _name,
                creator: msg.sender,
                endTime: block.timestamp + (_durationInMinutes * 1 minutes),
                yesVotes: 0,
                noVotes: 0
            })
        );
        emit ProposalCreated(proposals.length - 1, _name, proposals[proposals.length - 1].endTime);
    }

    function vote(uint256 proposalIndex, bool voteYes) public {
        require(proposalIndex < proposals.length, "Invalid ID");
        Proposal storage p = proposals[proposalIndex];

        require(!hasVoted[proposalIndex][msg.sender], "Already voted");
        require(block.timestamp < p.endTime, "Ended");

        if (voteYes) p.yesVotes++;
        else p.noVotes++;
        hasVoted[proposalIndex][msg.sender] = true;

        emit Voted(proposalIndex, msg.sender, voteYes);
    }
}
