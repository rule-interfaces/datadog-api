public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentFieldAttributesMultipleValue: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.IncidentFieldAttributesMultipleValue.TypeValue?
        public var value: [String]?

        public init(type: Datadog.IncidentFieldAttributesMultipleValue.TypeValue? = nil, value: [String]? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.IncidentFieldAttributesMultipleValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multiselect": .multiselect
            case "textarray": .textarray
            case "metrictag": .metrictag
            case "autocomplete": .autocomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiselect: "multiselect"
        case .textarray: "textarray"
        case .metrictag: "metrictag"
        case .autocomplete: "autocomplete"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentFieldAttributesMultipleValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiselect
        case textarray
        case metrictag
        case autocomplete
        case other(String)
    }
}
