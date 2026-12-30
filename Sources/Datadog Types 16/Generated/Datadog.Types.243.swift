public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderRelationships: Hashable, Sendable, JSON.Coded {
        public var models: Datadog.AiGatewayProviderModelsRelationship

        public init(models: Datadog.AiGatewayProviderModelsRelationship) {
            self.models = models
        }
    }
}
