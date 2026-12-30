public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentUserDefinedFieldData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToIncidentUserDefinedFieldData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .userDefinedField
        }

        private init(id: String, type: Datadog.RelationshipToIncidentUserDefinedFieldData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToIncidentUserDefinedFieldData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToIncidentUserDefinedFieldData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDefinedField = "user_defined_field"
    }
}
