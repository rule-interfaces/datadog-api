public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var parameters: Datadog.ApplicationSecurityWafCustomRuleConditionParameters

        public init(operator: String, parameters: Datadog.ApplicationSecurityWafCustomRuleConditionParameters) {
            self.`operator` = `operator`
            self.parameters = parameters
        }
    }
}
