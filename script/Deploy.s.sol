// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "forge-std/Script.sol";
import "../src/MyERC20.sol";
import "../src/Evaluator.sol";

contract Deploy is Script {
    function run() external {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(privateKey);

        // 📌 valeurs retournées par ex1_getTickerAndSupply()
        string memory name_ = "TD2Token";
        string memory symbol_ = "amwh0lfc6";
        uint256 supply_ = 17523789000000000000000000;

        // 📌 déploiement de TON token
        MyERC20 token = new MyERC20(name_, symbol_, supply_);

        // 📌 adresse Evaluator SEPOLIA (dans ton .env)
        address evaluatorAddr = vm.envAddress("EVALUATOR_ADDRESS");

        // ATTENTION : Evaluator est payable → cast payable obligatoire
        Evaluator evaluator = Evaluator(payable(evaluatorAddr));

        // 📌 enregistrement de ton token dans l’evaluator
        evaluator.submitExercice(IExerciceSolution(address(token)));

        vm.stopBroadcast();
    }
}
