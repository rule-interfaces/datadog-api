public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactFieldDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var fieldType: Datadog.IncidentImpactFieldDataAttributesResponse.FieldType
        public var name: String
        public var fieldChoices: [Datadog.IncidentImpactFieldChoice]?
        public var tagKey: String?

        public init(
            displayName: String,
            fieldType: Datadog.IncidentImpactFieldDataAttributesResponse.FieldType,
            name: String,
            fieldChoices: [Datadog.IncidentImpactFieldChoice]? = nil,
            tagKey: String? = nil
        ) {
            self.displayName = displayName
            self.fieldType = fieldType
            self.name = name
            self.fieldChoices = fieldChoices
            self.tagKey = tagKey
        }
    }
}

extension Datadog.IncidentImpactFieldDataAttributesResponse.FieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dropdown": .dropdown
            case "text": .text
            case "textarray": .textarray
            case "metrictag": .metrictag
            case "number": .number
            case "datetime": .datetime
            case "multiselect": .multiselect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropdown: "dropdown"
        case .text: "text"
        case .textarray: "textarray"
        case .metrictag: "metrictag"
        case .number: "number"
        case .datetime: "datetime"
        case .multiselect: "multiselect"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentImpactFieldDataAttributesResponse {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropdown
        case text
        case textarray
        case metrictag
        case number
        case datetime
        case multiselect
        case other(String)
    }
}
