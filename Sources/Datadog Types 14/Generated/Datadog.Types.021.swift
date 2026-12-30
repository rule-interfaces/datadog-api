public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationPublishData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationPublishAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationPublishData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationPublishAttributes) {
            self.attributes = attributes
            self.type = .batchMigrationPublish
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationPublishAttributes, type: Datadog.SecurityMonitoringBatchMigrationPublishData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationPublish
    }
}
