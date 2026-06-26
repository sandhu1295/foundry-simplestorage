//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    uint256 public myfavoriteNumber;
    // uint256[] listoffavoriteNumbers;

    People public pat = People({favoriteNumber: 2, name: "pat"});

    struct People {
        uint256 favoriteNumber;
        string name;
    }

    mapping(string => uint256) public nametoFavoriteNumber;

    People[] public listOfPeople;

    function store(uint256 _favoriteNumber) public {
        myfavoriteNumber = _favoriteNumber;
        myfavoriteNumber = _favoriteNumber + 1;
    }

    function retrieve() public view returns (uint256) {
        return myfavoriteNumber;
    }

    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(People(_favoriteNumber, _name));
        nametoFavoriteNumber[_name] = _favoriteNumber;
    }
}
