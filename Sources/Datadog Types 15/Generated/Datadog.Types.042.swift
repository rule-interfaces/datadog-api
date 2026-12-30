public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatchData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.WatchData.TypeValue
        public var attributes: Datadog.WatchDataAttributes?
        public var id: String?

        public init(attributes: Datadog.WatchDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumReplayWatch
        }

        private init(type: Datadog.WatchData.TypeValue, attributes: Datadog.WatchDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.WatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumReplayWatch = "rum_replay_watch"
    }
}
