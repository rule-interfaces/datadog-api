public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var tiers: [Datadog.AiGatewayRoutingRuleTierRequest]
        public var description: String?
        public var displayName: String?
        public var fallbackStatusCodes: [Int32]?
        public var initialBindings: [Datadog.AiGatewayProviderInitialBinding]?

        public init(
            slug: String,
            tiers: [Datadog.AiGatewayRoutingRuleTierRequest],
            description: String? = nil,
            displayName: String? = nil,
            fallbackStatusCodes: [Int32]? = nil,
            initialBindings: [Datadog.AiGatewayProviderInitialBinding]? = nil
        ) {
            self.slug = slug
            self.tiers = tiers
            self.description = description
            self.displayName = displayName
            self.fallbackStatusCodes = fallbackStatusCodes
            self.initialBindings = initialBindings
        }
    }
}
