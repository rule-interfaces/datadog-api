public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeploymentRuleParamsDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var options: Datadog.DeploymentRulesOptions
        public var type: String
        public var dryRun: Bool?

        public init(name: String, options: Datadog.DeploymentRulesOptions, type: String, dryRun: Bool? = nil) {
            self.name = name
            self.options = options
            self.type = type
            self.dryRun = dryRun
        }
    }
}
