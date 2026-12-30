public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMConfigData

        public init(data: Datadog.RUMConfigData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMEvent]?
        public var links: Datadog.RUMResponseLinks?
        public var meta: Datadog.RUMResponseMetadata?

        public init(data: [Datadog.RUMEvent]? = nil, links: Datadog.RUMResponseLinks? = nil, meta: Datadog.RUMResponseMetadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
