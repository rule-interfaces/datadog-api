public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineEnrichmentTableFileKeyItemField: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case observabilityPipelineEnrichmentTableFieldEventLookup(Datadog.ObservabilityPipelineEnrichmentTableFieldEventLookup)
        indirect case observabilityPipelineEnrichmentTableFieldVrlLookup(Datadog.ObservabilityPipelineEnrichmentTableFieldVrlLookup)
        indirect case observabilityPipelineEnrichmentTableFieldSecretLookup(Datadog.ObservabilityPipelineEnrichmentTableFieldSecretLookup)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileKeyItemField {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["event"]) {
                    return .observabilityPipelineEnrichmentTableFieldEventLookup(try Datadog.ObservabilityPipelineEnrichmentTableFieldEventLookup.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["vrl"]) {
                    return .observabilityPipelineEnrichmentTableFieldVrlLookup(try Datadog.ObservabilityPipelineEnrichmentTableFieldVrlLookup.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["secret"]) {
                    return .observabilityPipelineEnrichmentTableFieldSecretLookup(try Datadog.ObservabilityPipelineEnrichmentTableFieldSecretLookup.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .observabilityPipelineEnrichmentTableFieldEventLookup(let value): try Datadog.ObservabilityPipelineEnrichmentTableFieldEventLookup.coder.json(value)
                case .observabilityPipelineEnrichmentTableFieldVrlLookup(let value): try Datadog.ObservabilityPipelineEnrichmentTableFieldVrlLookup.coder.json(value)
                case .observabilityPipelineEnrichmentTableFieldSecretLookup(let value): try Datadog.ObservabilityPipelineEnrichmentTableFieldSecretLookup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
