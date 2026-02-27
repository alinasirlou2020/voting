# 🗳️ Voting Smart Contract

A simple and gas-optimized voting contract written in Solidity.  
Users can create proposals and vote **Yes/No** within a defined time frame.

---

## 🚀 Features
- Create proposals with name, description, and duration.
- Vote with a simple Yes/No choice.
- Prevents double voting per address.
- User-friendly **1-based proposal indexing** (first proposal = index 1).
- Safe & gas-efficient (`unchecked` used for simple increments).

---

## 🛠️ Tech Stack
- Solidity `^0.8.20`  
- Remix IDE (for testing and deployment)  
- Ethereum Virtual Machine (EVM)  

---

## 📂 Contract Structure
- **Proposal Struct**
  - `name`: Proposal title
  - `description`: Proposal details
  - `creator`: Address of the proposal creator
  - `createTime`: When the proposal was created
  - `endTime`: Voting deadline
  - `yesVotes`: Count of Yes votes
  - `noVotes`: Count of No votes
  - `hasVoted`: Mapping to track who has already voted

- **Functions**
### `addProposal(string _name, string _description, uint256 _durationInMinutes)`
- Creat a new Proposal with important features.
- Emits `ProposalCreated` event 

### `vote(uint256 proposalIndex, bool voteYes)`
- The proposal is voted on positively or negatively.
- Emits `Voted` event 

### `getResult(uint256 proposalIndex)`
- The results of the number of votes for the proposals are visible.

### `getProposalCount()`
- The number of the list of Proposals.

---

## 🔒 Security
- Security considerations: This contract does not involve external calls, so `reentrancy` is not a concern here. However, in more complex contracts, `reentrancy` guards should be used.

---

## 🛠️ How to Use
1. Deploy the contract on Remix or Hardhat.
2. Call `addProposal()` to create a new proposal.
3. Use `vote()` to cast your vote (`true` = Yes, `false` = No).
   - Example: `vote(1, true)` → Vote Yes on proposal #1.
4. Check results with `getResult(proposalIndex)`.
5. Retrieve total proposals with `getProposalCount()`.

---

## ⚡ Notes
- Proposal index starts from **1** (not 0).
- `unchecked` is used in voting to save gas because overflow is impossible in simple increments.
- Contract is designed for learning/demo purposes, not production-ready governance.

---

## 📝 License
This project is licensed under the **MIT License**.

