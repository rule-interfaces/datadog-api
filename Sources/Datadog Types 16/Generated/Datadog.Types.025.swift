public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeySourcesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTagKeySource]

        public init(data: [Datadog.CostTagKeySource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTagKeyMetadata]

        public init(data: [Datadog.CostTagKeyMetadata]) {
            self.data = data
        }
    }
}
