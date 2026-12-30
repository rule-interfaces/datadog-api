public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStepRelationships: Hashable, Sendable, JSON.Coded {
        public var targets: Datadog.EscalationTargets?

        public init(targets: Datadog.EscalationTargets? = nil) {
            self.targets = targets
        }
    }
}
