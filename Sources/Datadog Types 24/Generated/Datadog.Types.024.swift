public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeploymentRuleParamsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateDeploymentRuleParamsDataAttributes
        public let type: Datadog.UpdateDeploymentRuleParamsData.TypeValue

        public init(attributes: Datadog.UpdateDeploymentRuleParamsDataAttributes) {
            self.attributes = attributes
            self.type = .deploymentRule
        }

        private init(attributes: Datadog.UpdateDeploymentRuleParamsDataAttributes, type: Datadog.UpdateDeploymentRuleParamsData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateDeploymentRuleParamsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateDeploymentRuleParamsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentRule = "deployment_rule"
    }
}
