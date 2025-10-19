module day1::day1;
use sui::sui::SUI;
use sui::coin::Coin;

public struct Tipjar has key, store {
    id: UID,
    owner : address,
    balance: u64,
    no_of_tips: u64
}   

fun init(ctx : &mut TxContext) {
     let tipjar = Tipjar { 
        id: object::new(ctx), 
        owner: ctx.sender(), 
        balance: 0, 
        no_of_tips: 0 
    };

    sui::transfer::share_object(tipjar);
}

public fun tip(tipjar: &mut Tipjar, tip: Coin<SUI>) {
    tipjar.balance = tipjar.balance + sui::coin::value(&tip);
    tipjar.no_of_tips = tipjar.no_of_tips + 1;
    sui::transfer::public_transfer(tip, tipjar.owner);
}