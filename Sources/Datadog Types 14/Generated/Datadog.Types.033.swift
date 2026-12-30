public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes
        public let type: Datadog.SecurityMonitoringRuleHygieneActionRequestData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes) {
            self.attributes = attributes
            self.type = .ruleHygieneAction
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes, type: Datadog.SecurityMonitoringRuleHygieneActionRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHygieneActionRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleHygieneAction = "rule_hygiene_action"
    }
}
