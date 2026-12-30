public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineMetricEnrichmentTableLookupSource: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineMetricEnrichmentTableMetricNameLookup(Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup)
        indirect case observabilityPipelineMetricEnrichmentTableTagLookup(Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableLookupSource {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tag") {
                    return .observabilityPipelineMetricEnrichmentTableTagLookup(try Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("metric_name") {
                    return .observabilityPipelineMetricEnrichmentTableMetricNameLookup(try Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineMetricEnrichmentTableMetricNameLookup(let value): try Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup.coder.json(value)
                case .observabilityPipelineMetricEnrichmentTableTagLookup(let value): try Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
