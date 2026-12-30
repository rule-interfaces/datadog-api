public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SecurityMonitoringBatchMigrationData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .batchMigration
        }

        private init(attributes: Datadog.SecurityMonitoringBatchMigrationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.SecurityMonitoringBatchMigrationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigration
    }
}
