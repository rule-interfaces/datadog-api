public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClientIdentityAllowlist: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.ObservabilityPipelineClientIdentityRule]

        public init(rules: [Datadog.ObservabilityPipelineClientIdentityRule]) {
            self.rules = rules
        }
    }
}
