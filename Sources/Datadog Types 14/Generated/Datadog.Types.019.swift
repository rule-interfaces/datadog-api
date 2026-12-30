public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationResourceUpdateAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationResourceUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationResourceUpdateAttributes) {
            self.attributes = attributes
            self.type = .batchMigrationResource
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationResourceUpdateAttributes, type: Datadog.SecurityMonitoringBatchMigrationResourceUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationResource
    }
}
