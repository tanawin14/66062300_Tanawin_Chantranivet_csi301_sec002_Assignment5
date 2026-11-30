
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract ProductInventory {

    struct Product {
        string name;
        uint256 price;
        uint256 quantity;
    }

    mapping(uint256 => Product) public products;

    uint256 public productCount;

    function addProduct(
        string memory _name,
        uint256 _price,
        uint256 _quantity
    ) public {
        productCount++;

        products[productCount] = Product(
            _name,
            _price,
            _quantity
        );
    }

    function getProduct(uint256 _id)
        public
        view
        returns (string memory, uint256, uint256)
    {
        require(_id > 0 && _id <= productCount, "Product not found");

        Product memory product = products[_id];

        return (
            product.name,
            product.price,
            product.quantity
        );
    }
}
