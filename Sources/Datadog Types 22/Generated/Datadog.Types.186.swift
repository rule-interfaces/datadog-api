public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHealthAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringRuleHealthData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHealthAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleHealth
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHealthAttributes, id: String, type: Datadog.SecurityMonitoringRuleHealthData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHealthData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleHealth = "rule_health"
    }
}
