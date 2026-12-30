public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesEvaluationConfiguration: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.DeploymentGatesEvaluationRule]
        public var dryRun: Bool?

        public init(rules: [Datadog.DeploymentGatesEvaluationRule], dryRun: Bool? = nil) {
            self.rules = rules
            self.dryRun = dryRun
        }
    }
}
