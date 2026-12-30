public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyKubernetesScope: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.ExecutionPolicyKubernetesScopeRule]

        public init(rules: [Datadog.ExecutionPolicyKubernetesScopeRule]) {
            self.rules = rules
        }
    }
}
