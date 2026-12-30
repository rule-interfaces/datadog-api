public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CSMThreatsAgentEvent]?
        public var meta: Datadog.CSMThreatsAgentEventsResponseMetadata?

        public init(data: [Datadog.CSMThreatsAgentEvent]? = nil, meta: Datadog.CSMThreatsAgentEventsResponseMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
