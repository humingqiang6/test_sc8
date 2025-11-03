namespace py chat
namespace java chat

struct ChatMessage {
  1: required i64 id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string recipient,
  6: optional bool isSystem = false
}

service ChatService {
  void sendMessage(1: ChatMessage message),
  list<ChatMessage> getMessages(1: string user),
}