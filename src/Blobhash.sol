// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Blobhash {
    function getIndices(uint256[] calldata blobIndices) public view returns (bytes32[] memory) {
        bytes32[] memory blobHashes = new bytes32[](blobIndices.length);
        for (uint256 i = 0; i < blobIndices.length; i++) {
            uint256 blobIndex = blobIndices[i];
            bytes32 blobHash = blobhash(blobIndex);
            require(blobHash != 0, "blob not found");
            blobHashes[i] = blobHash;
        }
        return blobHashes;
    }
}