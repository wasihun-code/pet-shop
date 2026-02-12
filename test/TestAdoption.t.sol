// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.5.0;

import "truffle/Assert.sol";
import "truffle/DeployedAddresses.sol";
import "../contracts/Adoption.sol";

contract TestAdoption {
    // get address of the contract to be tested
    Adoption adoption = Adoption(DeployedAddresses.Adoption());

    uint expectedPetId = 8;

    address expectedAdopter = address(this);

    function testAdopt() public {
        uint petId = adoption.adopt(expectedPetId);
        Assert.equal(
            petId,
            expectedPetId,
            "Adoption of the expected should match the return"
        );
    }

    function testRetrievalOfAllAdopters() public {
        address[16] memory adoptersReturned = adoption.getAdopters();

        Assert.equal(
            adoptersReturned[expectedPetId],
            expectedAdopter,
            "Return of adopters should match with public getter"
        );
    }
}

