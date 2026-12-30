public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationUpdateAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationUpdateAttributes) {
            self.attributes = attributes
            self.type = .batchMigration
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationUpdateAttributes, type: Datadog.SecurityMonitoringBatchMigrationUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigration
    }
}
