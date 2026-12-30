public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterCondition: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var parameters: Datadog.ApplicationSecurityWafExclusionFilterConditionParameters

        public init(operator: String, parameters: Datadog.ApplicationSecurityWafExclusionFilterConditionParameters) {
            self.`operator` = `operator`
            self.parameters = parameters
        }
    }
}
