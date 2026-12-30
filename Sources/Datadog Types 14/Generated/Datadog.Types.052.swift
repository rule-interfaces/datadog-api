public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformBulkExportData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringTerraformBulkExportAttributes
        public var type: String

        public init(attributes: Datadog.SecurityMonitoringTerraformBulkExportAttributes, type: String) {
            self.attributes = attributes
            self.type = type
        }
    }
}
