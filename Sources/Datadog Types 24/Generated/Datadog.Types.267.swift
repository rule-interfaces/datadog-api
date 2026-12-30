public import Datadog_Types_1
public import Datadog_Types_23
public import JSON

extension Datadog {
    public enum ObservabilityPipelineMetricEnrichmentTableProcessor: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineMetricEnrichmentTableFileProcessor(Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor)
        indirect case observabilityPipelineMetricEnrichmentTableReferenceTableProcessor(Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableProcessor {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("enrichment_table") {
                    do throws(JSON.Error) {
                        return .observabilityPipelineMetricEnrichmentTableFileProcessor(try Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("enrichment_table") {
                    return .observabilityPipelineMetricEnrichmentTableReferenceTableProcessor(try Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineMetricEnrichmentTableFileProcessor(let value): try Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor.coder.json(value)
                case .observabilityPipelineMetricEnrichmentTableReferenceTableProcessor(let value): try Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
