public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesFDDRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.DeploymentGatesFDDRule.TypeValue
        public var dryRun: Bool?
        public var options: Datadog.DeploymentGatesFDDRuleOptions?

        public init(name: String, dryRun: Bool? = nil, options: Datadog.DeploymentGatesFDDRuleOptions? = nil) {
            self.name = name
            self.dryRun = dryRun
            self.options = options
            self.type = .faultyDeploymentDetection
        }

        private init(name: String, type: Datadog.DeploymentGatesFDDRule.TypeValue, dryRun: Bool?, options: Datadog.DeploymentGatesFDDRuleOptions?) {
            self.name = name
            self.type = type
            self.dryRun = dryRun
            self.options = options
        }
    }
}

extension Datadog.DeploymentGatesFDDRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesFDDRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case faultyDeploymentDetection = "faulty_deployment_detection"
    }
}
