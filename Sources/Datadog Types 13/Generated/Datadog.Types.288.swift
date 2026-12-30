public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineAzureStorageDestinationCompression: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineAzureStorageDestinationCompressionZstd(Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd)
        indirect case observabilityPipelineAzureStorageDestinationCompressionGzip(Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineAzureStorageDestinationCompression {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["algorithm"] == .string("zstd") {
                    return .observabilityPipelineAzureStorageDestinationCompressionZstd(try Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd.coder.parse(json: json))
                }
                if json.isObject && json["algorithm"] == .string("gzip") {
                    return .observabilityPipelineAzureStorageDestinationCompressionGzip(try Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineAzureStorageDestinationCompressionZstd(let value): try Datadog.ObservabilityPipelineAzureStorageDestinationCompressionZstd.coder.json(value)
                case .observabilityPipelineAzureStorageDestinationCompressionGzip(let value): try Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
