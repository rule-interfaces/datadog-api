public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_18
public import Datadog_Types_23
public import Datadog_Types_4
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum LogsProcessor: Hashable, Sendable, JSON.Coded {
        indirect case logsGrokParser(Datadog.LogsGrokParser)
        indirect case logsDateRemapper(Datadog.LogsDateRemapper)
        indirect case logsStatusRemapper(Datadog.LogsStatusRemapper)
        indirect case logsServiceRemapper(Datadog.LogsServiceRemapper)
        indirect case logsMessageRemapper(Datadog.LogsMessageRemapper)
        indirect case logsAttributeRemapper(Datadog.LogsAttributeRemapper)
        indirect case logsUrlParser(Datadog.LogsURLParser)
        indirect case logsUserAgentParser(Datadog.LogsUserAgentParser)
        indirect case logsCategoryProcessor(Datadog.LogsCategoryProcessor)
        indirect case logsArithmeticProcessor(Datadog.LogsArithmeticProcessor)
        indirect case logsStringBuilderProcessor(Datadog.LogsStringBuilderProcessor)
        indirect case logsPipelineProcessor(Datadog.LogsPipelineProcessor)
        indirect case logsGeoIpParser(Datadog.LogsGeoIPParser)
        indirect case logsLookupProcessor(Datadog.LogsLookupProcessor)
        indirect case referenceTableLogsLookupProcessor(Datadog.ReferenceTableLogsLookupProcessor)
        indirect case logsTraceRemapper(Datadog.LogsTraceRemapper)
        indirect case logsSpanRemapper(Datadog.LogsSpanRemapper)
        indirect case logsArrayProcessor(Datadog.LogsArrayProcessor)
        indirect case logsDecoderProcessor(Datadog.LogsDecoderProcessor)
        indirect case logsSchemaProcessor(Datadog.LogsSchemaProcessor)
        indirect case logsExcludeAttributeProcessor(Datadog.LogsExcludeAttributeProcessor)
        indirect case logsArrayMapProcessor(Datadog.LogsArrayMapProcessor)
        case other(JSON)
    }
}

extension Datadog.LogsProcessor {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("decoder-processor") { return .logsDecoderProcessor(try Datadog.LogsDecoderProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("lookup-processor") {
                    do throws(JSON.Error) {
                        return .logsLookupProcessor(try Datadog.LogsLookupProcessor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("lookup-processor") { return .referenceTableLogsLookupProcessor(try Datadog.ReferenceTableLogsLookupProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schema-processor") { return .logsSchemaProcessor(try Datadog.LogsSchemaProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array-map-processor") { return .logsArrayMapProcessor(try Datadog.LogsArrayMapProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("grok-parser") { return .logsGrokParser(try Datadog.LogsGrokParser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("attribute-remapper") { return .logsAttributeRemapper(try Datadog.LogsAttributeRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url-parser") { return .logsUrlParser(try Datadog.LogsURLParser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user-agent-parser") { return .logsUserAgentParser(try Datadog.LogsUserAgentParser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("category-processor") { return .logsCategoryProcessor(try Datadog.LogsCategoryProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("arithmetic-processor") { return .logsArithmeticProcessor(try Datadog.LogsArithmeticProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string-builder-processor") { return .logsStringBuilderProcessor(try Datadog.LogsStringBuilderProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("geo-ip-parser") { return .logsGeoIpParser(try Datadog.LogsGeoIPParser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("date-remapper") { return .logsDateRemapper(try Datadog.LogsDateRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("status-remapper") { return .logsStatusRemapper(try Datadog.LogsStatusRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service-remapper") { return .logsServiceRemapper(try Datadog.LogsServiceRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message-remapper") { return .logsMessageRemapper(try Datadog.LogsMessageRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array-processor") { return .logsArrayProcessor(try Datadog.LogsArrayProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exclude-attribute") { return .logsExcludeAttributeProcessor(try Datadog.LogsExcludeAttributeProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pipeline") { return .logsPipelineProcessor(try Datadog.LogsPipelineProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("trace-id-remapper") { return .logsTraceRemapper(try Datadog.LogsTraceRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("span-id-remapper") { return .logsSpanRemapper(try Datadog.LogsSpanRemapper.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsGrokParser(let value): try Datadog.LogsGrokParser.coder.json(value)
                case .logsDateRemapper(let value): try Datadog.LogsDateRemapper.coder.json(value)
                case .logsStatusRemapper(let value): try Datadog.LogsStatusRemapper.coder.json(value)
                case .logsServiceRemapper(let value): try Datadog.LogsServiceRemapper.coder.json(value)
                case .logsMessageRemapper(let value): try Datadog.LogsMessageRemapper.coder.json(value)
                case .logsAttributeRemapper(let value): try Datadog.LogsAttributeRemapper.coder.json(value)
                case .logsUrlParser(let value): try Datadog.LogsURLParser.coder.json(value)
                case .logsUserAgentParser(let value): try Datadog.LogsUserAgentParser.coder.json(value)
                case .logsCategoryProcessor(let value): try Datadog.LogsCategoryProcessor.coder.json(value)
                case .logsArithmeticProcessor(let value): try Datadog.LogsArithmeticProcessor.coder.json(value)
                case .logsStringBuilderProcessor(let value): try Datadog.LogsStringBuilderProcessor.coder.json(value)
                case .logsPipelineProcessor(let value): try Datadog.LogsPipelineProcessor.coder.json(value)
                case .logsGeoIpParser(let value): try Datadog.LogsGeoIPParser.coder.json(value)
                case .logsLookupProcessor(let value): try Datadog.LogsLookupProcessor.coder.json(value)
                case .referenceTableLogsLookupProcessor(let value): try Datadog.ReferenceTableLogsLookupProcessor.coder.json(value)
                case .logsTraceRemapper(let value): try Datadog.LogsTraceRemapper.coder.json(value)
                case .logsSpanRemapper(let value): try Datadog.LogsSpanRemapper.coder.json(value)
                case .logsArrayProcessor(let value): try Datadog.LogsArrayProcessor.coder.json(value)
                case .logsDecoderProcessor(let value): try Datadog.LogsDecoderProcessor.coder.json(value)
                case .logsSchemaProcessor(let value): try Datadog.LogsSchemaProcessor.coder.json(value)
                case .logsExcludeAttributeProcessor(let value): try Datadog.LogsExcludeAttributeProcessor.coder.json(value)
                case .logsArrayMapProcessor(let value): try Datadog.LogsArrayMapProcessor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
