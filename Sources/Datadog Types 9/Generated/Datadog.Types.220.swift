public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterConditionParameters: Hashable, Sendable, JSON.Coded {
        public var inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput]
        public var list: [String]?
        public var options: Datadog.ApplicationSecurityWafCustomRuleConditionOptions?
        public var regex: String?

        public init(
            inputs: [Datadog.ApplicationSecurityWafExclusionFilterInput],
            list: [String]? = nil,
            options: Datadog.ApplicationSecurityWafCustomRuleConditionOptions? = nil,
            regex: String? = nil
        ) {
            self.inputs = inputs
            self.list = list
            self.options = options
            self.regex = regex
        }
    }
}
