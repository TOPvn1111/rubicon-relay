![Rubicon Relay](assets/banner.svg)

# Rubicon Relay — User Guide

**Live demo:** https://topvn1111.github.io/rubicon-relay/ · **Arena:** https://arena.mainnet.romeprotocol.xyz/apps/rubicon-relay · **X:** https://x.com/SeimokuZ

Verifiable EVM and Solana quests that help Arena apps earn their first users.

Rubicon Relay is a non-custodial quest registry on Rome. Apps create quests, users complete them from their own wallet, and every completion is recorded on-chain with a proof hash. The contract never holds or moves user funds, and each wallet can complete a quest only once, which keeps results public and anti-Sybil by design.

## Testnet deployment (Rome Hadrian, chain 200010)

- Contract: `0x7fd9c7df675fb39d499dfbd58c17a7153f860ec0`
- Explorer: https://explorer.hadrian.testnet.romeprotocol.xyz/address/0x7fd9c7df675fb39d499dfbd58c17a7153f860ec0
- Deploy transaction: https://explorer.hadrian.testnet.romeprotocol.xyz/tx/0xf710a82da0e8f9ef80eae1a9e73bb9c4ba472ceb183e8ed70124d89864f817f4
- Source: [`contracts/RubiconRelay.sol`](contracts/RubiconRelay.sol)
- RPC: `https://hadrian.testnet.romeprotocol.xyz/`
- Gas token: USDC (testnet)

## How to use it

### 1. Add the Rome Hadrian network to your wallet

- Network name: Rome Hadrian
- RPC URL: `https://hadrian.testnet.romeprotocol.xyz/`
- Chain ID: `200010`
- Currency symbol: `USDC`
- Block explorer: https://explorer.hadrian.testnet.romeprotocol.xyz

Get testnet USDC for gas by bridging test USDC to Hadrian with the Rome Bridge: https://bridge-api.devnet.romeprotocol.xyz/?chain=200010

### 2. Create a quest (app builders)

Call `createQuest(bytes32 questId, string metadataURI)` on the contract. The quest, its creator and its metadata link are stored on-chain and a `QuestCreated` event is emitted.

### 3. Complete a quest (users)

Call `completeQuest(bytes32 questId, bytes32 proofHash)` from your own wallet. Your completion is recorded once per wallet per quest and a `QuestCompleted` event is emitted. Anyone can verify completions on the explorer or by reading `hasCompleted(questId, wallet)` and `quests(questId)`.

## First quest

Quest `0x0000000000000000000000000000000000000000000000000000000000000001` was created and completed on Hadrian as the first end-to-end test; both transactions are visible on the contract explorer page above.

## Brand assets

- Logo: [`assets/logo.svg`](assets/logo.svg)
- Banner: [`assets/banner.svg`](assets/banner.svg)

## Safety

- Rubicon Relay is non-custodial: the contract cannot hold, move or withdraw your funds.
- Always check the network (Rome Hadrian, chain 200010 for testnet) and contract address before signing.
- Testnet tokens have no real value.

## Roadmap

Registered ✓ · Planned ✓ (+100 Laurels) · Built on testnet ✓ · Used on testnet ✓ · Next: live on Rubicon mainnet infrastructure, then first Rubicon infra users.
