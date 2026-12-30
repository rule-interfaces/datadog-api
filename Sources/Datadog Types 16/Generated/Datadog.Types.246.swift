public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleOutput: Hashable, Sendable, JSON.Coded {
        public var attributes: [Datadog.ApplicationSecurityWafCustomRuleOutputAttribute]?
        public var event: Bool?
        public var keep: Bool?

        public init(attributes: [Datadog.ApplicationSecurityWafCustomRuleOutputAttribute]? = nil, event: Bool? = nil, keep: Bool? = nil) {
            self.attributes = attributes
            self.event = event
            self.keep = keep
        }
    }
}
