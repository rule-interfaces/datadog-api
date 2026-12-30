public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LogsSchemaMapper: Hashable, Sendable, JSON.Coded {
        indirect case logsSchemaRemapper(Datadog.LogsSchemaRemapper)
        indirect case logsSchemaCategoryMapper(Datadog.LogsSchemaCategoryMapper)
        case other(JSON)
    }
}

extension Datadog.LogsSchemaMapper {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schema-remapper") { return .logsSchemaRemapper(try Datadog.LogsSchemaRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schema-category-mapper") { return .logsSchemaCategoryMapper(try Datadog.LogsSchemaCategoryMapper.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsSchemaRemapper(let value): try Datadog.LogsSchemaRemapper.coder.json(value)
                case .logsSchemaCategoryMapper(let value): try Datadog.LogsSchemaCategoryMapper.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
