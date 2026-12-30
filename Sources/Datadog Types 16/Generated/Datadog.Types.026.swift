public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTag]

        public init(data: [Datadog.CostTag]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CsmAgentData]?
        public var meta: Datadog.CSMAgentsMetadata?

        public init(data: [Datadog.CsmAgentData]? = nil, meta: Datadog.CSMAgentsMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
