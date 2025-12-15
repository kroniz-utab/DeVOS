// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

contract DeVOS {
  // ? Data Structures
  struct Candidate {
    uint256 id;
    string name;
    uint256 voteCount;
  }

  struct Voter {
    bool isRegistered;
    bool hasVoted;
    uint256 votedCandidateId;
  }

  address public owner;

  Candidate[] public candidates;
  mapping(address => Voter) public voters;

  uint256 public votingStart;
  uint256 public votingEnd;

  // ? Event Logs
  event VoterRegistered(address voters);
  event VoteCasted(address voter, uint256 candidateId);
  event VotingSessionStarted(uint256 startTime, uint256 endTime);
  
  // ? Modifiers
  modifier onlyOwner() {
    require(msg.sender == owner, "Only owner can access this function!");
    _;
  }

  modifier onlyDuringVoting() {
    require(block.timestamp >= votingStart && block.timestamp <= votingEnd, "Voting is not active!");
    _;
  }


  constructor() {
    owner = msg.sender;
  }

  function addCandidate(string memory _name) public onlyOwner {
    uint256 candidateId = candidates.length;
    candidates.push(Candidate(candidateId, _name, 0));
  }

  function registerVoter(address _voterAddress) public onlyOwner {
    require(!voters[_voterAddress].isRegistered, "Voter is already registered!");
    voters[_voterAddress].isRegistered = true;
    voters[_voterAddress].hasVoted = false;

    emit VoterRegistered(_voterAddress);
  }

  function startVoting(uint256 _duratoinInMinutes) public onlyOwner {
    require(candidates.length > 0, "No candidates available for voting!");
    votingStart = block.timestamp;
    votingEnd = votingStart + (_duratoinInMinutes * 1 minutes);
    emit VotingSessionStarted(votingStart, votingEnd);
  }

  function vote(uint256 _candidateId) public onlyDuringVoting {
    require(voters[msg.sender].isRegistered, "You are not registered to vote!");
    require(!voters[msg.sender].hasVoted, "You have already voted!");
    require(_candidateId < candidates.length, "Invalid candidate ID!");

    voters[msg.sender].hasVoted = true;
    voters[msg.sender].votedCandidateId = _candidateId;
    candidates[_candidateId].voteCount++;

    emit VoteCasted(msg.sender, _candidateId);
  }

  function getAllCandidates() public view returns (Candidate[] memory) {
    return candidates;
  }

  function getRemainingTime() public view returns (uint256) {
    if (block.timestamp >= votingEnd) return 0;
    return votingEnd - block.timestamp;
  }
}