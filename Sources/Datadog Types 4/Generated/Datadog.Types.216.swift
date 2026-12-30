public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentFieldAttributesSingleValue: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.IncidentFieldAttributesSingleValue.TypeValue?
        public var value: String?

        public init(type: Datadog.IncidentFieldAttributesSingleValue.TypeValue? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.IncidentFieldAttributesSingleValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dropdown": .dropdown
            case "textbox": .textbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropdown: "dropdown"
        case .textbox: "textbox"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentFieldAttributesSingleValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropdown
        case textbox
        case other(String)
    }
}
