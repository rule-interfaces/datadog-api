public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum ScalarColumn: Hashable, Sendable, JSON.Coded {
        indirect case groupScalarColumn(Datadog.GroupScalarColumn)
        indirect case dataScalarColumn(Datadog.DataScalarColumn)
        case other(JSON)
    }
}

extension Datadog.ScalarColumn {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("group") { return .groupScalarColumn(try Datadog.GroupScalarColumn.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .dataScalarColumn(try Datadog.DataScalarColumn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .groupScalarColumn(let value): try Datadog.GroupScalarColumn.coder.json(value)
                case .dataScalarColumn(let value): try Datadog.DataScalarColumn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
