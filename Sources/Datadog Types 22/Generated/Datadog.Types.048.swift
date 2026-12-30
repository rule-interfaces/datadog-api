public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRoutingRuleResource

        public init(data: Datadog.AiGatewayRoutingRuleResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayRoutingRuleResource]

        public init(data: [Datadog.AiGatewayRoutingRuleResource]) {
            self.data = data
        }
    }
}
