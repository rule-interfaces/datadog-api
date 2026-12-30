public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthSummaryData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHealthSummaryAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringRuleHealthSummaryData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHealthSummaryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleHealth
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHealthSummaryAttributes, id: String, type: Datadog.SecurityMonitoringRuleHealthSummaryData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthSummaryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHealthSummaryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleHealth = "rule_health"
    }
}
