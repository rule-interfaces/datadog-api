public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentUserDefinedFieldAttributesCreateRequest
        public var relationships: Datadog.IncidentUserDefinedFieldCreateRelationships
        public let type: Datadog.IncidentUserDefinedFieldCreateData.TypeValue

        public init(attributes: Datadog.IncidentUserDefinedFieldAttributesCreateRequest, relationships: Datadog.IncidentUserDefinedFieldCreateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .userDefinedField
        }

        private init(
            attributes: Datadog.IncidentUserDefinedFieldAttributesCreateRequest,
            relationships: Datadog.IncidentUserDefinedFieldCreateRelationships,
            type: Datadog.IncidentUserDefinedFieldCreateData.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentUserDefinedFieldCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedFieldCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDefinedField = "user_defined_field"
    }
}
