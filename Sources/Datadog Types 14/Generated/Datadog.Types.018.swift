public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesDeleteData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteAttributes) {
            self.attributes = attributes
            self.type = .batchMigrationResources
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteAttributes, type: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationResources
    }
}
