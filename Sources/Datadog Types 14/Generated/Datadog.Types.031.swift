public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleConvertBulkData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleConvertBulkAttributes
        public let type: Datadog.SecurityMonitoringRuleConvertBulkData.TypeValue
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringRuleConvertBulkAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .securityMonitoringRulesConvertBulk
        }

        private init(attributes: Datadog.SecurityMonitoringRuleConvertBulkAttributes, type: Datadog.SecurityMonitoringRuleConvertBulkData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringRuleConvertBulkData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleConvertBulkData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityMonitoringRulesConvertBulk = "security_monitoring_rules_convert_bulk"
    }
}
