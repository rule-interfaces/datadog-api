public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleBulkExportData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleBulkExportAttributes
        public let type: Datadog.SecurityMonitoringRuleBulkExportData.TypeValue
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringRuleBulkExportAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .securityMonitoringRulesBulkExport
        }

        private init(attributes: Datadog.SecurityMonitoringRuleBulkExportAttributes, type: Datadog.SecurityMonitoringRuleBulkExportData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringRuleBulkExportData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleBulkExportData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityMonitoringRulesBulkExport = "security_monitoring_rules_bulk_export"
    }
}
