const Adoption = artifacts.require("Adoption");

contract("Adoption", (accounts) => {
  let adoption;
  let expectedAdopter;
  let expectedPetId = 8;

  before(async () => {
    adoption = await Adoption.deployed();
  });

  describe("Test Adoption", async () => {
    before("adopt a pet using first account", async () => {
      await adoption.adopt(expectedPetId, { from: accounts[0] });
      expectedAdopter = accounts[0];
    });

    it("can fetch the address of an owner using pet id", async () => {
      const adopter = await adoption.adopters[expectedPetId];

      assert.equal(adopter, expectedAdopter);
    });

    it("should retrieve all pet owners", async () => {
      const adopters = await adoption.getAdopters();

      console.log("expected adopter", expectedAdopter);
      console.log("returned adopter", adopters[expectedPetId]);
      console.log(typeof adopters[expectedAdopter], adopters.length);
      console.log(adopters.map((a) => a));
      assert.equal(
        adopters[8],
        expectedAdopter,
        "The owner of the adopted pet should be in the collection.",
      );

      // assert.strictEqual(
      //   adopters[8],
      //   expectedAdopter,
      //   "Owner of the adopted pet should match first account",
      // );
    });
  });
});
