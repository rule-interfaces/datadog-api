public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum HeatgridTextFormatReplace: Hashable, Sendable, JSON.Coded {
        indirect case heatgridTextFormatReplaceAll(Datadog.HeatgridTextFormatReplaceAll)
        indirect case heatgridTextFormatReplaceSubstring(Datadog.HeatgridTextFormatReplaceSubstring)
        case other(JSON)
    }
}

extension Datadog.HeatgridTextFormatReplace {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("substring") { return .heatgridTextFormatReplaceSubstring(try Datadog.HeatgridTextFormatReplaceSubstring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") { return .heatgridTextFormatReplaceAll(try Datadog.HeatgridTextFormatReplaceAll.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .heatgridTextFormatReplaceAll(let value): try Datadog.HeatgridTextFormatReplaceAll.coder.json(value)
                case .heatgridTextFormatReplaceSubstring(let value): try Datadog.HeatgridTextFormatReplaceSubstring.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
