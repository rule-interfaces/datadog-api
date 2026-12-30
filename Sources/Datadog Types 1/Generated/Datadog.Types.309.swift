public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleConditionOptions: Hashable, Sendable, JSON.Coded {
        public var caseSensitive: Bool?
        public var minLength: Int64?

        public init(caseSensitive: Bool? = nil, minLength: Int64? = nil) {
            self.caseSensitive = caseSensitive
            self.minLength = minLength
        }
    }
}
