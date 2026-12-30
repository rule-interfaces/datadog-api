public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsIntegrationModel: Hashable, Sendable, JSON.Coded {
        public var hasAccess: Bool
        public var id: String
        public var integration: String
        public var integrationDisplayName: String
        public var jsonSchema: Bool
        public var modelDisplayName: String
        public var modelId: String
        public var provider: String
        public var providerDisplayName: String
        public var regionPrefixOverrides: [String: String]?

        public init(
            hasAccess: Bool,
            id: String,
            integration: String,
            integrationDisplayName: String,
            jsonSchema: Bool,
            modelDisplayName: String,
            modelId: String,
            provider: String,
            providerDisplayName: String,
            regionPrefixOverrides: [String: String]? = nil
        ) {
            self.hasAccess = hasAccess
            self.id = id
            self.integration = integration
            self.integrationDisplayName = integrationDisplayName
            self.jsonSchema = jsonSchema
            self.modelDisplayName = modelDisplayName
            self.modelId = modelId
            self.provider = provider
            self.providerDisplayName = providerDisplayName
            self.regionPrefixOverrides = regionPrefixOverrides
        }
    }
}
