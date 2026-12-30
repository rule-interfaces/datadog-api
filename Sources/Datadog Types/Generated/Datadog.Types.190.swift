public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineConfigProcessorItem: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineFilterProcessor(Datadog.ObservabilityPipelineFilterProcessor)
        indirect case observabilityPipelineAddEnvVarsProcessor(Datadog.ObservabilityPipelineAddEnvVarsProcessor)
        indirect case observabilityPipelineAddFieldsProcessor(Datadog.ObservabilityPipelineAddFieldsProcessor)
        indirect case observabilityPipelineAddHostnameProcessor(Datadog.ObservabilityPipelineAddHostnameProcessor)
        indirect case observabilityPipelineDatadogTagsProcessor(Datadog.ObservabilityPipelineDatadogTagsProcessor)
        indirect case observabilityPipelineDedupeProcessor(Datadog.ObservabilityPipelineDedupeProcessor)
        indirect case observabilityPipelineEnrichmentTableProcessor(Datadog.ObservabilityPipelineEnrichmentTableProcessor)
        indirect case observabilityPipelineGenerateMetricsProcessor(Datadog.ObservabilityPipelineGenerateMetricsProcessor)
        indirect case observabilityPipelineOcsfMapperProcessor(Datadog.ObservabilityPipelineOcsfMapperProcessor)
        indirect case observabilityPipelineParseGrokProcessor(Datadog.ObservabilityPipelineParseGrokProcessor)
        indirect case observabilityPipelineParseJsonProcessor(Datadog.ObservabilityPipelineParseJSONProcessor)
        indirect case observabilityPipelineParseXmlProcessor(Datadog.ObservabilityPipelineParseXMLProcessor)
        indirect case observabilityPipelineQuotaProcessor(Datadog.ObservabilityPipelineQuotaProcessor)
        indirect case observabilityPipelineReduceProcessor(Datadog.ObservabilityPipelineReduceProcessor)
        indirect case observabilityPipelineRemoveFieldsProcessor(Datadog.ObservabilityPipelineRemoveFieldsProcessor)
        indirect case observabilityPipelineRenameFieldsProcessor(Datadog.ObservabilityPipelineRenameFieldsProcessor)
        indirect case observabilityPipelineSpikeProtectionProcessor(Datadog.ObservabilityPipelineSpikeProtectionProcessor)
        indirect case observabilityPipelineSplitArrayProcessor(Datadog.ObservabilityPipelineSplitArrayProcessor)
        indirect case observabilityPipelineThrottleProcessor(Datadog.ObservabilityPipelineThrottleProcessor)
        indirect case observabilityPipelineCustomProcessor(Datadog.ObservabilityPipelineCustomProcessor)
        indirect case observabilityPipelineGenerateMetricsV2Processor(Datadog.ObservabilityPipelineGenerateMetricsV2Processor)
        indirect case observabilityPipelineSampleProcessor(Datadog.ObservabilityPipelineSampleProcessor)
        indirect case observabilityPipelineSensitiveDataScannerProcessor(Datadog.ObservabilityPipelineSensitiveDataScannerProcessor)
        indirect case observabilityPipelineAddMetricTagsProcessor(Datadog.ObservabilityPipelineAddMetricTagsProcessor)
        indirect case observabilityPipelineAggregateProcessor(Datadog.ObservabilityPipelineAggregateProcessor)
        indirect case observabilityPipelineMetricEnrichmentTableProcessor(Datadog.ObservabilityPipelineMetricEnrichmentTableProcessor)
        indirect case observabilityPipelineMetricTagsProcessor(Datadog.ObservabilityPipelineMetricTagsProcessor)
        indirect case observabilityPipelineRenameMetricTagsProcessor(Datadog.ObservabilityPipelineRenameMetricTagsProcessor)
        indirect case observabilityPipelineTagCardinalityLimitProcessor(Datadog.ObservabilityPipelineTagCardinalityLimitProcessor)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineConfigProcessorItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("filter") && json["type"] == .string("datadog_tags") {
                    return .observabilityPipelineDatadogTagsProcessor(try Datadog.ObservabilityPipelineDatadogTagsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tag_cardinality_limit") {
                    return .observabilityPipelineTagCardinalityLimitProcessor(try Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("dedupe") { return .observabilityPipelineDedupeProcessor(try Datadog.ObservabilityPipelineDedupeProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("quota") { return .observabilityPipelineQuotaProcessor(try Datadog.ObservabilityPipelineQuotaProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reduce") { return .observabilityPipelineReduceProcessor(try Datadog.ObservabilityPipelineReduceProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("spike_protection") {
                    return .observabilityPipelineSpikeProtectionProcessor(try Datadog.ObservabilityPipelineSpikeProtectionProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("throttle") { return .observabilityPipelineThrottleProcessor(try Datadog.ObservabilityPipelineThrottleProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("aggregate") {
                    return .observabilityPipelineAggregateProcessor(try Datadog.ObservabilityPipelineAggregateProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("add_env_vars") {
                    return .observabilityPipelineAddEnvVarsProcessor(try Datadog.ObservabilityPipelineAddEnvVarsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("add_fields") {
                    return .observabilityPipelineAddFieldsProcessor(try Datadog.ObservabilityPipelineAddFieldsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("enrichment_table") {
                    return .observabilityPipelineEnrichmentTableProcessor(try Datadog.ObservabilityPipelineEnrichmentTableProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ocsf_mapper") {
                    return .observabilityPipelineOcsfMapperProcessor(try Datadog.ObservabilityPipelineOcsfMapperProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("parse_json") {
                    return .observabilityPipelineParseJsonProcessor(try Datadog.ObservabilityPipelineParseJSONProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("parse_xml") { return .observabilityPipelineParseXmlProcessor(try Datadog.ObservabilityPipelineParseXMLProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("remove_fields") {
                    return .observabilityPipelineRemoveFieldsProcessor(try Datadog.ObservabilityPipelineRemoveFieldsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rename_fields") {
                    return .observabilityPipelineRenameFieldsProcessor(try Datadog.ObservabilityPipelineRenameFieldsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("split_array") {
                    return .observabilityPipelineSplitArrayProcessor(try Datadog.ObservabilityPipelineSplitArrayProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_processor") {
                    return .observabilityPipelineCustomProcessor(try Datadog.ObservabilityPipelineCustomProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sample") { return .observabilityPipelineSampleProcessor(try Datadog.ObservabilityPipelineSampleProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sensitive_data_scanner") {
                    return .observabilityPipelineSensitiveDataScannerProcessor(try Datadog.ObservabilityPipelineSensitiveDataScannerProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("add_metric_tags") {
                    return .observabilityPipelineAddMetricTagsProcessor(try Datadog.ObservabilityPipelineAddMetricTagsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("metric_tags") {
                    return .observabilityPipelineMetricTagsProcessor(try Datadog.ObservabilityPipelineMetricTagsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rename_metric_tags") {
                    return .observabilityPipelineRenameMetricTagsProcessor(try Datadog.ObservabilityPipelineRenameMetricTagsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("filter") { return .observabilityPipelineFilterProcessor(try Datadog.ObservabilityPipelineFilterProcessor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("add_hostname") {
                    return .observabilityPipelineAddHostnameProcessor(try Datadog.ObservabilityPipelineAddHostnameProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("parse_grok") {
                    return .observabilityPipelineParseGrokProcessor(try Datadog.ObservabilityPipelineParseGrokProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("generate_datadog_metrics") {
                    return .observabilityPipelineGenerateMetricsProcessor(try Datadog.ObservabilityPipelineGenerateMetricsProcessor.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("generate_metrics") {
                    return .observabilityPipelineGenerateMetricsV2Processor(try Datadog.ObservabilityPipelineGenerateMetricsV2Processor.coder.parse(json: json))
                }
                if json.isObject { return .observabilityPipelineMetricEnrichmentTableProcessor(try Datadog.ObservabilityPipelineMetricEnrichmentTableProcessor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineFilterProcessor(let value): try Datadog.ObservabilityPipelineFilterProcessor.coder.json(value)
                case .observabilityPipelineAddEnvVarsProcessor(let value): try Datadog.ObservabilityPipelineAddEnvVarsProcessor.coder.json(value)
                case .observabilityPipelineAddFieldsProcessor(let value): try Datadog.ObservabilityPipelineAddFieldsProcessor.coder.json(value)
                case .observabilityPipelineAddHostnameProcessor(let value): try Datadog.ObservabilityPipelineAddHostnameProcessor.coder.json(value)
                case .observabilityPipelineDatadogTagsProcessor(let value): try Datadog.ObservabilityPipelineDatadogTagsProcessor.coder.json(value)
                case .observabilityPipelineDedupeProcessor(let value): try Datadog.ObservabilityPipelineDedupeProcessor.coder.json(value)
                case .observabilityPipelineEnrichmentTableProcessor(let value): try Datadog.ObservabilityPipelineEnrichmentTableProcessor.coder.json(value)
                case .observabilityPipelineGenerateMetricsProcessor(let value): try Datadog.ObservabilityPipelineGenerateMetricsProcessor.coder.json(value)
                case .observabilityPipelineOcsfMapperProcessor(let value): try Datadog.ObservabilityPipelineOcsfMapperProcessor.coder.json(value)
                case .observabilityPipelineParseGrokProcessor(let value): try Datadog.ObservabilityPipelineParseGrokProcessor.coder.json(value)
                case .observabilityPipelineParseJsonProcessor(let value): try Datadog.ObservabilityPipelineParseJSONProcessor.coder.json(value)
                case .observabilityPipelineParseXmlProcessor(let value): try Datadog.ObservabilityPipelineParseXMLProcessor.coder.json(value)
                case .observabilityPipelineQuotaProcessor(let value): try Datadog.ObservabilityPipelineQuotaProcessor.coder.json(value)
                case .observabilityPipelineReduceProcessor(let value): try Datadog.ObservabilityPipelineReduceProcessor.coder.json(value)
                case .observabilityPipelineRemoveFieldsProcessor(let value): try Datadog.ObservabilityPipelineRemoveFieldsProcessor.coder.json(value)
                case .observabilityPipelineRenameFieldsProcessor(let value): try Datadog.ObservabilityPipelineRenameFieldsProcessor.coder.json(value)
                case .observabilityPipelineSpikeProtectionProcessor(let value): try Datadog.ObservabilityPipelineSpikeProtectionProcessor.coder.json(value)
                case .observabilityPipelineSplitArrayProcessor(let value): try Datadog.ObservabilityPipelineSplitArrayProcessor.coder.json(value)
                case .observabilityPipelineThrottleProcessor(let value): try Datadog.ObservabilityPipelineThrottleProcessor.coder.json(value)
                case .observabilityPipelineCustomProcessor(let value): try Datadog.ObservabilityPipelineCustomProcessor.coder.json(value)
                case .observabilityPipelineGenerateMetricsV2Processor(let value): try Datadog.ObservabilityPipelineGenerateMetricsV2Processor.coder.json(value)
                case .observabilityPipelineSampleProcessor(let value): try Datadog.ObservabilityPipelineSampleProcessor.coder.json(value)
                case .observabilityPipelineSensitiveDataScannerProcessor(let value): try Datadog.ObservabilityPipelineSensitiveDataScannerProcessor.coder.json(value)
                case .observabilityPipelineAddMetricTagsProcessor(let value): try Datadog.ObservabilityPipelineAddMetricTagsProcessor.coder.json(value)
                case .observabilityPipelineAggregateProcessor(let value): try Datadog.ObservabilityPipelineAggregateProcessor.coder.json(value)
                case .observabilityPipelineMetricEnrichmentTableProcessor(let value): try Datadog.ObservabilityPipelineMetricEnrichmentTableProcessor.coder.json(value)
                case .observabilityPipelineMetricTagsProcessor(let value): try Datadog.ObservabilityPipelineMetricTagsProcessor.coder.json(value)
                case .observabilityPipelineRenameMetricTagsProcessor(let value): try Datadog.ObservabilityPipelineRenameMetricTagsProcessor.coder.json(value)
                case .observabilityPipelineTagCardinalityLimitProcessor(let value): try Datadog.ObservabilityPipelineTagCardinalityLimitProcessor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
