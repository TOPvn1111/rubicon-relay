// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title RubiconRelay
/// @notice Non-custodial quest registry for Rubicon Relay on Rome.
/// @dev Records quests and one completion per wallet per quest.
///      It never holds or moves user funds.
contract RubiconRelay {
    struct Quest {
        address creator;
        string metadataURI;
        uint256 completions;
        bool exists;
    }

    address public immutable owner;
    string public constant name = "Rubicon Relay";
    string public constant version = "0.1.0-testnet";

    mapping(bytes32 => Quest) public quests;
    mapping(bytes32 => mapping(address => bool)) public hasCompleted;
    mapping(bytes32 => mapping(address => bytes32)) public completionProof;

    event QuestCreated(bytes32 indexed questId, address indexed creator, string metadataURI);
    event QuestCompleted(bytes32 indexed questId, address indexed user, bytes32 proofHash);

    constructor() {
        owner = msg.sender;
    }

    function createQuest(bytes32 questId, string calldata metadataURI) external {
        require(questId != bytes32(0), "questId required");
        require(!quests[questId].exists, "quest exists");
        quests[questId] = Quest({
            creator: msg.sender,
            metadataURI: metadataURI,
            completions: 0,
            exists: true
        });
        emit QuestCreated(questId, msg.sender, metadataURI);
    }

    function completeQuest(bytes32 questId, bytes32 proofHash) external {
        Quest storage quest = quests[questId];
        require(quest.exists, "quest not found");
        require(!hasCompleted[questId][msg.sender], "already completed");
        hasCompleted[questId][msg.sender] = true;
        completionProof[questId][msg.sender] = proofHash;
        quest.completions += 1;
        emit QuestCompleted(questId, msg.sender, proofHash);
    }
}
