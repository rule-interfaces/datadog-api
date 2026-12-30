public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest
        public var id: String
        public let type: Datadog.IncidentUserDefinedFieldUpdateData.TypeValue

        public init(attributes: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .userDefinedField
        }

        private init(attributes: Datadog.IncidentUserDefinedFieldAttributesUpdateRequest, id: String, type: Datadog.IncidentUserDefinedFieldUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentUserDefinedFieldUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedFieldUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDefinedField = "user_defined_field"
    }
}
