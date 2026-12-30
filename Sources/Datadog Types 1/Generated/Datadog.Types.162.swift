public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyRulesetOverride: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool
        public var enabled: Bool
        public var id: String

        public init(blocking: Bool, enabled: Bool, id: String) {
            self.blocking = blocking
            self.enabled = enabled
            self.id = id
        }
    }
}
