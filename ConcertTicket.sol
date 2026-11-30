
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract ConcertTicket {

    struct Ticket {
        address buyer;
        bool isPurchased;
    }

    mapping(address => Ticket) public tickets;

    uint256 public ticketPrice = 10000000000000000;

    function buyTicket() public payable {
        require(msg.value == ticketPrice, "Incorrect payment");
        require(!tickets[msg.sender].isPurchased, "Already purchased");

        tickets[msg.sender] = Ticket(msg.sender, true);
    }

    function checkTicket() public view returns (bool) {
        return tickets[msg.sender].isPurchased;
    }

    function getTicket(address _buyer)
        public
        view
        returns (address, bool)
    {
        return (
            tickets[_buyer].buyer,
            tickets[_buyer].isPurchased
        );
    }
}
