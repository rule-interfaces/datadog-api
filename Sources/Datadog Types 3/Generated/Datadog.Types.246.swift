public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyAzureScopeRule: Hashable, Sendable, JSON.Coded {
        public var targetSubscriptions: [String]

        public init(targetSubscriptions: [String]) {
            self.targetSubscriptions = targetSubscriptions
        }
    }
}
