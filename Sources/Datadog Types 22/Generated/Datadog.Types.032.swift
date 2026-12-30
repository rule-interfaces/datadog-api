public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSEventBridgeListResponseData

        public init(data: Datadog.AWSEventBridgeListResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyProductsList: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TenancyProductsData]

        public init(data: [Datadog.TenancyProductsData]) {
            self.data = data
        }
    }
}
