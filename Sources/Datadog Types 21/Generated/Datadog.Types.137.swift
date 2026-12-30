public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentUserDefinedFieldAttributesResponse
        public var id: String
        public var relationships: Datadog.IncidentUserDefinedFieldRelationships
        public let type: Datadog.IncidentUserDefinedFieldResponseData.TypeValue

        public init(attributes: Datadog.IncidentUserDefinedFieldAttributesResponse, id: String, relationships: Datadog.IncidentUserDefinedFieldRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .userDefinedField
        }

        private init(
            attributes: Datadog.IncidentUserDefinedFieldAttributesResponse,
            id: String,
            relationships: Datadog.IncidentUserDefinedFieldRelationships,
            type: Datadog.IncidentUserDefinedFieldResponseData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentUserDefinedFieldResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedFieldResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDefinedField = "user_defined_field"
    }
}
