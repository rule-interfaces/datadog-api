public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostFacetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CsmUnifiedHostFacetData]

        public init(data: [Datadog.CsmUnifiedHostFacetData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CsmUnifiedHostData]
        public var meta: Datadog.CsmUnifiedHostsMeta

        public init(data: [Datadog.CsmUnifiedHostData], meta: Datadog.CsmUnifiedHostsMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
