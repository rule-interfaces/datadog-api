public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostFacetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CsmAgentlessHostFacetData]

        public init(data: [Datadog.CsmAgentlessHostFacetData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CsmAgentlessHostData]
        public var meta: Datadog.CsmSettingsMeta

        public init(data: [Datadog.CsmAgentlessHostData], meta: Datadog.CsmSettingsMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
