public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRulePolicy: Hashable, Sendable, JSON.Coded {
        public var policyId: String
        public var blocking: Bool?
        public var enabled: Bool?

        public init(policyId: String, blocking: Bool? = nil, enabled: Bool? = nil) {
            self.policyId = policyId
            self.blocking = blocking
            self.enabled = enabled
        }
    }
}
