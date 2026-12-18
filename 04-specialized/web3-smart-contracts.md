# ⛓️ Web3 & Smart Contract Security

Huge payouts (critical DeFi bugs can pay six/seven figures on [Immunefi](https://immunefi.com)), but a steep learning curve and high bar for proof. Mostly **code review** of Solidity/Rust contracts + understanding economic/protocol logic.

## Learn first
- Solidity + EVM mental model; then Rust for Solana/CosmWasm.
- [Cyfrin Updraft](https://updraft.cyfrin.io/) (free), [Secureum](https://secureum.xyz/), [Ethernaut](https://ethernaut.openzeppelin.com/), [Damn Vulnerable DeFi](https://www.damnvulnerabledefi.xyz/), [Capture the Ether](https://capturetheether.com/).

## Core vulnerability classes
| Class | Idea |
|---|---|
| **Reentrancy** | External call before state update lets attacker re-enter (classic & cross-function/read-only variants) |
| **Access control** | Missing `onlyOwner`/role checks, unprotected `init`, public critical functions |
| **Integer issues** | Over/underflow (pre-0.8 or `unchecked`), precision/rounding, truncation |
| **Oracle manipulation** | Spot-price from a DEX manipulable via flash loan; use TWAP |
| **Flash loan attacks** | Borrow huge, manipulate state/price, profit, repay in one tx |
| **Price/accounting errors** | Share inflation, first-depositor, fee-on-transfer/rebasing token assumptions |
| **Improper validation** | Unchecked return values, missing slippage/deadline, `tx.origin` auth |
| **Front-running / MEV** | Sandwiching, unprotected commit-reveal |
| **Signature issues** | Replay (no nonce/chainid), malleability, missing EIP-712 domain |
| **DoS** | Unbounded loops, griefing via revert, gas limits |
| **Upgradeability** | Storage collision, uninitialized proxy, `delegatecall` to attacker |
| **Logic/economic** | Protocol-specific invariants broken |

## Workflow
1. Read docs/whitepaper → understand **intended invariants** (what must always hold).
2. Map privileged roles, external calls, money flows, trust assumptions.
3. Read the code (start with entry points handling funds).
4. Write **PoC exploits in [Foundry](https://book.getfoundry.sh/)** forking mainnet — this is the expected proof on competitive platforms.
5. Check known patterns; diff against audited references (OpenZeppelin).

## Tooling
- [Foundry](https://book.getfoundry.sh/) (test/fuzz/fork), Hardhat
- Static: [Slither](https://github.com/crytic/slither), [Aderyn](https://github.com/Cyfrin/aderyn)
- Fuzzing/invariant: [Echidna](https://github.com/crytic/echidna), [Medusa](https://github.com/crytic/medusa), Foundry invariant tests
- Symbolic: [Mythril](https://github.com/Consensys/mythril), [Halmos](https://github.com/a16z/halmos)
- Explorers/decompilers: Etherscan, [heimdall](https://github.com/Jon-Becker/heimdall-rs), [Dedaub](https://app.dedaub.com/)

## Where to hunt
- **Bug bounty**: [Immunefi](https://immunefi.com), [HackenProof](https://hackenproof.com)
- **Competitive audits**: [Code4rena](https://code4rena.com), [Sherlock](https://sherlock.xyz), [Cantina](https://cantina.xyz), [CodeHawks](https://codehawks.cyfrin.io)

## Reporting note
Severity is usually tied to **funds at risk**. Provide a runnable Foundry PoC, the exact invariant broken, and realistic preconditions. Respect Immunefi's PoC and no-mainnet-exploitation rules (test on forks/testnets).

## Also: Web2 side of Web3
Don't forget exchanges/dApps have normal web/API/cloud surfaces (frontends, APIs, cloud, admin) — often easier bugs than the contracts.
