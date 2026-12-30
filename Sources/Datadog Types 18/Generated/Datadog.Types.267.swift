public import Datadog_Types_1
public import Datadog_Types_13
public import JSON

extension Datadog {
    public enum ObservabilityPipelineParseGrokProcessorRuleItem: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineParseGrokProcessorRule(Datadog.ObservabilityPipelineParseGrokProcessorRule)
        indirect case observabilityPipelineParseGrokProcessorIncludeRule(Datadog.ObservabilityPipelineParseGrokProcessorIncludeRule)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineParseGrokProcessorRuleItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["source", "match_rules"]) {
                    return .observabilityPipelineParseGrokProcessorRule(try Datadog.ObservabilityPipelineParseGrokProcessorRule.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["include", "match_rules"]) {
                    return .observabilityPipelineParseGrokProcessorIncludeRule(try Datadog.ObservabilityPipelineParseGrokProcessorIncludeRule.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineParseGrokProcessorRule(let value): try Datadog.ObservabilityPipelineParseGrokProcessorRule.coder.json(value)
                case .observabilityPipelineParseGrokProcessorIncludeRule(let value): try Datadog.ObservabilityPipelineParseGrokProcessorIncludeRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
