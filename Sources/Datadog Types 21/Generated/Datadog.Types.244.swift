public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LogsArrayMapSubProcessor: Hashable, Sendable, JSON.Coded {
        indirect case logsArrayMapAttributeRemapper(Datadog.LogsArrayMapAttributeRemapper)
        indirect case logsArrayMapArithmeticSubProcessor(Datadog.LogsArrayMapArithmeticSubProcessor)
        indirect case logsArrayMapStringBuilderSubProcessor(Datadog.LogsArrayMapStringBuilderSubProcessor)
        indirect case logsArrayMapCategorySubProcessor(Datadog.LogsArrayMapCategorySubProcessor)
        case other(JSON)
    }
}

extension Datadog.LogsArrayMapSubProcessor {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("attribute-remapper") { return .logsArrayMapAttributeRemapper(try Datadog.LogsArrayMapAttributeRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("arithmetic-processor") {
                    return .logsArrayMapArithmeticSubProcessor(try Datadog.LogsArrayMapArithmeticSubProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string-builder-processor") {
                    return .logsArrayMapStringBuilderSubProcessor(try Datadog.LogsArrayMapStringBuilderSubProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("category-processor") { return .logsArrayMapCategorySubProcessor(try Datadog.LogsArrayMapCategorySubProcessor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsArrayMapAttributeRemapper(let value): try Datadog.LogsArrayMapAttributeRemapper.coder.json(value)
                case .logsArrayMapArithmeticSubProcessor(let value): try Datadog.LogsArrayMapArithmeticSubProcessor.coder.json(value)
                case .logsArrayMapStringBuilderSubProcessor(let value): try Datadog.LogsArrayMapStringBuilderSubProcessor.coder.json(value)
                case .logsArrayMapCategorySubProcessor(let value): try Datadog.LogsArrayMapCategorySubProcessor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
