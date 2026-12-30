public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyKubernetesScopeRule: Hashable, Sendable, JSON.Coded {
        public var targetNamespaces: [String]

        public init(targetNamespaces: [String]) {
            self.targetNamespaces = targetNamespaces
        }
    }
}
