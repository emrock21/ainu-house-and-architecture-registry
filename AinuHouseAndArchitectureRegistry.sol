// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract AinuHouseAndArchitectureRegistry {

    struct ArchitectureTradition {
        string structureType;       // cise, porches, storage huts
        string materials;           // reed, bamboo, birch bark, timber
        string constructionMethods; // binding, layering, thatching
        string spatialLayout;       // hearth placement, entrances, ritual zones
        string symbolism;           // cosmological meaning, kamuy orientation
        string culturalContext;     // seasonal use, clan roles, domestic rituals
        address creator;
        uint256 likes;
        uint256 dislikes;
        uint256 createdAt;
    }

    struct ArchitectureInput {
        string structureType;
        string materials;
        string constructionMethods;
        string spatialLayout;
        string symbolism;
        string culturalContext;
    }

    ArchitectureTradition[] public traditions;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event ArchitectureRecorded(uint256 indexed id, string structureType, address indexed creator);
    event ArchitectureVoted(uint256 indexed id, bool like, uint256 likes, uint256 dislikes);

    constructor() {
        traditions.push(
            ArchitectureTradition({
                structureType: "Example (replace manually)",
                materials: "example",
                constructionMethods: "example",
                spatialLayout: "example",
                symbolism: "example",
                culturalContext: "example",
                creator: address(0),
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );
    }

    function recordArchitecture(ArchitectureInput calldata a) external {
        traditions.push(
            ArchitectureTradition({
                structureType: a.structureType,
                materials: a.materials,
                constructionMethods: a.constructionMethods,
                spatialLayout: a.spatialLayout,
                symbolism: a.symbolism,
                culturalContext: a.culturalContext,
                creator: msg.sender,
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );

        emit ArchitectureRecorded(traditions.length - 1, a.structureType, msg.sender);
    }

    function voteArchitecture(uint256 id, bool like) external {
        require(id < traditions.length, "Invalid ID");
        require(!hasVoted[id][msg.sender], "Already voted");

        hasVoted[id][msg.sender] = true;
        ArchitectureTradition storage a = traditions[id];

        if (like) a.likes++;
        else a.dislikes++;

        emit ArchitectureVoted(id, like, a.likes, a.dislikes);
    }

    function totalArchitectures() external view returns (uint256) {
        return traditions.length;
    }
}
