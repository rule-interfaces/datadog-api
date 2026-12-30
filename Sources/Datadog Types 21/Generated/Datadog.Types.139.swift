public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentImportResponseData.TypeValue
        public var attributes: Datadog.IncidentImportResponseAttributes?
        public var relationships: Datadog.IncidentImportResponseRelationships?

        @inline(never)
        public init(id: String, attributes: Datadog.IncidentImportResponseAttributes? = nil, relationships: Datadog.IncidentImportResponseRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidents
        }

        private init(
            id: String,
            type: Datadog.IncidentImportResponseData.TypeValue,
            attributes: Datadog.IncidentImportResponseAttributes?,
            relationships: Datadog.IncidentImportResponseRelationships?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentImportResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImportResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
