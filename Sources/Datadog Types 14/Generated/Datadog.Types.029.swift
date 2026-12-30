public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleBulkDeleteData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleBulkDeleteAttributes
        public let type: Datadog.SecurityMonitoringRuleBulkDeleteData.TypeValue
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringRuleBulkDeleteAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .bulkDeleteRules
        }

        private init(attributes: Datadog.SecurityMonitoringRuleBulkDeleteAttributes, type: Datadog.SecurityMonitoringRuleBulkDeleteData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringRuleBulkDeleteData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleBulkDeleteData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bulkDeleteRules = "bulk_delete_rules"
    }
}
