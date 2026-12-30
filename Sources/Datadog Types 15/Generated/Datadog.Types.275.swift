public import Datadog_Types_1
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum TableWidgetTextFormatReplace: Hashable, Sendable, JSON.Coded {
        indirect case tableWidgetTextFormatReplaceAll(Datadog.TableWidgetTextFormatReplaceAll)
        indirect case tableWidgetTextFormatReplaceSubstring(Datadog.TableWidgetTextFormatReplaceSubstring)
        case other(JSON)
    }
}

extension Datadog.TableWidgetTextFormatReplace {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("substring") { return .tableWidgetTextFormatReplaceSubstring(try Datadog.TableWidgetTextFormatReplaceSubstring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("all") { return .tableWidgetTextFormatReplaceAll(try Datadog.TableWidgetTextFormatReplaceAll.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tableWidgetTextFormatReplaceAll(let value): try Datadog.TableWidgetTextFormatReplaceAll.coder.json(value)
                case .tableWidgetTextFormatReplaceSubstring(let value): try Datadog.TableWidgetTextFormatReplaceSubstring.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
