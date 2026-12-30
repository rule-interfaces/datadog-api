public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDimensionsMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.BillingDimensionsMappingBodyItem]?

        public init(data: [Datadog.BillingDimensionsMappingBodyItem]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostByOrgResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostByOrg]?

        public init(data: [Datadog.CostByOrg]? = nil) {
            self.data = data
        }
    }
}
