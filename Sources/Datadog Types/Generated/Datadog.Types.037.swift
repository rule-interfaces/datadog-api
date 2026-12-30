public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayModelGroupResource]

        public init(data: [Datadog.AiGatewayModelGroupResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelGroupResource

        public init(data: Datadog.AiGatewayModelGroupResource) {
            self.data = data
        }
    }
}
