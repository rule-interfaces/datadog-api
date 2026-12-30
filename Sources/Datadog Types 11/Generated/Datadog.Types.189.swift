public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyAWSScope: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.ExecutionPolicyAWSScopeRule]

        public init(rules: [Datadog.ExecutionPolicyAWSScopeRule]) {
            self.rules = rules
        }
    }
}
