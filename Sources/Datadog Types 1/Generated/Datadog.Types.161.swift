public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyRuleOverride: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool
        public var enabled: Bool
        public var id: String
        public var extendedDataCollection: Bool?

        public init(blocking: Bool, enabled: Bool, id: String, extendedDataCollection: Bool? = nil) {
            self.blocking = blocking
            self.enabled = enabled
            self.id = id
            self.extendedDataCollection = extendedDataCollection
        }
    }
}
