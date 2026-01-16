// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter {
    function getPrice(AggregatorV3Interface priceFeed) internal view  returns(uint256){
        // Address ETH/USD: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        // ABI
        
        (, int256 price,,,) = priceFeed.latestRoundData();
        // price of ETH in terms of USD (without decial place), lets change to Wei
        // 2000.00000000
        return uint256(price * 1e10);
    }

    function getConversionRate(uint256 ethAmt, AggregatorV3Interface priceFeed) internal view returns(uint256){
      uint256 ethPrice = getPrice(priceFeed);
      uint256 ethAmtInUSD = (ethPrice * ethAmt) / 1e18;
      // The line uint256 ethAmountInUsd = (ethPrice * ethAmount) results in a value with a precision of 1e18 * 1e18 = 1e36. To bring the precision of ethAmountInUsd back to 1e18, we need to divide the result by 1e18.
      return ethAmtInUSD;
    }

}

