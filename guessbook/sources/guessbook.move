
module guessbook::guessbook;
use sui::sui::SUI;
use std::string::String;
const MAX_MESSAGE_LENGTH: u64 = 280;
const EInvalidLength: u64 = 0;

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

public struct Message has store {
    sender : address,
    content: String,
}

public struct Guestbook has key, store{
    id : UID,
    messages: vector<Message>,
    no_of_messages: u64,
}

fun init(ctx : &mut TxContext) {
     let guestbook = Guestbook { 
        id: object::new(ctx), 
        messages: vector::empty<Message>(), 
        no_of_messages: 0,
    };

    sui::transfer::share_object(guestbook);
}

public fun post_message(guestbook: &mut Guestbook, message: Message) {
    vector::push_back(&mut guestbook.messages, message);
    guestbook.no_of_messages = guestbook.no_of_messages + 1;
}

public fun create_message(message: String, ctx : &mut TxContext): Message {
    assert(std::string::length(&message) <= MAX_MESSAGE_LENGTH, EInvalidLength);
    Message {
        sender: ctx.sender(),
        content: message,
    }
}
    

