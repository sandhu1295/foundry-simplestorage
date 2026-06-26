# Foundry SimpleStorage

A minimal and production-ready smart contract project built, tested, and deployed on the Ethereum blockchain using the **Foundry** framework. This project demonstrates the fundamentals of Solidity development through a practical example.

![Solidity](https://img.shields.io/badge/Solidity-0.8.20-363636?style=flat-square&logo=solidity&logoColor=white)
![Foundry](https://img.shields.io/badge/Foundry-Forge-FF6B35?style=flat-square&logo=ethereum&logoColor=white)
![Sepolia](https://img.shields.io/badge/Network-Sepolia-8B8FF5?style=flat-square&logo=ethereum&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-00E5A0?style=flat-square)

---

## Contract Address

> \*_0xeEF3349f410788152465c43D4e504491787d8082_

| Detail       | Value                                                                           |
| ------------ | ------------------------------------------------------------------------------- |
| **Network**  | Ethereum Sepolia Testnet                                                        |
| **Explorer** | https://sepolia.etherscan.io/address/0xeEF3349f410788152465c43D4e504491787d8082 |
| **Compiler** | solc 0.8.20+                                                                    |
| **License**  | MIT                                                                             |

---

## Overview

`SimpleStorage.sol` is a straightforward smart contract that provides two core functionalities:

- **Store a Favorite Number** – Save and retrieve any `uint256` value.
- **Manage People Mapping** – Associate a person's name with their favorite number using `mapping(string => uint256)`.

### Core Functions

| Function                     | Description                          |
| ---------------------------- | ------------------------------------ |
| `store(uint256)`             | Stores a number on the blockchain    |
| `retrieve()`                 | Returns the currently stored number  |
| `addPerson(string, uint256)` | Adds a name and favorite number pair |
| `getPersonFavorite(string)`  | Retrieves a person's favorite number |

---

## Tech Stack

| Tool        | Purpose                                             |
| ----------- | --------------------------------------------------- |
| **Forge**   | Smart contract compilation, testing, and deployment |
| **Cast**    | On-chain interactions and wallet management         |
| **Anvil**   | Local Ethereum node for development and testing     |
| **Make**    | Task automation via Makefile                        |
| **Alchemy** | Sepolia RPC endpoint provider                       |

---

## Prerequisites

### 1. Install Foundry

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

### 2. Import Your Wallet into the Keystore

Instead of storing your private key inside a `.env` file, securely save it in the system keystore:

```bash
cast wallet import myAccount --interactive
```

> **Note:** This command will ask for your private key and allow you to set a password. The same password will be required during deployment. Never store it in plain text.

---

## Quick Start

### Build and Test

```bash
# Compile contracts
make build

# Run all unit tests
make test

# Clean build artifacts and cache
make clean
```

### Deploy to Sepolia

```bash
make deploy-sepolia
```

You will be prompted to enter the keystore password that you configured during `cast wallet import`.

---

## Interact with the Deployed Contract

The contract is live on Sepolia and can be interacted with directly using the following Makefile commands.

### Store a Number

```bash
make store-number
```

### Retrieve the Stored Number

```bash
make get-number
```

### Add a Person

```bash
make add-person
```

> **Tip:** To use different names or numbers, simply update the values inside the `Makefile` and run the commands again.

---

## Project Structure

```text
foundry-simplestorage/
├── src/
│   └── SimpleStorage.sol      # Main smart contract
├── test/
│   └── SimpleStorage.t.sol    # Unit tests
├── script/
│   └── Deploy.s.sol           # Deployment script
├── Makefile                   # Automation commands
├── foundry.toml               # Foundry configuration
└── README.md                  # Project documentation
```

---

## Local Development with Anvil

To test everything locally before deploying to a testnet:

```bash
# Start a local Ethereum node
anvil

# Deploy in another terminal
make deploy-local

# Run tests
make test
```

Anvil provides 10 pre-funded accounts, allowing you to test the entire workflow without using real ETH.

---

## Resources

- Foundry Book (Official Documentation): https://book.getfoundry.sh/
- Solidity by Example: https://solidity-by-example.org/
- Ethereum Sepolia Faucet: https://sepoliafaucet.com/
- Cast CLI Reference: https://book.getfoundry.sh/cast/

---

## License

This project is licensed under the **MIT License**.
