public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerOrgDisableResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomerOrgDisableResponseData

        public init(data: Datadog.CustomerOrgDisableResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayDiscoveredModelListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayDiscoveredModelResource]

        public init(data: [Datadog.AiGatewayDiscoveredModelResource]) {
            self.data = data
        }
    }
}
