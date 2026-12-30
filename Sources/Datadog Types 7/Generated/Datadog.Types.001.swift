public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionIdData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SessionIdData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .rumReplaySession
        }

        private init(type: Datadog.SessionIdData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SessionIdData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SessionIdData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumReplaySession = "rum_replay_session"
    }
}
