public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayGovernanceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayGovernanceResource

        public init(data: Datadog.AiGatewayGovernanceResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIntegrationConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EntityIntegrationConfigData

        public init(data: Datadog.EntityIntegrationConfigData) {
            self.data = data
        }
    }
}
