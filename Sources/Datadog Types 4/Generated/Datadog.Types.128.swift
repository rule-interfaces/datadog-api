public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormElement: Hashable, Sendable, JSON.Coded {
        public var elementType: Datadog.IncidentTransitionFormElement.ElementType
        public var objectId: String
        public var required: Bool

        public init(elementType: Datadog.IncidentTransitionFormElement.ElementType, objectId: String, required: Bool) {
            self.elementType = elementType
            self.objectId = objectId
            self.required = required
        }
    }
}

extension Datadog.IncidentTransitionFormElement.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_defined_field": .userDefinedField
            case "responder_role": .responderRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userDefinedField: "user_defined_field"
        case .responderRole: "responder_role"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentTransitionFormElement {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userDefinedField
        case responderRole
        case other(String)
    }
}
