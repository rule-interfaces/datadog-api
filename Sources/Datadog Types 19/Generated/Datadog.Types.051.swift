public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationCreateAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationCreateAttributes) {
            self.attributes = attributes
            self.type = .batchMigration
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationCreateAttributes, type: Datadog.SecurityMonitoringBatchMigrationCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigration
    }
}
