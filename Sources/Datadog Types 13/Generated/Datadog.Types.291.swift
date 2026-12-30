public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineGoogleCloudStorageDestinationCompression: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineGoogleCloudStorageDestinationCompressionZstd(Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd)
        indirect case observabilityPipelineGoogleCloudStorageDestinationCompressionGzip(Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionGzip)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompression {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["algorithm"] == .string("zstd") {
                    return .observabilityPipelineGoogleCloudStorageDestinationCompressionZstd(try Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd.coder.parse(json: json))
                }
                if json.isObject && json["algorithm"] == .string("gzip") {
                    return .observabilityPipelineGoogleCloudStorageDestinationCompressionGzip(try Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionGzip.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineGoogleCloudStorageDestinationCompressionZstd(let value): try Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionZstd.coder.json(value)
                case .observabilityPipelineGoogleCloudStorageDestinationCompressionGzip(let value): try Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompressionGzip.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
