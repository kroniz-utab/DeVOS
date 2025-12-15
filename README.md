<div align="center">

# 🗳️ DeVOS - Decentralized Voting System

### A Secure, Transparent, and Immutable On-Chain Voting Platform

[![Solidity](https://img.shields.io/badge/Solidity-^0.8.20-363636?style=for-the-badge&logo=solidity)](https://soliditylang.org/)
[![Foundry](https://img.shields.io/badge/Built%20with-Foundry-000000?style=for-the-badge)](https://getfoundry.sh/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Ethereum](https://img.shields.io/badge/Ethereum-3C3C3D?style=for-the-badge&logo=ethereum&logoColor=white)](https://ethereum.org/)

[![Tests](https://img.shields.io/badge/Tests-Passing-success?style=flat-square)]()
[![Coverage](https://img.shields.io/badge/Coverage-100%25-brightgreen?style=flat-square)]()
[![Network](https://img.shields.io/badge/Network-Sepolia-blue?style=flat-square)]()

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Architecture](#-architecture)
- [Getting Started](#-getting-started)
- [Smart Contract Functions](#-smart-contract-functions)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Security Considerations](#-security-considerations)
- [Technology Stack](#-technology-stack)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 Overview

**DeVOS (Decentralized Voting System)** adalah smart contract berbasis Ethereum yang menyediakan platform voting yang aman, transparan, dan tidak dapat dimanipulasi. Sistem ini memanfaatkan teknologi blockchain untuk memastikan integritas suara dan mencegah fraud dalam proses pemungutan suara.

### Why DeVOS?

- ✅ **Transparency**: Semua voting tercatat di blockchain
- ✅ **Security**: Immutable dan tamper-proof
- ✅ **Accessibility**: Dapat diakses dari mana saja
- ✅ **Efficiency**: Otomatis dan real-time counting
- ✅ **Trust**: Tidak memerlukan pihak ketiga yang dipercaya

---

## ✨ Features

### Core Features

| Feature                       | Description                                           |
| ----------------------------- | ----------------------------------------------------- |
| 👥 **Voter Registration**     | Admin dapat mendaftarkan voter yang eligible          |
| 🎯 **Candidate Management**   | Tambahkan kandidat sebelum voting dimulai             |
| ⏰ **Time-Based Voting**      | Voting session dengan durasi yang dapat dikonfigurasi |
| 🔒 **Double Vote Prevention** | Sistem mencegah voter untuk voting lebih dari sekali  |
| 📊 **Real-Time Results**      | Lihat hasil voting secara real-time                   |
| ⏱️ **Countdown Timer**        | Cek sisa waktu voting yang tersedia                   |

### Security Features

- 🛡️ **Access Control**: Only owner can manage candidates and voters
- 🔐 **Voting Period Enforcement**: Votes only accepted during active period
- ✔️ **Voter Verification**: Only registered voters can participate
- 🚫 **Anti-Manipulation**: Smart contract logic prevents vote tampering

---

## 🏗️ Architecture

### Smart Contract Structure

```solidity
DeVOS Contract
│
├── Data Structures
│   ├── Candidate (id, name, voteCount)
│   └── Voter (isRegistered, hasVoted, votedCandidateId)
│
├── State Variables
│   ├── owner
│   ├── candidates[]
│   ├── voters mapping
│   ├── votingStart
│   └── votingEnd
│
├── Modifiers
│   ├── onlyOwner
│   └── onlyDuringVoting
│
└── Functions
    ├── addCandidate()
    ├── registerVoter()
    ├── startVoting()
    ├── vote()
    ├── getAllCandidates()
    └── getRemainingTime()
```

### Workflow Diagram

```
┌─────────────┐
│   Deploy    │
│  Contract   │
└──────┬──────┘
       │
       v
┌─────────────┐
│     Add     │
│ Candidates  │
└──────┬──────┘
       │
       v
┌─────────────┐
│  Register   │
│   Voters    │
└──────┬──────┘
       │
       v
┌─────────────┐
│    Start    │
│   Voting    │
└──────┬──────┘
       │
       v
┌─────────────┐
│   Voters    │
│  Cast Vote  │
└──────┬──────┘
       │
       v
┌─────────────┐
│   Results   │
│  Available  │
└─────────────┘
```

---

## 🚀 Getting Started

### Prerequisites

Pastikan Anda telah menginstall:

- [Git](https://git-scm.com/)
- [Foundry](https://getfoundry.sh/)
- [Node.js](https://nodejs.org/) (optional, untuk frontend integration)

### Installation

1. **Clone repository**

   ```bash
   git clone https://github.com/kroniz-utab/DeVOS.git
   cd DeVOS
   ```

2. **Install dependencies**

   ```bash
   forge install
   ```

3. **Build project**

   ```bash
   forge build
   ```

4. **Run tests**
   ```bash
   forge test
   ```

### Environment Setup

Buat file `.env` di root directory:

```env
METAMASK_PRIVATE_KEY=your_private_key_here
SEPOLIA_RPC_URL=https://eth-sepolia.g.alchemy.com/v2/YOUR_API_KEY
ETHERSCAN_API_KEY=your_etherscan_api_key
```

> ⚠️ **Never commit your `.env` file!** Add it to `.gitignore`

---

## 📝 Smart Contract Functions

### Admin Functions

#### `addCandidate(string memory _name)`

Menambahkan kandidat baru ke dalam daftar kandidat.

```solidity
devos.addCandidate("Kandidat A");
```

#### `registerVoter(address _voterAddress)`

Mendaftarkan alamat wallet sebagai voter yang sah.

```solidity
devos.registerVoter(0x742d35Cc6634C0532925a3b844Bc9e7595f0bEb);
```

#### `startVoting(uint256 _durationInMinutes)`

Memulai sesi voting dengan durasi tertentu (dalam menit).

```solidity
devos.startVoting(60); // Voting berlangsung selama 60 menit
```

### Voter Functions

#### `vote(uint256 _candidateId)`

Memberikan suara untuk kandidat tertentu.

```solidity
devos.vote(0); // Vote untuk kandidat dengan ID 0
```

### View Functions

#### `getAllCandidates()`

Mengembalikan array semua kandidat dengan informasi lengkap.

```solidity
Candidate[] memory candidates = devos.getAllCandidates();
```

#### `getRemainingTime()`

Mengembalikan sisa waktu voting dalam detik.

```solidity
uint256 remainingTime = devos.getRemainingTime();
```

---

## 🧪 Testing

Project ini dilengkapi dengan comprehensive test suite menggunakan Foundry.

### Run All Tests

```bash
forge test
```

### Run Tests with Verbosity

```bash
forge test -vvv
```

### Run Specific Test

```bash
forge test --match-test testVotingFlow
```

### Test Coverage

```bash
forge coverage
```

### Gas Report

```bash
forge test --gas-report
```

### Test Cases Covered

- ✅ Complete voting flow
- ✅ Double voting prevention
- ✅ Unregistered voter rejection
- ✅ Voting time constraints
- ✅ Access control enforcement
- ✅ Invalid candidate ID handling

---

## 🚀 Deployment

### 🔗 Deployed Contracts

| Network     | Contract Address                             | Explorer                                                                                             |
| ----------- | -------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| **Sepolia** | `0xd862ef1e088a3cfc62fd9549b95c1bbf1be27240` | [View on Etherscan](https://sepolia.etherscan.io/address/0xd862ef1e088a3cfc62fd9549b95c1bbf1be27240) |

### Deploy to Sepolia Testnet

1. **Prepare environment variables**

   ```bash
   source .env
   ```

2. **Deploy contract**

   ```bash
   forge script script/DeVOS.s.sol:DeployDeVOS --rpc-url $SEPOLIA_RPC_URL --broadcast --verify
   ```

3. **Verify on Etherscan**
   ```bash
   forge verify-contract <CONTRACT_ADDRESS> src/DeVOS.sol:DeVOS --chain sepolia
   ```

### Deploy to Local Testnet (Anvil)

1. **Start Anvil**

   ```bash
   anvil
   ```

2. **Deploy (in new terminal)**
   ```bash
   forge script script/DeVOS.s.sol:DeployDeVOS --rpc-url http://localhost:8545 --broadcast
   ```

### Interact with Deployed Contract

```bash
# Add candidate
cast send <CONTRACT_ADDRESS> "addCandidate(string)" "Alice" --private-key $METAMASK_PRIVATE_KEY

# Register voter
cast send <CONTRACT_ADDRESS> "registerVoter(address)" <VOTER_ADDRESS> --private-key $METAMASK_PRIVATE_KEY

# Start voting (10 minutes)
cast send <CONTRACT_ADDRESS> "startVoting(uint256)" 10 --private-key $METAMASK_PRIVATE_KEY

# Cast vote
cast send <CONTRACT_ADDRESS> "vote(uint256)" 0 --private-key $VOTER_PRIVATE_KEY

# Get all candidates
cast call <CONTRACT_ADDRESS> "getAllCandidates()"
```

---

## 🔒 Security Considerations

### Implemented Security Measures

1. **Access Control**

   - `onlyOwner` modifier untuk fungsi admin
   - Hanya registered voters yang dapat voting

2. **Time-Based Security**

   - Voting hanya aktif dalam periode tertentu
   - `onlyDuringVoting` modifier

3. **Vote Integrity**
   - Pencegahan double voting
   - Validasi candidate ID
   - State management yang ketat

### Known Limitations

- Contract owner memiliki kontrol penuh (consider using multi-sig)
- Tidak ada mekanisme untuk mengubah vote
- Voting duration tidak dapat diubah setelah dimulai

### Recommendations for Production

- [ ] Implement multi-signature wallet untuk owner
- [ ] Add pause functionality untuk emergency situations
- [ ] Implement upgrade pattern (UUPS atau Transparent Proxy)
- [ ] Add more comprehensive event logging
- [ ] Consider using OpenZeppelin libraries
- [ ] Conduct professional security audit

---

## 🛠️ Technology Stack

| Technology                                                                         | Purpose                         |
| ---------------------------------------------------------------------------------- | ------------------------------- |
| ![Solidity](https://img.shields.io/badge/Solidity-363636?style=flat&logo=solidity) | Smart Contract Development      |
| ![Foundry](https://img.shields.io/badge/Foundry-000000?style=flat)                 | Development Framework & Testing |
| ![Ethereum](https://img.shields.io/badge/Ethereum-3C3C3D?style=flat&logo=ethereum) | Blockchain Platform             |

### Development Tools

- **Forge**: Smart contract compilation and testing
- **Cast**: Command-line tool for Ethereum interactions
- **Anvil**: Local Ethereum node for development
- **Chisel**: Solidity REPL for quick testing

---

## 📊 Project Statistics

```
Smart Contracts: 1
Test Files: 1
Test Cases: 4
Lines of Code: ~90
Solidity Version: ^0.8.20
Network: Sepolia (11155111)
```

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines

- Follow Solidity style guide
- Write comprehensive tests for new features
- Update documentation
- Ensure all tests pass before submitting PR

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 📞 Contact & Support

Have questions or suggestions? Feel free to reach out!

- 📧 Email: your.email@example.com
- 🐦 Twitter: [@yourhandle](https://twitter.com/yourhandle)
- 💼 LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)

---

## 🙏 Acknowledgments

- [Foundry](https://getfoundry.sh/) - Amazing development framework
- [OpenZeppelin](https://openzeppelin.com/) - Security best practices
- [Ethereum](https://ethereum.org/) - The blockchain platform

---

<div align="center">

### ⭐ Star this repository if you find it helpful!

**Built with ❤️ using Foundry**

[![Foundry](https://img.shields.io/badge/Built%20with-Foundry-000000?style=for-the-badge)](https://getfoundry.sh/)

</div
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
