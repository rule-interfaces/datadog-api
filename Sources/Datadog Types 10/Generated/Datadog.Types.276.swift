public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesBitsDeploymentAnalysisRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.DeploymentGatesBitsDeploymentAnalysisRule.TypeValue
        public var dryRun: Bool?
        public var options: Datadog.DeploymentGatesBitsDeploymentAnalysisRuleOptions?

        public init(name: String, dryRun: Bool? = nil, options: Datadog.DeploymentGatesBitsDeploymentAnalysisRuleOptions? = nil) {
            self.name = name
            self.dryRun = dryRun
            self.options = options
            self.type = .bitsDeploymentAnalysis
        }

        private init(name: String, type: Datadog.DeploymentGatesBitsDeploymentAnalysisRule.TypeValue, dryRun: Bool?, options: Datadog.DeploymentGatesBitsDeploymentAnalysisRuleOptions?) {
            self.name = name
            self.type = type
            self.dryRun = dryRun
            self.options = options
        }
    }
}

extension Datadog.DeploymentGatesBitsDeploymentAnalysisRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentGatesBitsDeploymentAnalysisRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitsDeploymentAnalysis = "bits_deployment_analysis"
    }
}
