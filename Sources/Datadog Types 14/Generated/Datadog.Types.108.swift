public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHygieneActionAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringRuleHygieneActionData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHygieneActionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleHygieneAction
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHygieneActionAttributes, id: String, type: Datadog.SecurityMonitoringRuleHygieneActionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHygieneActionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleHygieneAction = "rule_hygiene_action"
    }
}
