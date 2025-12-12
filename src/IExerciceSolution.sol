// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IExerciceSolution is IERC20 {
    // 👇 ajouté pour l'Evaluator : il appelle symbol()
    function symbol() external view returns (string memory);

    // Fonctions demandées par le TD
    function getToken() external returns (bool);

    function buyToken() external payable returns (bool);

    function isCustomerWhiteListed(address customer)
        external
        view
        returns (bool);

    function customerTierLevel(address customer)
        external
        view
        returns (uint256);

    function setWhiteListed(address customer, bool isWhitelisted) external;

    function setTier(address customer, uint256 tier) external;
}
