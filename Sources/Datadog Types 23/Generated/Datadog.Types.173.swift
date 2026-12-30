public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeploymentRuleResponseDataAttributes
        public var id: String
        public let type: Datadog.DeploymentRuleResponseData.TypeValue

        public init(attributes: Datadog.DeploymentRuleResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deploymentRule
        }

        private init(attributes: Datadog.DeploymentRuleResponseDataAttributes, id: String, type: Datadog.DeploymentRuleResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DeploymentRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deploymentRule = "deployment_rule"
    }
}
