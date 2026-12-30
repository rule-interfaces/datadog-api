public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_18
public import JSON

extension Datadog {
    public enum ObservabilityPipelineConfigDestinationItem: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineElasticsearchDestination(Datadog.ObservabilityPipelineElasticsearchDestination)
        indirect case observabilityPipelineHttpClientDestination(Datadog.ObservabilityPipelineHttpClientDestination)
        indirect case observabilityPipelineAmazonOpenSearchDestination(Datadog.ObservabilityPipelineAmazonOpenSearchDestination)
        indirect case observabilityPipelineAmazonS3Destination(Datadog.ObservabilityPipelineAmazonS3Destination)
        indirect case observabilityPipelineAmazonS3GenericDestination(Datadog.ObservabilityPipelineAmazonS3GenericDestination)
        indirect case observabilityPipelineAmazonSecurityLakeDestination(Datadog.ObservabilityPipelineAmazonSecurityLakeDestination)
        indirect case azureStorageDestination(Datadog.AzureStorageDestination)
        indirect case observabilityPipelineAzureDataExplorerDestination(Datadog.ObservabilityPipelineAzureDataExplorerDestination)
        indirect case observabilityPipelineClickhouseDestination(Datadog.ObservabilityPipelineClickhouseDestination)
        indirect case observabilityPipelineCloudPremDestination(Datadog.ObservabilityPipelineCloudPremDestination)
        indirect case observabilityPipelineCrowdStrikeNextGenSiemDestination(Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination)
        indirect case observabilityPipelineDatadogLogsDestination(Datadog.ObservabilityPipelineDatadogLogsDestination)
        indirect case observabilityPipelineGoogleChronicleDestination(Datadog.ObservabilityPipelineGoogleChronicleDestination)
        indirect case observabilityPipelineGoogleCloudStorageDestination(Datadog.ObservabilityPipelineGoogleCloudStorageDestination)
        indirect case observabilityPipelineGooglePubSubDestination(Datadog.ObservabilityPipelineGooglePubSubDestination)
        indirect case observabilityPipelineKafkaDestination(Datadog.ObservabilityPipelineKafkaDestination)
        indirect case microsoftSentinelDestination(Datadog.MicrosoftSentinelDestination)
        indirect case observabilityPipelineNewRelicDestination(Datadog.ObservabilityPipelineNewRelicDestination)
        indirect case observabilityPipelineOpenSearchDestination(Datadog.ObservabilityPipelineOpenSearchDestination)
        indirect case observabilityPipelineRsyslogDestination(Datadog.ObservabilityPipelineRsyslogDestination)
        indirect case observabilityPipelineSentinelOneDestination(Datadog.ObservabilityPipelineSentinelOneDestination)
        indirect case observabilityPipelineSocketDestination(Datadog.ObservabilityPipelineSocketDestination)
        indirect case observabilityPipelineSplunkHecDestination(Datadog.ObservabilityPipelineSplunkHecDestination)
        indirect case observabilityPipelineSumoLogicDestination(Datadog.ObservabilityPipelineSumoLogicDestination)
        indirect case observabilityPipelineSyslogNgDestination(Datadog.ObservabilityPipelineSyslogNgDestination)
        indirect case observabilityPipelineDatabricksZerobusDestination(Datadog.ObservabilityPipelineDatabricksZerobusDestination)
        indirect case observabilityPipelineXsiamDestination(Datadog.ObservabilityPipelineXsiamDestination)
        indirect case observabilityPipelineDatadogMetricsDestination(Datadog.ObservabilityPipelineDatadogMetricsDestination)
        indirect case observabilityPipelinePrometheusRemoteWriteDestination(Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination)
        indirect case observabilityPipelineSplunkHecMetricsDestination(Datadog.ObservabilityPipelineSplunkHecMetricsDestination)
        indirect case observabilityPipelineOpentelemetryDestination(Datadog.ObservabilityPipelineOpentelemetryDestination)
        indirect case observabilityPipelineDatadogTracesDestination(Datadog.ObservabilityPipelineDatadogTracesDestination)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineConfigDestinationItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["encoding"] == .string("json") && json["type"] == .string("http_client") {
                    return .observabilityPipelineHttpClientDestination(try Datadog.ObservabilityPipelineHttpClientDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("amazon_s3_generic") {
                    return .observabilityPipelineAmazonS3GenericDestination(try Datadog.ObservabilityPipelineAmazonS3GenericDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("microsoft_sentinel") { return .microsoftSentinelDestination(try Datadog.MicrosoftSentinelDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("amazon_s3") {
                    return .observabilityPipelineAmazonS3Destination(try Datadog.ObservabilityPipelineAmazonS3Destination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("amazon_security_lake") {
                    return .observabilityPipelineAmazonSecurityLakeDestination(try Datadog.ObservabilityPipelineAmazonSecurityLakeDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("azure_data_explorer") {
                    return .observabilityPipelineAzureDataExplorerDestination(try Datadog.ObservabilityPipelineAzureDataExplorerDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("google_pubsub") {
                    return .observabilityPipelineGooglePubSubDestination(try Datadog.ObservabilityPipelineGooglePubSubDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("socket") { return .observabilityPipelineSocketDestination(try Datadog.ObservabilityPipelineSocketDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("google_cloud_storage") {
                    return .observabilityPipelineGoogleCloudStorageDestination(try Datadog.ObservabilityPipelineGoogleCloudStorageDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kafka") { return .observabilityPipelineKafkaDestination(try Datadog.ObservabilityPipelineKafkaDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("databricks_zerobus") {
                    return .observabilityPipelineDatabricksZerobusDestination(try Datadog.ObservabilityPipelineDatabricksZerobusDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("xsiam") { return .observabilityPipelineXsiamDestination(try Datadog.ObservabilityPipelineXsiamDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("azure_storage") { return .azureStorageDestination(try Datadog.AzureStorageDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") {
                    return .observabilityPipelineClickhouseDestination(try Datadog.ObservabilityPipelineClickhouseDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("crowdstrike_next_gen_siem") {
                    return .observabilityPipelineCrowdStrikeNextGenSiemDestination(try Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("google_chronicle") {
                    return .observabilityPipelineGoogleChronicleDestination(try Datadog.ObservabilityPipelineGoogleChronicleDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("new_relic") {
                    return .observabilityPipelineNewRelicDestination(try Datadog.ObservabilityPipelineNewRelicDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sentinel_one") {
                    return .observabilityPipelineSentinelOneDestination(try Datadog.ObservabilityPipelineSentinelOneDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("elasticsearch") {
                    return .observabilityPipelineElasticsearchDestination(try Datadog.ObservabilityPipelineElasticsearchDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("amazon_opensearch") {
                    return .observabilityPipelineAmazonOpenSearchDestination(try Datadog.ObservabilityPipelineAmazonOpenSearchDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cloud_prem") {
                    return .observabilityPipelineCloudPremDestination(try Datadog.ObservabilityPipelineCloudPremDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datadog_logs") {
                    return .observabilityPipelineDatadogLogsDestination(try Datadog.ObservabilityPipelineDatadogLogsDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("opensearch") {
                    return .observabilityPipelineOpenSearchDestination(try Datadog.ObservabilityPipelineOpenSearchDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("rsyslog") { return .observabilityPipelineRsyslogDestination(try Datadog.ObservabilityPipelineRsyslogDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_hec") {
                    return .observabilityPipelineSplunkHecDestination(try Datadog.ObservabilityPipelineSplunkHecDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sumo_logic") {
                    return .observabilityPipelineSumoLogicDestination(try Datadog.ObservabilityPipelineSumoLogicDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("syslog_ng") {
                    return .observabilityPipelineSyslogNgDestination(try Datadog.ObservabilityPipelineSyslogNgDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datadog_metrics") {
                    return .observabilityPipelineDatadogMetricsDestination(try Datadog.ObservabilityPipelineDatadogMetricsDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("prometheus_remote_write") {
                    return .observabilityPipelinePrometheusRemoteWriteDestination(try Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("splunk_hec_metrics") {
                    return .observabilityPipelineSplunkHecMetricsDestination(try Datadog.ObservabilityPipelineSplunkHecMetricsDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("opentelemetry") {
                    return .observabilityPipelineOpentelemetryDestination(try Datadog.ObservabilityPipelineOpentelemetryDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datadog_traces") {
                    return .observabilityPipelineDatadogTracesDestination(try Datadog.ObservabilityPipelineDatadogTracesDestination.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineElasticsearchDestination(let value): try Datadog.ObservabilityPipelineElasticsearchDestination.coder.json(value)
                case .observabilityPipelineHttpClientDestination(let value): try Datadog.ObservabilityPipelineHttpClientDestination.coder.json(value)
                case .observabilityPipelineAmazonOpenSearchDestination(let value): try Datadog.ObservabilityPipelineAmazonOpenSearchDestination.coder.json(value)
                case .observabilityPipelineAmazonS3Destination(let value): try Datadog.ObservabilityPipelineAmazonS3Destination.coder.json(value)
                case .observabilityPipelineAmazonS3GenericDestination(let value): try Datadog.ObservabilityPipelineAmazonS3GenericDestination.coder.json(value)
                case .observabilityPipelineAmazonSecurityLakeDestination(let value): try Datadog.ObservabilityPipelineAmazonSecurityLakeDestination.coder.json(value)
                case .azureStorageDestination(let value): try Datadog.AzureStorageDestination.coder.json(value)
                case .observabilityPipelineAzureDataExplorerDestination(let value): try Datadog.ObservabilityPipelineAzureDataExplorerDestination.coder.json(value)
                case .observabilityPipelineClickhouseDestination(let value): try Datadog.ObservabilityPipelineClickhouseDestination.coder.json(value)
                case .observabilityPipelineCloudPremDestination(let value): try Datadog.ObservabilityPipelineCloudPremDestination.coder.json(value)
                case .observabilityPipelineCrowdStrikeNextGenSiemDestination(let value): try Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.coder.json(value)
                case .observabilityPipelineDatadogLogsDestination(let value): try Datadog.ObservabilityPipelineDatadogLogsDestination.coder.json(value)
                case .observabilityPipelineGoogleChronicleDestination(let value): try Datadog.ObservabilityPipelineGoogleChronicleDestination.coder.json(value)
                case .observabilityPipelineGoogleCloudStorageDestination(let value): try Datadog.ObservabilityPipelineGoogleCloudStorageDestination.coder.json(value)
                case .observabilityPipelineGooglePubSubDestination(let value): try Datadog.ObservabilityPipelineGooglePubSubDestination.coder.json(value)
                case .observabilityPipelineKafkaDestination(let value): try Datadog.ObservabilityPipelineKafkaDestination.coder.json(value)
                case .microsoftSentinelDestination(let value): try Datadog.MicrosoftSentinelDestination.coder.json(value)
                case .observabilityPipelineNewRelicDestination(let value): try Datadog.ObservabilityPipelineNewRelicDestination.coder.json(value)
                case .observabilityPipelineOpenSearchDestination(let value): try Datadog.ObservabilityPipelineOpenSearchDestination.coder.json(value)
                case .observabilityPipelineRsyslogDestination(let value): try Datadog.ObservabilityPipelineRsyslogDestination.coder.json(value)
                case .observabilityPipelineSentinelOneDestination(let value): try Datadog.ObservabilityPipelineSentinelOneDestination.coder.json(value)
                case .observabilityPipelineSocketDestination(let value): try Datadog.ObservabilityPipelineSocketDestination.coder.json(value)
                case .observabilityPipelineSplunkHecDestination(let value): try Datadog.ObservabilityPipelineSplunkHecDestination.coder.json(value)
                case .observabilityPipelineSumoLogicDestination(let value): try Datadog.ObservabilityPipelineSumoLogicDestination.coder.json(value)
                case .observabilityPipelineSyslogNgDestination(let value): try Datadog.ObservabilityPipelineSyslogNgDestination.coder.json(value)
                case .observabilityPipelineDatabricksZerobusDestination(let value): try Datadog.ObservabilityPipelineDatabricksZerobusDestination.coder.json(value)
                case .observabilityPipelineXsiamDestination(let value): try Datadog.ObservabilityPipelineXsiamDestination.coder.json(value)
                case .observabilityPipelineDatadogMetricsDestination(let value): try Datadog.ObservabilityPipelineDatadogMetricsDestination.coder.json(value)
                case .observabilityPipelinePrometheusRemoteWriteDestination(let value): try Datadog.ObservabilityPipelinePrometheusRemoteWriteDestination.coder.json(value)
                case .observabilityPipelineSplunkHecMetricsDestination(let value): try Datadog.ObservabilityPipelineSplunkHecMetricsDestination.coder.json(value)
                case .observabilityPipelineOpentelemetryDestination(let value): try Datadog.ObservabilityPipelineOpentelemetryDestination.coder.json(value)
                case .observabilityPipelineDatadogTracesDestination(let value): try Datadog.ObservabilityPipelineDatadogTracesDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
