public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineConfigSourceItem: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineDatadogAgentSource(Datadog.ObservabilityPipelineDatadogAgentSource)
        indirect case observabilityPipelineOpentelemetrySource(Datadog.ObservabilityPipelineOpentelemetrySource)
        indirect case observabilityPipelineAmazonDataFirehoseSource(Datadog.ObservabilityPipelineAmazonDataFirehoseSource)
        indirect case observabilityPipelineAmazonS3Source(Datadog.ObservabilityPipelineAmazonS3Source)
        indirect case observabilityPipelineCrowdStrikeFdrSource(Datadog.ObservabilityPipelineCrowdStrikeFdrSource)
        indirect case observabilityPipelineDatabaseSource(Datadog.ObservabilityPipelineDatabaseSource)
        indirect case observabilityPipelineFluentBitSource(Datadog.ObservabilityPipelineFluentBitSource)
        indirect case observabilityPipelineFluentdSource(Datadog.ObservabilityPipelineFluentdSource)
        indirect case observabilityPipelineGooglePubSubSource(Datadog.ObservabilityPipelineGooglePubSubSource)
        indirect case observabilityPipelineHttpClientSource(Datadog.ObservabilityPipelineHttpClientSource)
        indirect case observabilityPipelineHttpServerSource(Datadog.ObservabilityPipelineHttpServerSource)
        indirect case observabilityPipelineKafkaSource(Datadog.ObservabilityPipelineKafkaSource)
        indirect case observabilityPipelineLogstashSource(Datadog.ObservabilityPipelineLogstashSource)
        indirect case observabilityPipelineRsyslogSource(Datadog.ObservabilityPipelineRsyslogSource)
        indirect case observabilityPipelineSocketSource(Datadog.ObservabilityPipelineSocketSource)
        indirect case observabilityPipelineSplunkHecSource(Datadog.ObservabilityPipelineSplunkHecSource)
        indirect case observabilityPipelineSplunkTcpSource(Datadog.ObservabilityPipelineSplunkTcpSource)
        indirect case observabilityPipelineSumoLogicSource(Datadog.ObservabilityPipelineSumoLogicSource)
        indirect case observabilityPipelineSyslogNgSource(Datadog.ObservabilityPipelineSyslogNgSource)
        indirect case observabilityPipelineWebsocketSource(Datadog.ObservabilityPipelineWebsocketSource)
        indirect case observabilityPipelinePrometheusRemoteWriteSource(Datadog.ObservabilityPipelinePrometheusRemoteWriteSource)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineConfigSourceItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("google_pubsub") {
                    return .observabilityPipelineGooglePubSubSource(try Datadog.ObservabilityPipelineGooglePubSubSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("database") { return .observabilityPipelineDatabaseSource(try Datadog.ObservabilityPipelineDatabaseSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_server") { return .observabilityPipelineHttpServerSource(try Datadog.ObservabilityPipelineHttpServerSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kafka") { return .observabilityPipelineKafkaSource(try Datadog.ObservabilityPipelineKafkaSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("socket") { return .observabilityPipelineSocketSource(try Datadog.ObservabilityPipelineSocketSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("websocket") { return .observabilityPipelineWebsocketSource(try Datadog.ObservabilityPipelineWebsocketSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prometheus_remote_write") {
                    return .observabilityPipelinePrometheusRemoteWriteSource(try Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("amazon_s3") { return .observabilityPipelineAmazonS3Source(try Datadog.ObservabilityPipelineAmazonS3Source.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("crowdstrike_fdr") {
                    return .observabilityPipelineCrowdStrikeFdrSource(try Datadog.ObservabilityPipelineCrowdStrikeFdrSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http_client") { return .observabilityPipelineHttpClientSource(try Datadog.ObservabilityPipelineHttpClientSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rsyslog") { return .observabilityPipelineRsyslogSource(try Datadog.ObservabilityPipelineRsyslogSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("syslog_ng") { return .observabilityPipelineSyslogNgSource(try Datadog.ObservabilityPipelineSyslogNgSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datadog_agent") {
                    return .observabilityPipelineDatadogAgentSource(try Datadog.ObservabilityPipelineDatadogAgentSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("opentelemetry") {
                    return .observabilityPipelineOpentelemetrySource(try Datadog.ObservabilityPipelineOpentelemetrySource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("amazon_data_firehose") {
                    return .observabilityPipelineAmazonDataFirehoseSource(try Datadog.ObservabilityPipelineAmazonDataFirehoseSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("fluent_bit") { return .observabilityPipelineFluentBitSource(try Datadog.ObservabilityPipelineFluentBitSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fluentd") { return .observabilityPipelineFluentdSource(try Datadog.ObservabilityPipelineFluentdSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("logstash") { return .observabilityPipelineLogstashSource(try Datadog.ObservabilityPipelineLogstashSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_hec") { return .observabilityPipelineSplunkHecSource(try Datadog.ObservabilityPipelineSplunkHecSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_tcp") { return .observabilityPipelineSplunkTcpSource(try Datadog.ObservabilityPipelineSplunkTcpSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sumo_logic") { return .observabilityPipelineSumoLogicSource(try Datadog.ObservabilityPipelineSumoLogicSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineDatadogAgentSource(let value): try Datadog.ObservabilityPipelineDatadogAgentSource.coder.json(value)
                case .observabilityPipelineOpentelemetrySource(let value): try Datadog.ObservabilityPipelineOpentelemetrySource.coder.json(value)
                case .observabilityPipelineAmazonDataFirehoseSource(let value): try Datadog.ObservabilityPipelineAmazonDataFirehoseSource.coder.json(value)
                case .observabilityPipelineAmazonS3Source(let value): try Datadog.ObservabilityPipelineAmazonS3Source.coder.json(value)
                case .observabilityPipelineCrowdStrikeFdrSource(let value): try Datadog.ObservabilityPipelineCrowdStrikeFdrSource.coder.json(value)
                case .observabilityPipelineDatabaseSource(let value): try Datadog.ObservabilityPipelineDatabaseSource.coder.json(value)
                case .observabilityPipelineFluentBitSource(let value): try Datadog.ObservabilityPipelineFluentBitSource.coder.json(value)
                case .observabilityPipelineFluentdSource(let value): try Datadog.ObservabilityPipelineFluentdSource.coder.json(value)
                case .observabilityPipelineGooglePubSubSource(let value): try Datadog.ObservabilityPipelineGooglePubSubSource.coder.json(value)
                case .observabilityPipelineHttpClientSource(let value): try Datadog.ObservabilityPipelineHttpClientSource.coder.json(value)
                case .observabilityPipelineHttpServerSource(let value): try Datadog.ObservabilityPipelineHttpServerSource.coder.json(value)
                case .observabilityPipelineKafkaSource(let value): try Datadog.ObservabilityPipelineKafkaSource.coder.json(value)
                case .observabilityPipelineLogstashSource(let value): try Datadog.ObservabilityPipelineLogstashSource.coder.json(value)
                case .observabilityPipelineRsyslogSource(let value): try Datadog.ObservabilityPipelineRsyslogSource.coder.json(value)
                case .observabilityPipelineSocketSource(let value): try Datadog.ObservabilityPipelineSocketSource.coder.json(value)
                case .observabilityPipelineSplunkHecSource(let value): try Datadog.ObservabilityPipelineSplunkHecSource.coder.json(value)
                case .observabilityPipelineSplunkTcpSource(let value): try Datadog.ObservabilityPipelineSplunkTcpSource.coder.json(value)
                case .observabilityPipelineSumoLogicSource(let value): try Datadog.ObservabilityPipelineSumoLogicSource.coder.json(value)
                case .observabilityPipelineSyslogNgSource(let value): try Datadog.ObservabilityPipelineSyslogNgSource.coder.json(value)
                case .observabilityPipelineWebsocketSource(let value): try Datadog.ObservabilityPipelineWebsocketSource.coder.json(value)
                case .observabilityPipelinePrometheusRemoteWriteSource(let value): try Datadog.ObservabilityPipelinePrometheusRemoteWriteSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
