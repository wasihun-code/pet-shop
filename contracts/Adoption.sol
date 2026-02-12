// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.5.16;

contract Adoption {
    address[16] public adopters;

    // adopt a pet
    function adopt(uint petId) public returns (uint) {
        require(
            petId >= 0 && petId <= 15,
            "Pet ID must be between 0 and 15 inclusive."
        );
        adopters[petId] = msg.sender;

        return petId;
    }

    // retrieve the adopter
    function getAdopters() public view returns (address[16] memory) {
        return adopters;
    }
}
