public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.WatcherData.TypeValue
        public var attributes: Datadog.WatcherDataAttributes?
        public var id: String?

        public init(attributes: Datadog.WatcherDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumReplayWatcher
        }

        private init(type: Datadog.WatcherData.TypeValue, attributes: Datadog.WatcherDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.WatcherData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WatcherData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumReplayWatcher = "rum_replay_watcher"
    }
}
