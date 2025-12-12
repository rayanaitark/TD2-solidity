// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "forge-std/Script.sol";
import "../src/AllInOne.sol";

contract DeployAllInOne is Script {

    function run() external {
        uint256 key = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(key);

        address payable evaluator = payable(vm.envAddress("EVALUATOR_ADDRESS"));

        // deploy AllInOne
        AllInOne allin = new AllInOne(evaluator);

        vm.stopBroadcast();

        console2.log("AllInOne deployed at:", address(allin));
    }
}
