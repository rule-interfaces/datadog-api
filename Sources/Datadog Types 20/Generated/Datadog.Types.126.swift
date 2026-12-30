public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledMaintenanceRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateBackfilledMaintenanceRequestData.TypeValue
        public var attributes: Datadog.CreateBackfilledMaintenanceRequestDataAttributes?
        public var relationships: Datadog.CreateBackfilledMaintenanceRequestDataRelationships?

        public init(attributes: Datadog.CreateBackfilledMaintenanceRequestDataAttributes? = nil, relationships: Datadog.CreateBackfilledMaintenanceRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .maintenances
        }

        private init(
            type: Datadog.CreateBackfilledMaintenanceRequestData.TypeValue,
            attributes: Datadog.CreateBackfilledMaintenanceRequestDataAttributes?,
            relationships: Datadog.CreateBackfilledMaintenanceRequestDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateBackfilledMaintenanceRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateBackfilledMaintenanceRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maintenances
    }
}
