public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeploymentRuleParamsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateDeploymentRuleParamsDataAttributes
        public let type: Datadog.CreateDeploymentRuleParamsData.TypeValue

        public init(attributes: Datadog.CreateDeploymentRuleParamsDataAttributes) {
            self.attributes = attributes
            self.type = .deploymentRule
        }

        private init(attributes: Datadog.CreateDeploymentRuleParamsDataAttributes, type: Datadog.CreateDeploymentRuleParamsData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateDeploymentRuleParamsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDeploymentRuleParamsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentRule = "deployment_rule"
    }
}
