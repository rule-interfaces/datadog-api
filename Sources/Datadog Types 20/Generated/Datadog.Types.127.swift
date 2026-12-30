public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateMaintenanceRequestDataAttributes
        public let type: Datadog.CreateMaintenanceRequestData.TypeValue
        public var relationships: Datadog.CreateMaintenanceRequestDataRelationships?

        public init(attributes: Datadog.CreateMaintenanceRequestDataAttributes, relationships: Datadog.CreateMaintenanceRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .maintenances
        }

        private init(
            attributes: Datadog.CreateMaintenanceRequestDataAttributes,
            type: Datadog.CreateMaintenanceRequestData.TypeValue,
            relationships: Datadog.CreateMaintenanceRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateMaintenanceRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateMaintenanceRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenances
    }
}
