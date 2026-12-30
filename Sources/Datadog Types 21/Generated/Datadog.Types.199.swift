public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.MaintenanceData.TypeValue
        public var attributes: Datadog.MaintenanceDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var relationships: Datadog.MaintenanceDataRelationships?

        public init(attributes: Datadog.MaintenanceDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, relationships: Datadog.MaintenanceDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .maintenances
        }

        private init(
            type: Datadog.MaintenanceData.TypeValue,
            attributes: Datadog.MaintenanceDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            relationships: Datadog.MaintenanceDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.MaintenanceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenances
    }
}
