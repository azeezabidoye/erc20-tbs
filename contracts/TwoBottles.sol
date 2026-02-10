// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

error InsufficientFunds();

contract TwoBottles {
    mapping(address => uint) _balances;

    // Event
    event Transfer(address indexed _from, address indexed _to, address _value);

    function name() public pure returns (string memory) {
        return "2bottles";
    }

    function symbol() public pure returns (string memory) {
        return "TBS";
    }

    function decimals() public pure returns (uint8) {
        return 18;
    }

    function totalSupply() public pure returns (uint256) {
        return 1 * 10 ** decimals();
    }

    function balanceOf(address account) public view returns (uint256) {
        return _balances[account];
    }

    function transfer(address _to, uint256 _value) public view returns () {
        if (balanceOf(msg.sender) < _value) revert InsufficientFunds();
        _balances[msg.sender] -= _value;
        _balances[_to] += _value;

        (bool success, ) = payable(_to).call{value: _value}("");
        emit Transfer(msg.sender, _to, _value);

        return success;
    }
}
