// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {Blobhash} from "../src/Blobhash.sol";

contract BlobhashTest is Test {
    Blobhash public blobhashContract;

    function setUp() public {
        blobhashContract = new Blobhash();
    }

    function test_Increment() public {
        uint256[] memory blobIndices = new uint256[](1);
        blobIndices[0] = 0;

        bytes32[] memory blobHashes = new bytes32[](1);
        blobHashes[0] = keccak256(abi.encode(0));
        vm.blobhashes(blobHashes);

        assertEq(blobhashContract.getIndices(blobIndices), blobHashes);
    }
}
