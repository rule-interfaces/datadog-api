public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeploymentRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ListDeploymentRulesResponseDataAttributes
        public var id: String
        public let type: Datadog.ListDeploymentRuleResponseData.TypeValue

        public init(attributes: Datadog.ListDeploymentRulesResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .listDeploymentRules
        }

        private init(attributes: Datadog.ListDeploymentRulesResponseDataAttributes, id: String, type: Datadog.ListDeploymentRuleResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ListDeploymentRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListDeploymentRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listDeploymentRules = "list_deployment_rules"
    }
}
