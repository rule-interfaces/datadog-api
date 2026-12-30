public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelsByCanonicalAttributes: Hashable, Sendable, JSON.Coded {
        public var modelIdCanonical: String
        public var providers: [Datadog.AiGatewayProviderModelEntry]

        public init(modelIdCanonical: String, providers: [Datadog.AiGatewayProviderModelEntry]) {
            self.modelIdCanonical = modelIdCanonical
            self.providers = providers
        }
    }
}
