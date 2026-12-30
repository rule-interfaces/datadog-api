public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentImportRequestAttributes
        public let type: Datadog.IncidentImportRequestData.TypeValue
        public var relationships: Datadog.IncidentImportRelationships?

        public init(attributes: Datadog.IncidentImportRequestAttributes, relationships: Datadog.IncidentImportRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidents
        }

        private init(attributes: Datadog.IncidentImportRequestAttributes, type: Datadog.IncidentImportRequestData.TypeValue, relationships: Datadog.IncidentImportRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentImportRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImportRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
