// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "./IEvaluator.sol";
import "./MyERC20.sol";

contract AllInOne {

    IEvaluator public evaluator;

    constructor(address _evaluator) {
        evaluator = IEvaluator(_evaluator);
    }

    function completeWorkshop(
        string memory name_,
        string memory symbol_,
        uint256 supply_
    ) external payable {

        // 1️⃣ Déploiement de ton token
        MyERC20 token = new MyERC20(name_, symbol_, supply_);

        // 2️⃣ On déclare ton token à l’Evaluator
        evaluator.submitExercice(address(token));

        // 3️⃣ Exercice 4 : buyToken → toi en whitelist
        token.setWhiteListed(address(this), true);
        token.buyToken{value: 0.001 ether}();

        // 4️⃣ Ex6 : maintenant whitelist l’Evaluator
        token.setWhiteListed(address(evaluator), true);

        // 5️⃣ Ex8 : Tier 1 → évaluable
        token.setTier(address(evaluator), 1);
        evaluator.ex8_testTier1Listing();

        // 6️⃣ Ex9 : Tier 2 → évaluable
        token.setTier(address(evaluator), 2);
        evaluator.ex9_testTier2Listing();
    }
}
