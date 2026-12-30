public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesMonitorRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.DeploymentGatesMonitorRule.TypeValue
        public var dryRun: Bool?
        public var options: Datadog.DeploymentGatesMonitorRuleOptions?

        public init(name: String, dryRun: Bool? = nil, options: Datadog.DeploymentGatesMonitorRuleOptions? = nil) {
            self.name = name
            self.dryRun = dryRun
            self.options = options
            self.type = .monitor
        }

        private init(name: String, type: Datadog.DeploymentGatesMonitorRule.TypeValue, dryRun: Bool?, options: Datadog.DeploymentGatesMonitorRuleOptions?) {
            self.name = name
            self.type = type
            self.dryRun = dryRun
            self.options = options
        }
    }
}

extension Datadog.DeploymentGatesMonitorRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesMonitorRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitor
    }
}
