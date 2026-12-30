public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WatcherData]

        public init(data: [Datadog.WatcherData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watch: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WatchData

        public init(data: Datadog.WatchData) {
            self.data = data
        }
    }
}
