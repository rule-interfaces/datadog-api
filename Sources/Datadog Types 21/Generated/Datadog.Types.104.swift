public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchMaintenanceRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.PatchMaintenanceRequestData.TypeValue
        public var relationships: Datadog.PatchMaintenanceRequestDataRelationships?

        public init(attributes: Datadog.PatchMaintenanceRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.PatchMaintenanceRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .maintenances
        }

        private init(
            attributes: Datadog.PatchMaintenanceRequestDataAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.PatchMaintenanceRequestData.TypeValue,
            relationships: Datadog.PatchMaintenanceRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.PatchMaintenanceRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchMaintenanceRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenances
    }
}
