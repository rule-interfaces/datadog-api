public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum EventPipelineProcessor: Hashable, Sendable, JSON.Coded {
        indirect case eventPipelineAggregationKeyProcessor(Datadog.EventPipelineAggregationKeyProcessor)
        indirect case eventPipelineArithmeticProcessor(Datadog.EventPipelineArithmeticProcessor)
        indirect case eventPipelineAttributeRemapper(Datadog.EventPipelineAttributeRemapper)
        indirect case eventPipelineCategoryProcessor(Datadog.EventPipelineCategoryProcessor)
        indirect case eventPipelineDateRemapper(Datadog.EventPipelineDateRemapper)
        indirect case eventPipelineGrokParser(Datadog.EventPipelineGrokParser)
        indirect case eventPipelineLookupProcessor(Datadog.EventPipelineLookupProcessor)
        indirect case eventPipelineReferenceTableLookupProcessor(Datadog.EventPipelineReferenceTableLookupProcessor)
        indirect case eventPipelineServiceRemapper(Datadog.EventPipelineServiceRemapper)
        indirect case eventPipelineStatusRemapper(Datadog.EventPipelineStatusRemapper)
        indirect case eventPipelineStringBuilderProcessor(Datadog.EventPipelineStringBuilderProcessor)
        indirect case eventPipelineVrlProcessor(Datadog.EventPipelineVrlProcessor)
        case other(JSON)
    }
}

extension Datadog.EventPipelineProcessor {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("lookup-processor") {
                    do throws(JSON.Error) {
                        return .eventPipelineLookupProcessor(try Datadog.EventPipelineLookupProcessor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("lookup-processor") {
                    return .eventPipelineReferenceTableLookupProcessor(try Datadog.EventPipelineReferenceTableLookupProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("arithmetic-processor") { return .eventPipelineArithmeticProcessor(try Datadog.EventPipelineArithmeticProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("attribute-remapper") { return .eventPipelineAttributeRemapper(try Datadog.EventPipelineAttributeRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("category-processor") { return .eventPipelineCategoryProcessor(try Datadog.EventPipelineCategoryProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("grok-parser") { return .eventPipelineGrokParser(try Datadog.EventPipelineGrokParser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string-builder-processor") {
                    return .eventPipelineStringBuilderProcessor(try Datadog.EventPipelineStringBuilderProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("aggregation-key-processor") {
                    return .eventPipelineAggregationKeyProcessor(try Datadog.EventPipelineAggregationKeyProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("date-remapper") { return .eventPipelineDateRemapper(try Datadog.EventPipelineDateRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service-remapper") { return .eventPipelineServiceRemapper(try Datadog.EventPipelineServiceRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("status-remapper") { return .eventPipelineStatusRemapper(try Datadog.EventPipelineStatusRemapper.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vrl-processor") { return .eventPipelineVrlProcessor(try Datadog.EventPipelineVrlProcessor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventPipelineAggregationKeyProcessor(let value): try Datadog.EventPipelineAggregationKeyProcessor.coder.json(value)
                case .eventPipelineArithmeticProcessor(let value): try Datadog.EventPipelineArithmeticProcessor.coder.json(value)
                case .eventPipelineAttributeRemapper(let value): try Datadog.EventPipelineAttributeRemapper.coder.json(value)
                case .eventPipelineCategoryProcessor(let value): try Datadog.EventPipelineCategoryProcessor.coder.json(value)
                case .eventPipelineDateRemapper(let value): try Datadog.EventPipelineDateRemapper.coder.json(value)
                case .eventPipelineGrokParser(let value): try Datadog.EventPipelineGrokParser.coder.json(value)
                case .eventPipelineLookupProcessor(let value): try Datadog.EventPipelineLookupProcessor.coder.json(value)
                case .eventPipelineReferenceTableLookupProcessor(let value): try Datadog.EventPipelineReferenceTableLookupProcessor.coder.json(value)
                case .eventPipelineServiceRemapper(let value): try Datadog.EventPipelineServiceRemapper.coder.json(value)
                case .eventPipelineStatusRemapper(let value): try Datadog.EventPipelineStatusRemapper.coder.json(value)
                case .eventPipelineStringBuilderProcessor(let value): try Datadog.EventPipelineStringBuilderProcessor.coder.json(value)
                case .eventPipelineVrlProcessor(let value): try Datadog.EventPipelineVrlProcessor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
