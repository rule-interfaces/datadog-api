public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationResourcesCreateAttributes
        public let type: Datadog.SecurityMonitoringBatchMigrationResourcesCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationResourcesCreateAttributes) {
            self.attributes = attributes
            self.type = .batchMigrationResources
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationResourcesCreateAttributes, type: Datadog.SecurityMonitoringBatchMigrationResourcesCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourcesCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationResourcesCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationResources
    }
}
