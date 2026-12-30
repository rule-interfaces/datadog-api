public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewershipHistorySessionData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ViewershipHistorySessionData.TypeValue
        public var attributes: Datadog.ViewershipHistorySessionDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ViewershipHistorySessionDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumReplaySession
        }

        private init(type: Datadog.ViewershipHistorySessionData.TypeValue, attributes: Datadog.ViewershipHistorySessionDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ViewershipHistorySessionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ViewershipHistorySessionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumReplaySession = "rum_replay_session"
    }
}
