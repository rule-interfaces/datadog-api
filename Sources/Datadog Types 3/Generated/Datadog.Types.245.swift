public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyAWSScopeRule: Hashable, Sendable, JSON.Coded {
        public var targetRegions: [String]

        public init(targetRegions: [String]) {
            self.targetRegions = targetRegions
        }
    }
}
