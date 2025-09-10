// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title CoinLite
 * @dev A simple token-like smart contract with basic transfer functionality
 */
contract CoinLite {
    string public name = "CoinLite";
    string public symbol = "CLT";
    uint256 public totalSupply;

    mapping(address => uint256) public balances;

    event Transfer(address indexed from, address indexed to, uint256 amount);

    constructor(uint256 _initialSupply) {
        totalSupply = _initialSupply;
        balances[msg.sender] = _initialSupply; // assign all tokens to creator
    }

    // ✅ Function 1: Get balance
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }

    // ✅ Function 2: Transfer tokens
    function transfer(address _to, uint256 _amount) public returns (bool) {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        require(_to != address(0), "Invalid address");

        balances[msg.sender] -= _amount;
        balances[_to] += _amount;

        emit Transfer(msg.sender, _to, _amount);
        return true;
    }

    // ✅ Function 3: Mint new tokens
    function mint(uint256 _amount) public {
        require(_amount > 0, "Amount must be greater than zero");
        balances[msg.sender] += _amount;
        totalSupply += _amount;
    }
}
