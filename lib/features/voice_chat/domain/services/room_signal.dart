/// Sự kiện phòng thoại báo về app
sealed class RoomSignal {
  const RoomSignal();
}

/// Track tiếng của agent đã vào phòng
class AgentJoined extends RoomSignal {
  const AgentJoined();
}

class AgentLeft extends RoomSignal {
  const AgentLeft();
}

class RoomReconnecting extends RoomSignal {
  const RoomReconnecting();
}

class RoomRestored extends RoomSignal {
  const RoomRestored();
}

class RoomLost extends RoomSignal {
  const RoomLost();
}

/// Tin nhắn của agent qua data channel
class AgentMessage extends RoomSignal {
  final String type;
  final String messageId;
  final Map<String, dynamic> payload;

  const AgentMessage(this.type, {this.messageId = '', this.payload = const {}});
}
