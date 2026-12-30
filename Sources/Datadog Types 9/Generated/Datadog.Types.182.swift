public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterRulesTarget: Hashable, Sendable, JSON.Coded {
        public var ruleId: String?
        public var ruleName: String?
        public var tags: Datadog.ApplicationSecurityWafExclusionFilterRulesTargetTags?

        public init(ruleId: String? = nil, ruleName: String? = nil, tags: Datadog.ApplicationSecurityWafExclusionFilterRulesTargetTags? = nil) {
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.tags = tags
        }
    }
}
