public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum IncidentFieldAttributes: Hashable, Sendable, JSON.Coded {
        indirect case incidentFieldAttributesSingleValue(Datadog.IncidentFieldAttributesSingleValue)
        indirect case incidentFieldAttributesMultipleValue(Datadog.IncidentFieldAttributesMultipleValue)
        case other(JSON)
    }
}

extension Datadog.IncidentFieldAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && (json["type"] == .string("dropdown") || json["type"] == .string("textbox")) {
                    return .incidentFieldAttributesSingleValue(try Datadog.IncidentFieldAttributesSingleValue.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("multiselect") || json["type"] == .string("textarray") || json["type"] == .string("metrictag") || json["type"] == .string("autocomplete"))
                {
                    return .incidentFieldAttributesMultipleValue(try Datadog.IncidentFieldAttributesMultipleValue.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .incidentFieldAttributesSingleValue(let value): try Datadog.IncidentFieldAttributesSingleValue.coder.json(value)
                case .incidentFieldAttributesMultipleValue(let value): try Datadog.IncidentFieldAttributesMultipleValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
