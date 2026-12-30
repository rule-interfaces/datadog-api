public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.MaintenanceUpdateData.TypeValue
        public var attributes: Datadog.MaintenanceUpdateDataAttributes?
        public var relationships: Datadog.MaintenanceUpdateDataRelationships?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.MaintenanceUpdateDataAttributes? = nil, relationships: Datadog.MaintenanceUpdateDataRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .maintenanceUpdates
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.MaintenanceUpdateData.TypeValue,
            attributes: Datadog.MaintenanceUpdateDataAttributes?,
            relationships: Datadog.MaintenanceUpdateDataRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.MaintenanceUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenanceUpdates = "maintenance_updates"
    }
}
