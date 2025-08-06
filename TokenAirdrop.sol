// SPDX-License-Identifier: MIT
// © 2025 Your Name or Organization

pragma solidity ^0.8.0;

/*

*/

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
}

contract TokenAirdrop {
    address public owner;
    bool public initialized;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function initialize() external {
        require(!initialized, "Already initialized");
        owner = msg.sender;
        initialized = true;
    }

    /**
     * @notice Airdrop tokens to a list of addresses
     * @param token Address of the ERC20 token contract
     * @param recipients Array of addresses to receive tokens
     * @param amounts Array of amounts to send to each address
     */
    function airdrop(address token, address[] calldata recipients, uint[] calldata amounts) external onlyOwner {
        require(recipients.length == amounts.length, "Array length mismatch");

        for (uint i = 0; i < recipients.length; i++) {
            IERC20(token).transfer(recipients[i], amounts[i]);
        }
    }

    function withdrawTokens(address token, uint amount) external onlyOwner {
        IERC20(token).transfer(owner, amount);
    }
}
