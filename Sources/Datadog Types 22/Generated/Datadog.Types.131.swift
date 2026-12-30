public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeploymentRuleParamsDataAttributes: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool
        public var name: String
        public var options: Datadog.DeploymentRulesOptions

        public init(dryRun: Bool, name: String, options: Datadog.DeploymentRulesOptions) {
            self.dryRun = dryRun
            self.name = name
            self.options = options
        }
    }
}
