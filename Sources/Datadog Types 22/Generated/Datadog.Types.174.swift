public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationResourceAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SecurityMonitoringBatchMigrationResourceData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationResourceAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .batchMigrationResource
        }

        private init(
            attributes: Datadog.SecurityMonitoringBatchMigrationResourceAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.SecurityMonitoringBatchMigrationResourceData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationResourceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationResource
    }
}
