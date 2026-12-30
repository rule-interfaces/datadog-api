public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationPublishedResourceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SecurityMonitoringBatchMigrationPublishedResourceData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .batchMigrationPublishedResource
        }

        private init(
            attributes: Datadog.SecurityMonitoringBatchMigrationPublishedResourceAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.SecurityMonitoringBatchMigrationPublishedResourceData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishedResourceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringBatchMigrationPublishedResourceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchMigrationPublishedResource
    }
}
