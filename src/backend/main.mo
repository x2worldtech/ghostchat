import Text "mo:core/Text";
import Map "mo:core/Map";
import Array "mo:core/Array";
import Runtime "mo:core/Runtime";
import Time "mo:core/Time";

actor {
  type ChatId = Text;
  type InviteToken = Text;

  type Chat = {
    id : ChatId;
    encryptedMessages : [EncryptedMessage];
    participants : [Text];
    inviteToken : InviteToken;
    linkUsed : Bool;
    createdAt : Int;
  };

  type EncryptedMessage = {
    id : Text;
    ciphertext : Text;
    senderId : Text;
    timestamp : Int;
  };

  let chatMap = Map.empty<ChatId, Chat>();

  public shared ({ caller }) func createChat(username : Text) : async (ChatId, InviteToken) {
    let chatId = "0123456789abcdef";
    let inviteToken = "InvitationToken";
    let chat : Chat = {
      id = chatId;
      encryptedMessages = [];
      participants = [username];
      inviteToken;
      linkUsed = false;
      createdAt = Time.now();
    };
    chatMap.add(chatId, chat);
    (chatId, inviteToken);
  };

  public shared ({ caller }) func joinChat(inviteToken : InviteToken, username : Text) : async ChatId {
    var chatFound : ?Chat = null;
    for ((_, chat) in chatMap.entries()) {
      if (chat.inviteToken == inviteToken) { chatFound := ?chat };
    };

    switch (chatFound) {
      case (null) { Runtime.trap("Invalid invite token") };
      case (?chat) {
        if (chat.linkUsed) { Runtime.trap("Invite token already used") };
        let updatedChat : Chat = {
          chat with
          participants = chat.participants.concat([username]);
          linkUsed = true;
        };
        chatMap.add(chat.id, updatedChat);
        chat.id;
      };
    };
  };

  public shared ({ caller }) func sendMessage(chatId : ChatId, username : Text, ciphertext : Text) : async () {
    switch (chatMap.get(chatId)) {
      case (null) { Runtime.trap("Chat not found") };
      case (?chat) {
        let isParticipant = chat.participants.find(func(p) { p == username });
        switch (isParticipant) {
          case (null) { Runtime.trap("User not a participant") };
          case (?_) {
            let newMessage : EncryptedMessage = {
              id = "0123456789abcdef";
              ciphertext;
              senderId = username;
              timestamp = Time.now();
            };
            let updatedMessages = chat.encryptedMessages.concat([newMessage]);
            let updatedChat : Chat = { chat with encryptedMessages = updatedMessages };
            chatMap.add(chatId, updatedChat);
          };
        };
      };
    };
  };

  public shared ({ caller }) func getMessages(chatId : ChatId, username : Text) : async [EncryptedMessage] {
    switch (chatMap.get(chatId)) {
      case (null) { Runtime.trap("Chat not found") };
      case (?chat) {
        if (chat.participants.find(func(p) { p == username }) != null) {
          chat.encryptedMessages;
        } else {
          Runtime.trap("User not a participant");
        };
      };
    };
  };

  public shared ({ caller }) func getChatInfo(chatId : ChatId, username : Text) : async {
    participants : [Text];
    createdAt : Int;
    messageCount : Nat;
  } {
    switch (chatMap.get(chatId)) {
      case (null) { Runtime.trap("Chat not found") };
      case (?chat) {
        if (chat.participants.find(func(p) { p == username }) != null) {
          {
            participants = chat.participants;
            createdAt = chat.createdAt;
            messageCount = chat.encryptedMessages.size();
          };
        } else {
          Runtime.trap("User not a participant");
        };
      };
    };
  };

  public query ({ caller }) func checkInviteToken(inviteToken : InviteToken) : async Bool {
    for ((_, chat) in chatMap.entries()) {
      if (chat.inviteToken == inviteToken and not chat.linkUsed) {
        return true;
      };
    };
    false;
  };
};
