public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum IncidentImportFieldAttributes: Hashable, Sendable, JSON.Coded {
        indirect case incidentImportFieldAttributesSingleValue(Datadog.IncidentImportFieldAttributesSingleValue)
        indirect case incidentImportFieldAttributesMultipleValue(Datadog.IncidentImportFieldAttributesMultipleValue)
        case other(JSON)
    }
}

extension Datadog.IncidentImportFieldAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .incidentImportFieldAttributesSingleValue(try Datadog.IncidentImportFieldAttributesSingleValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .incidentImportFieldAttributesMultipleValue(try Datadog.IncidentImportFieldAttributesMultipleValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .incidentImportFieldAttributesSingleValue(let value): try Datadog.IncidentImportFieldAttributesSingleValue.coder.json(value)
                case .incidentImportFieldAttributesMultipleValue(let value): try Datadog.IncidentImportFieldAttributesMultipleValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
