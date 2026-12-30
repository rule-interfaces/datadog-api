public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayDeletionReviewAttributes: Hashable, Sendable, JSON.Coded {
        public var effects: [Datadog.AiGatewayDeletionEffect]
        public var name: String

        public init(effects: [Datadog.AiGatewayDeletionEffect], name: String) {
            self.effects = effects
            self.name = name
        }
    }
}
