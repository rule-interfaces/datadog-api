public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleScope: Hashable, Sendable, JSON.Coded {
        public var env: String
        public var service: String

        public init(env: String, service: String) {
            self.env = env
            self.service = service
        }
    }
}
