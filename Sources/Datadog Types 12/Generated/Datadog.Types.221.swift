public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LogsArrayProcessorOperation: Hashable, Sendable, JSON.Coded {
        indirect case logsArrayProcessorOperationAppend(Datadog.LogsArrayProcessorOperationAppend)
        indirect case logsArrayProcessorOperationLength(Datadog.LogsArrayProcessorOperationLength)
        indirect case logsArrayProcessorOperationSelect(Datadog.LogsArrayProcessorOperationSelect)
        indirect case logsArrayProcessorOperationExtractKeyValue(Datadog.LogsArrayProcessorOperationExtractKeyValue)
        case other(JSON)
    }
}

extension Datadog.LogsArrayProcessorOperation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("select") { return .logsArrayProcessorOperationSelect(try Datadog.LogsArrayProcessorOperationSelect.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("key-value") {
                    return .logsArrayProcessorOperationExtractKeyValue(try Datadog.LogsArrayProcessorOperationExtractKeyValue.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("append") { return .logsArrayProcessorOperationAppend(try Datadog.LogsArrayProcessorOperationAppend.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("length") { return .logsArrayProcessorOperationLength(try Datadog.LogsArrayProcessorOperationLength.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsArrayProcessorOperationAppend(let value): try Datadog.LogsArrayProcessorOperationAppend.coder.json(value)
                case .logsArrayProcessorOperationLength(let value): try Datadog.LogsArrayProcessorOperationLength.coder.json(value)
                case .logsArrayProcessorOperationSelect(let value): try Datadog.LogsArrayProcessorOperationSelect.coder.json(value)
                case .logsArrayProcessorOperationExtractKeyValue(let value): try Datadog.LogsArrayProcessorOperationExtractKeyValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
