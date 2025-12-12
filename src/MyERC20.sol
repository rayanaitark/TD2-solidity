// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyERC20 is ERC20, Ownable {

    mapping(address => bool) public whitelist;
    mapping(address => uint256) public tier;

    uint256 public price = 0.0001 ether;

    constructor(
        string memory _name,
        string memory _symbol,
        uint256 _initialSupply
    )
        ERC20(_name, _symbol)
        Ownable(msg.sender)
    {
        _mint(msg.sender, _initialSupply);
    }

    function setWhiteListed(address customer, bool isWhitelisted)
        external
        onlyOwner
    {
        whitelist[customer] = isWhitelisted;
    }

    function isCustomerWhiteListed(address customer)
        external
        view
        returns (bool)
    {
        return whitelist[customer];
    }

    function setTier(address customer, uint256 _tier)
        external
        onlyOwner
    {
        tier[customer] = _tier;
    }

    function customerTierLevel(address customer)
        external
        view
        returns (uint256)
    {
        return tier[customer];
    }

    function getToken() external returns (bool) {
        require(whitelist[msg.sender], "Not whitelisted");
        _mint(msg.sender, 1 ether);
        return true;
    }

    function buyToken() external payable returns (bool) {
        require(whitelist[msg.sender], "Not whitelisted");

        uint256 t = tier[msg.sender];
        uint256 amount;
        
        if (t == 0) {
            revert("Tier 0 cannot buy");
        } else if (t == 1) {
            amount = msg.value / price;
        } else if (t == 2) {
            amount = 2 * (msg.value / price);
        } else {
            revert("Invalid tier");
        }

        require(amount > 0, "Amount too small");
        _mint(msg.sender, amount);
        return true;
    }
}
